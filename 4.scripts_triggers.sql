-- =====================================================================
-- Legion Gym - Triggers (entregable 3)
-- Grupo L3-ABS-2
-- Ejecutar después de 1.scripts_tablas_restricciones.sql
-- Controlan las reglas de negocio que no se pueden hacer con CHECK,
-- porque necesitan mirar otras filas u otras tablas.
-- Las reglas de la reserva se comprueban con la fecha de la propia
-- reserva (fechaReserva), no con la fecha de hoy.
-- =====================================================================

DELIMITER $$

DROP TRIGGER IF EXISTS tr_reservas_bi$$
DROP TRIGGER IF EXISTS tr_reservas_bu$$
DROP TRIGGER IF EXISTS tr_clases_bi$$
DROP TRIGGER IF EXISTS tr_clases_bu$$
DROP TRIGGER IF EXISTS tr_salas_bu$$
DROP TRIGGER IF EXISTS tr_horarios_bi$$
DROP TRIGGER IF EXISTS tr_horarios_bu$$
DROP TRIGGER IF EXISTS tr_horarios_bd$$
DROP TRIGGER IF EXISTS tr_administradores_bd$$
DROP TRIGGER IF EXISTS tr_personas_bd$$
DROP TRIGGER IF EXISTS tr_socios_bd$$
DROP TRIGGER IF EXISTS tr_entrenadores_bd$$


-- ---------------------------------------------------------------------
-- RESERVAS: R.N.01, R.N.04, R.N.05 y R.N.13
-- ---------------------------------------------------------------------

-- Antes de insertar una reserva activa
CREATE TRIGGER tr_reservas_bi
BEFORE INSERT ON Reservas
FOR EACH ROW
BEGIN
    DECLARE v_capacidad INT;
    DECLARE v_ocupadas  INT;
    DECLARE v_dia       VARCHAR(10);

    IF NEW.estado = 'Activa' THEN

        -- R.N.01: el socio necesita una matrícula activa en la fecha de la reserva
        IF NOT EXISTS (SELECT 1 FROM Matriculas
                       WHERE socioId = NEW.socioId
                         AND estado = 'Activa'
                         AND DATE(NEW.fechaReserva) BETWEEN fechaInicio AND fechaFin) THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'R.N.01: el socio no tiene una matricula activa';
        END IF;

        -- R.N.13: una sola reserva activa por socio y clase
        IF EXISTS (SELECT 1 FROM Reservas
                   WHERE socioId = NEW.socioId
                     AND claseId = NEW.claseId
                     AND estado = 'Activa') THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'R.N.13: el socio ya tiene una reserva activa en esta clase';
        END IF;

        -- R.N.04: las reservas activas no superan la capacidad de la clase
        SELECT capacidadMaxima INTO v_capacidad
        FROM Clases WHERE claseId = NEW.claseId;

        SELECT COUNT(*) INTO v_ocupadas
        FROM Reservas WHERE claseId = NEW.claseId AND estado = 'Activa';

        IF v_ocupadas >= v_capacidad THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'R.N.04: la clase ha alcanzado su capacidad maxima';
        END IF;

        -- R.N.05: no se puede reservar una clase que ya ha empezado
        -- (ese día de la semana y dentro de su horario)
        SET v_dia = ELT(WEEKDAY(NEW.fechaReserva) + 1, 'Lunes', 'Martes', 'Miércoles',
                        'Jueves', 'Viernes', 'Sábado', 'Domingo');

        IF EXISTS (SELECT 1 FROM Horarios
                   WHERE claseId = NEW.claseId
                     AND diaSemana = v_dia
                     AND TIME(NEW.fechaReserva) >= horaInicio
                     AND TIME(NEW.fechaReserva) <  horaFin) THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'R.N.05: la clase ya ha comenzado';
        END IF;
    END IF;
END$$

-- Antes de reactivar una reserva cancelada (o cambiarla de clase o de socio)
CREATE TRIGGER tr_reservas_bu
BEFORE UPDATE ON Reservas
FOR EACH ROW
BEGIN
    DECLARE v_capacidad INT;
    DECLARE v_ocupadas  INT;

    IF NEW.estado = 'Activa'
       AND (OLD.estado <> 'Activa' OR NEW.claseId <> OLD.claseId OR NEW.socioId <> OLD.socioId) THEN

        -- R.N.01
        IF NOT EXISTS (SELECT 1 FROM Matriculas
                       WHERE socioId = NEW.socioId
                         AND estado = 'Activa'
                         AND DATE(NEW.fechaReserva) BETWEEN fechaInicio AND fechaFin) THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'R.N.01: el socio no tiene una matricula activa';
        END IF;

        -- R.N.13 (sin contar la propia reserva)
        IF EXISTS (SELECT 1 FROM Reservas
                   WHERE socioId = NEW.socioId
                     AND claseId = NEW.claseId
                     AND estado = 'Activa'
                     AND reservaId <> NEW.reservaId) THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'R.N.13: el socio ya tiene una reserva activa en esta clase';
        END IF;

        -- R.N.04 (sin contar la propia reserva)
        SELECT capacidadMaxima INTO v_capacidad
        FROM Clases WHERE claseId = NEW.claseId;

        SELECT COUNT(*) INTO v_ocupadas
        FROM Reservas
        WHERE claseId = NEW.claseId AND estado = 'Activa' AND reservaId <> NEW.reservaId;

        IF v_ocupadas >= v_capacidad THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'R.N.04: la clase ha alcanzado su capacidad maxima';
        END IF;
    END IF;
END$$


-- ---------------------------------------------------------------------
-- CLASES Y SALAS: R.N.08 (la clase no supera la capacidad de su sala)
-- y R.N.11 / R.N.12 si la clase cambia de entrenador o de sala
-- ---------------------------------------------------------------------

CREATE TRIGGER tr_clases_bi
BEFORE INSERT ON Clases
FOR EACH ROW
BEGIN
    IF NEW.capacidadMaxima > (SELECT capacidad FROM Salas WHERE salaId = NEW.salaId) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'R.N.08: la capacidad de la clase supera la de la sala';
    END IF;
END$$

CREATE TRIGGER tr_clases_bu
BEFORE UPDATE ON Clases
FOR EACH ROW
BEGIN
    -- R.N.08
    IF NEW.capacidadMaxima > (SELECT capacidad FROM Salas WHERE salaId = NEW.salaId) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'R.N.08: la capacidad de la clase supera la de la sala';
    END IF;

    -- R.N.11: el nuevo entrenador no puede tener otra clase a la misma hora
    IF NEW.entrenadorId <> OLD.entrenadorId AND EXISTS (
        SELECT 1
        FROM Horarios h1
        JOIN Horarios h2 ON h2.diaSemana = h1.diaSemana
                        AND h1.horaInicio < h2.horaFin
                        AND h1.horaFin   > h2.horaInicio
        JOIN Clases c2   ON c2.claseId = h2.claseId
        WHERE h1.claseId = NEW.claseId
          AND c2.claseId <> NEW.claseId
          AND c2.entrenadorId = NEW.entrenadorId) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'R.N.11: el entrenador tiene otra clase en ese horario';
    END IF;

    -- R.N.12: la nueva sala no puede tener otra clase a la misma hora
    IF NEW.salaId <> OLD.salaId AND EXISTS (
        SELECT 1
        FROM Horarios h1
        JOIN Horarios h2 ON h2.diaSemana = h1.diaSemana
                        AND h1.horaInicio < h2.horaFin
                        AND h1.horaFin   > h2.horaInicio
        JOIN Clases c2   ON c2.claseId = h2.claseId
        WHERE h1.claseId = NEW.claseId
          AND c2.claseId <> NEW.claseId
          AND c2.salaId = NEW.salaId) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'R.N.12: la sala tiene otra clase en ese horario';
    END IF;
END$$

-- R.N.08: no se puede reducir la capacidad de una sala por debajo
-- de la capacidad de alguna de sus clases
CREATE TRIGGER tr_salas_bu
BEFORE UPDATE ON Salas
FOR EACH ROW
BEGIN
    IF EXISTS (SELECT 1 FROM Clases
               WHERE salaId = NEW.salaId
                 AND capacidadMaxima > NEW.capacidad) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'R.N.08: hay clases con mas capacidad que la nueva capacidad de la sala';
    END IF;
END$$


-- ---------------------------------------------------------------------
-- HORARIOS: R.N.11 (entrenador), R.N.12 (sala) y R.N.03 (toda clase
-- tiene al menos un horario)
-- Dos tramos se solapan si uno empieza antes de que acabe el otro.
-- Una clase que acaba a las 19:00 y otra que empieza a las 19:00 no se solapan.
-- ---------------------------------------------------------------------

CREATE TRIGGER tr_horarios_bi
BEFORE INSERT ON Horarios
FOR EACH ROW
BEGIN
    DECLARE v_entrenadorId INT;
    DECLARE v_salaId       INT;

    SELECT entrenadorId, salaId INTO v_entrenadorId, v_salaId
    FROM Clases WHERE claseId = NEW.claseId;

    -- R.N.11
    IF EXISTS (SELECT 1
               FROM Horarios h
               JOIN Clases c ON c.claseId = h.claseId
               WHERE c.entrenadorId = v_entrenadorId
                 AND h.diaSemana = NEW.diaSemana
                 AND NEW.horaInicio < h.horaFin
                 AND NEW.horaFin   > h.horaInicio) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'R.N.11: el entrenador tiene otra clase en ese horario';
    END IF;

    -- R.N.12
    IF EXISTS (SELECT 1
               FROM Horarios h
               JOIN Clases c ON c.claseId = h.claseId
               WHERE c.salaId = v_salaId
                 AND h.diaSemana = NEW.diaSemana
                 AND NEW.horaInicio < h.horaFin
                 AND NEW.horaFin   > h.horaInicio) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'R.N.12: la sala tiene otra clase en ese horario';
    END IF;
END$$

CREATE TRIGGER tr_horarios_bu
BEFORE UPDATE ON Horarios
FOR EACH ROW
BEGIN
    DECLARE v_entrenadorId INT;
    DECLARE v_salaId       INT;

    SELECT entrenadorId, salaId INTO v_entrenadorId, v_salaId
    FROM Clases WHERE claseId = NEW.claseId;

    -- R.N.11 (sin contar el propio horario)
    IF EXISTS (SELECT 1
               FROM Horarios h
               JOIN Clases c ON c.claseId = h.claseId
               WHERE c.entrenadorId = v_entrenadorId
                 AND h.horarioId <> NEW.horarioId
                 AND h.diaSemana = NEW.diaSemana
                 AND NEW.horaInicio < h.horaFin
                 AND NEW.horaFin   > h.horaInicio) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'R.N.11: el entrenador tiene otra clase en ese horario';
    END IF;

    -- R.N.12 (sin contar el propio horario)
    IF EXISTS (SELECT 1
               FROM Horarios h
               JOIN Clases c ON c.claseId = h.claseId
               WHERE c.salaId = v_salaId
                 AND h.horarioId <> NEW.horarioId
                 AND h.diaSemana = NEW.diaSemana
                 AND NEW.horaInicio < h.horaFin
                 AND NEW.horaFin   > h.horaInicio) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'R.N.12: la sala tiene otra clase en ese horario';
    END IF;
END$$

-- R.N.03: no se puede borrar el único horario de una clase
-- (si se borra la clase, sus horarios se borran en cascada sin pasar por aquí)
CREATE TRIGGER tr_horarios_bd
BEFORE DELETE ON Horarios
FOR EACH ROW
BEGIN
    IF (SELECT COUNT(*) FROM Horarios WHERE claseId = OLD.claseId) <= 1 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'R.N.03: una clase debe tener al menos un horario';
    END IF;
END$$


-- ---------------------------------------------------------------------
-- ADMINISTRADORES: R.N.14 (siempre al menos un administrador)
-- ---------------------------------------------------------------------

CREATE TRIGGER tr_administradores_bd
BEFORE DELETE ON Administradores
FOR EACH ROW
BEGIN
    IF (SELECT COUNT(*) FROM Administradores) <= 1 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'R.N.14: no se puede eliminar el ultimo administrador';
    END IF;

    IF NOT EXISTS (SELECT 1 FROM Socios       WHERE personaId = OLD.personaId)
       AND NOT EXISTS (SELECT 1 FROM Entrenadores WHERE personaId = OLD.personaId) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Jerarquia completa: la persona se quedaria sin rol; borrela de Personas';
    END IF;
END$$

-- Al borrar una persona, su fila de Administradores se borra en cascada
-- y eso no activa el trigger anterior, así que se comprueba aquí también
CREATE TRIGGER tr_personas_bd
BEFORE DELETE ON Personas
FOR EACH ROW
BEGIN
    IF EXISTS (SELECT 1 FROM Administradores WHERE personaId = OLD.personaId)
       AND (SELECT COUNT(*) FROM Administradores) <= 1 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'R.N.14: no se puede eliminar el ultimo administrador';
    END IF;
END$$


-- ---------------------------------------------------------------------
-- JERARQUÍA {completa}: toda persona es socio, entrenador o administrador.
-- No se puede quitar el último rol a una persona; para darla de baja
-- del todo se borra de Personas (y sus roles se borran en cascada).
-- ---------------------------------------------------------------------

CREATE TRIGGER tr_socios_bd
BEFORE DELETE ON Socios
FOR EACH ROW
BEGIN
    IF NOT EXISTS (SELECT 1 FROM Entrenadores    WHERE personaId = OLD.personaId)
       AND NOT EXISTS (SELECT 1 FROM Administradores WHERE personaId = OLD.personaId) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Jerarquia completa: la persona se quedaria sin rol; borrela de Personas';
    END IF;
END$$

CREATE TRIGGER tr_entrenadores_bd
BEFORE DELETE ON Entrenadores
FOR EACH ROW
BEGIN
    IF NOT EXISTS (SELECT 1 FROM Socios          WHERE personaId = OLD.personaId)
       AND NOT EXISTS (SELECT 1 FROM Administradores WHERE personaId = OLD.personaId) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Jerarquia completa: la persona se quedaria sin rol; borrela de Personas';
    END IF;
END$$

DELIMITER ;

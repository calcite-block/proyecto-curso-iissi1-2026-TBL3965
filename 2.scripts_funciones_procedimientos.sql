-- Legion Gym - Funciones y procedimientos (entregable 3)
-- Grupo L3-ABS-2
-- Los dias de la semana se pasan como texto: 'Lunes', 'Martes', 'Miércoles'...

DELIMITER $$

-- Funciones

DROP FUNCTION IF EXISTS fn_matricula_vigente$$
DROP FUNCTION IF EXISTS fn_plazas_libres$$
DROP FUNCTION IF EXISTS fn_entrenador_ocupado$$
DROP FUNCTION IF EXISTS fn_sala_ocupada$$
DROP FUNCTION IF EXISTS fn_deuda_socio$$

-- Devuelve 1 si el socio tiene una matricula activa y dentro de fechas
CREATE FUNCTION fn_matricula_vigente(p_socioId INT)
RETURNS TINYINT(1)
READS SQL DATA
BEGIN
    DECLARE v_num INT;

    SELECT COUNT(*) INTO v_num
    FROM Matriculas
    WHERE socioId = p_socioId
      AND estado = 'Activa'
      AND CURDATE() BETWEEN fechaInicio AND fechaFin;

    RETURN v_num > 0;
END$$

-- Devuelve las plazas libres de una clase
CREATE FUNCTION fn_plazas_libres(p_claseId INT)
RETURNS INT
READS SQL DATA
BEGIN
    DECLARE v_capacidad INT;
    DECLARE v_reservas INT;

    SELECT capacidadMaxima INTO v_capacidad
    FROM Clases
    WHERE claseId = p_claseId;

    SELECT COUNT(*) INTO v_reservas
    FROM Reservas
    WHERE claseId = p_claseId AND estado = 'Activa';

    RETURN v_capacidad - v_reservas;
END$$

-- Devuelve 1 si el entrenador ya tiene una clase que solapa con ese tramo
CREATE FUNCTION fn_entrenador_ocupado(p_entrenadorId INT, p_dia VARCHAR(10),
                                      p_inicio TIME, p_fin TIME)
RETURNS TINYINT(1)
READS SQL DATA
BEGIN
    DECLARE v_num INT;

    SELECT COUNT(*) INTO v_num
    FROM Horarios h
    JOIN Clases c ON c.claseId = h.claseId
    WHERE c.entrenadorId = p_entrenadorId
      AND h.diaSemana = p_dia
      AND p_inicio < h.horaFin
      AND p_fin > h.horaInicio;

    RETURN v_num > 0;
END$$

-- Devuelve 1 si la sala ya tiene una clase que solapa con ese tramo
CREATE FUNCTION fn_sala_ocupada(p_salaId INT, p_dia VARCHAR(10),
                                p_inicio TIME, p_fin TIME)
RETURNS TINYINT(1)
READS SQL DATA
BEGIN
    DECLARE v_num INT;

    SELECT COUNT(*) INTO v_num
    FROM Horarios h
    JOIN Clases c ON c.claseId = h.claseId
    WHERE c.salaId = p_salaId
      AND h.diaSemana = p_dia
      AND p_inicio < h.horaFin
      AND p_fin > h.horaInicio;

    RETURN v_num > 0;
END$$

-- Devuelve el importe total pendiente de pago de un socio
CREATE FUNCTION fn_deuda_socio(p_socioId INT)
RETURNS DECIMAL(8,2)
READS SQL DATA
BEGIN
    DECLARE v_total DECIMAL(8,2);

    SELECT IFNULL(SUM(importe), 0) INTO v_total
    FROM Cuotas
    WHERE socioId = p_socioId AND estado = 'Pendiente';

    RETURN v_total;
END$$


-- Procedimientos de gestion

DROP PROCEDURE IF EXISTS sp_alta_socio$$
DROP PROCEDURE IF EXISTS sp_alta_entrenador$$
DROP PROCEDURE IF EXISTS sp_alta_administrador$$
DROP PROCEDURE IF EXISTS sp_registrar_matricula$$
DROP PROCEDURE IF EXISTS sp_renovar_matricula$$
DROP PROCEDURE IF EXISTS sp_registrar_cuota$$
DROP PROCEDURE IF EXISTS sp_crear_clase$$
DROP PROCEDURE IF EXISTS sp_programar_horario$$
DROP PROCEDURE IF EXISTS sp_reservar_clase$$
DROP PROCEDURE IF EXISTS sp_cancelar_reserva$$
DROP PROCEDURE IF EXISTS sp_caducar_matriculas$$

-- Alta de socio: crea la persona (si no existe) y el socio
CREATE PROCEDURE sp_alta_socio(
    IN  p_dni             CHAR(9),
    IN  p_nombre          VARCHAR(50),
    IN  p_apellidos       VARCHAR(100),
    IN  p_telefono        VARCHAR(15),
    IN  p_email           VARCHAR(100),
    IN  p_fechaNacimiento DATE,
    OUT p_socioId         INT)
BEGIN
    DECLARE v_personaId INT DEFAULT NULL;

    -- Si falla algo, se deshace todo
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    IF p_fechaNacimiento >= CURDATE() THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La fecha de nacimiento debe ser anterior a hoy';
    END IF;

    START TRANSACTION;

    -- Si el DNI ya existe (por ejemplo, un entrenador) se reutiliza la persona
    SELECT personaId INTO v_personaId FROM Personas WHERE dni = p_dni;

    IF v_personaId IS NULL THEN
        INSERT INTO Personas (dni, nombre, apellidos, telefono, email)
        VALUES (p_dni, p_nombre, p_apellidos, p_telefono, p_email);
        SET v_personaId = LAST_INSERT_ID();
    ELSEIF EXISTS (SELECT 1 FROM Socios WHERE personaId = v_personaId) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Ya existe un socio con ese DNI';
    END IF;

    INSERT INTO Socios (personaId, fechaNacimiento, fechaAlta)
    VALUES (v_personaId, p_fechaNacimiento, CURDATE());

    COMMIT;
    SET p_socioId = v_personaId;
END$$

CREATE PROCEDURE sp_alta_entrenador(
    IN  p_dni          CHAR(9),
    IN  p_nombre       VARCHAR(50),
    IN  p_apellidos    VARCHAR(100),
    IN  p_telefono     VARCHAR(15),
    IN  p_email        VARCHAR(100),
    IN  p_especialidad VARCHAR(20),
    OUT p_entrenadorId INT)
BEGIN
    DECLARE v_personaId INT DEFAULT NULL;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    SELECT personaId INTO v_personaId FROM Personas WHERE dni = p_dni;

    IF v_personaId IS NULL THEN
        INSERT INTO Personas (dni, nombre, apellidos, telefono, email)
        VALUES (p_dni, p_nombre, p_apellidos, p_telefono, p_email);
        SET v_personaId = LAST_INSERT_ID();
    ELSEIF EXISTS (SELECT 1 FROM Entrenadores WHERE personaId = v_personaId) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Ya existe un entrenador con ese DNI';
    END IF;

    INSERT INTO Entrenadores (personaId, especialidad)
    VALUES (v_personaId, p_especialidad);

    COMMIT;
    SET p_entrenadorId = v_personaId;
END$$

-- Alta de administrador: crea la persona (si no existe) y el administrador (R.F.12)
CREATE PROCEDURE sp_alta_administrador(
    IN  p_dni       CHAR(9),
    IN  p_nombre    VARCHAR(50),
    IN  p_apellidos VARCHAR(100),
    IN  p_telefono  VARCHAR(15),
    IN  p_email     VARCHAR(100),
    OUT p_adminId   INT)
BEGIN
    DECLARE v_personaId INT DEFAULT NULL;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    SELECT personaId INTO v_personaId FROM Personas WHERE dni = p_dni;

    IF v_personaId IS NULL THEN
        INSERT INTO Personas (dni, nombre, apellidos, telefono, email)
        VALUES (p_dni, p_nombre, p_apellidos, p_telefono, p_email);
        SET v_personaId = LAST_INSERT_ID();
    ELSEIF EXISTS (SELECT 1 FROM Administradores WHERE personaId = v_personaId) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Ya existe un administrador con ese DNI';
    END IF;

    INSERT INTO Administradores (personaId)
    VALUES (v_personaId);

    COMMIT;
    SET p_adminId = v_personaId;
END$$

-- Primera matricula de un socio (R.N.02, R.N.06)
CREATE PROCEDURE sp_registrar_matricula(
    IN p_socioId     INT,
    IN p_planId      INT,
    IN p_fechaInicio DATE)
BEGIN
    DECLARE v_duracion INT DEFAULT NULL;

    IF NOT EXISTS (SELECT 1 FROM Socios WHERE personaId = p_socioId) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El socio no existe';
    END IF;

    SELECT duracion INTO v_duracion FROM Planes WHERE planId = p_planId;
    IF v_duracion IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El plan no existe';
    END IF;

    -- R.N.02: solo una matricula activa
    IF fn_matricula_vigente(p_socioId) = 1 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'R.N.02: el socio ya tiene una matricula activa';
    END IF;

    -- Si ya tuvo una matricula caducada hay que renovarla
    IF EXISTS (SELECT 1 FROM Matriculas WHERE socioId = p_socioId) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El socio ya tiene una matricula caducada: use sp_renovar_matricula';
    END IF;

    -- La fecha de fin se calcula con la duracion del plan (en meses)
    INSERT INTO Matriculas (socioId, planId, fechaInicio, fechaFin, estado)
    VALUES (p_socioId, p_planId, p_fechaInicio,
            DATE_ADD(p_fechaInicio, INTERVAL v_duracion MONTH), 'Activa');
END$$

-- Renueva la matricula caducada o cancelada de un socio
CREATE PROCEDURE sp_renovar_matricula(
    IN p_socioId INT,
    IN p_planId  INT)
BEGIN
    DECLARE v_duracion INT DEFAULT NULL;

    SELECT duracion INTO v_duracion FROM Planes WHERE planId = p_planId;
    IF v_duracion IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El plan no existe';
    END IF;

    IF NOT EXISTS (SELECT 1 FROM Matriculas WHERE socioId = p_socioId) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El socio no tiene matricula: use sp_registrar_matricula';
    END IF;

    IF fn_matricula_vigente(p_socioId) = 1 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'R.N.02: la matricula sigue activa';
    END IF;

    UPDATE Matriculas
    SET planId      = p_planId,
        fechaInicio = CURDATE(),
        fechaFin    = DATE_ADD(CURDATE(), INTERVAL v_duracion MONTH),
        estado      = 'Activa'
    WHERE socioId = p_socioId;
END$$

-- Registra una cuota o pago (R.N.09)
CREATE PROCEDURE sp_registrar_cuota(
    IN p_socioId    INT,
    IN p_importe    DECIMAL(6,2),
    IN p_metodoPago VARCHAR(20),
    IN p_estado     VARCHAR(20))
BEGIN
    IF p_importe <= 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'R.N.09: el importe debe ser mayor que cero';
    END IF;

    IF NOT EXISTS (SELECT 1 FROM Socios WHERE personaId = p_socioId) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El socio no existe';
    END IF;

    INSERT INTO Cuotas (socioId, fechaCuota, importe, metodoPago, estado)
    VALUES (p_socioId, CURDATE(), p_importe, p_metodoPago, IFNULL(p_estado, 'Pendiente'));
END$$

-- Crea una clase comprobando sala, entrenador y capacidad (R.N.03, R.N.08)
CREATE PROCEDURE sp_crear_clase(
    IN  p_salaId          INT,
    IN  p_entrenadorId    INT,
    IN  p_nombre          VARCHAR(50),
    IN  p_descripcion     VARCHAR(255),
    IN  p_duracion        INT,
    IN  p_capacidadMaxima INT,
    OUT p_claseId         INT)
BEGIN
    DECLARE v_capSala INT DEFAULT NULL;

    SELECT capacidad INTO v_capSala FROM Salas WHERE salaId = p_salaId;
    IF v_capSala IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'R.N.03: la sala no existe';
    END IF;

    IF NOT EXISTS (SELECT 1 FROM Entrenadores WHERE personaId = p_entrenadorId) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'R.N.03: el entrenador no existe';
    END IF;

    -- R.N.08: la clase no puede superar la capacidad de la sala
    IF p_capacidadMaxima > v_capSala THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'R.N.08: la capacidad de la clase supera la de la sala';
    END IF;

    INSERT INTO Clases (salaId, entrenadorId, nombre, descripcion, duracion, capacidadMaxima)
    VALUES (p_salaId, p_entrenadorId, p_nombre, p_descripcion, p_duracion, p_capacidadMaxima);

    SET p_claseId = LAST_INSERT_ID();
END$$

-- Anade un horario a una clase sin solapes (R.N.11, R.N.12)
CREATE PROCEDURE sp_programar_horario(
    IN p_claseId INT,
    IN p_dia     VARCHAR(10),
    IN p_inicio  TIME,
    IN p_fin     TIME)
BEGIN
    DECLARE v_salaId       INT DEFAULT NULL;
    DECLARE v_entrenadorId INT DEFAULT NULL;

    SELECT salaId, entrenadorId INTO v_salaId, v_entrenadorId
    FROM Clases
    WHERE claseId = p_claseId;

    IF v_salaId IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La clase no existe';
    END IF;

    IF p_fin <= p_inicio THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La hora de fin debe ser posterior a la de inicio';
    END IF;

    IF fn_entrenador_ocupado(v_entrenadorId, p_dia, p_inicio, p_fin) = 1 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'R.N.11: el entrenador tiene otra clase en ese horario';
    END IF;

    IF fn_sala_ocupada(v_salaId, p_dia, p_inicio, p_fin) = 1 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'R.N.12: la sala esta ocupada en ese horario';
    END IF;

    INSERT INTO Horarios (claseId, diaSemana, horaInicio, horaFin)
    VALUES (p_claseId, p_dia, p_inicio, p_fin);
END$$


-- Procedimientos de reservas

-- Reserva una plaza (R.N.01, R.N.04, R.N.05, R.N.13)
-- Se considera clase empezada si ahora estamos dentro de su horario de hoy
CREATE PROCEDURE sp_reservar_clase(
    IN  p_socioId   INT,
    IN  p_claseId   INT,
    OUT p_reservaId INT)
BEGIN
    DECLARE v_claseId INT DEFAULT NULL;
    DECLARE v_hoy VARCHAR(10);

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    -- Nombre del dia de hoy tal y como esta en la tabla Horarios
    SET v_hoy = ELT(WEEKDAY(CURDATE()) + 1, 'Lunes', 'Martes', 'Miércoles',
                    'Jueves', 'Viernes', 'Sábado', 'Domingo');

    START TRANSACTION;

    -- Se bloquea la clase para que dos reservas a la vez no superen el aforo
    SELECT claseId INTO v_claseId FROM Clases WHERE claseId = p_claseId FOR UPDATE;
    IF v_claseId IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La clase no existe';
    END IF;

    -- R.N.01: matricula activa
    IF fn_matricula_vigente(p_socioId) = 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'R.N.01: el socio no tiene matricula activa';
    END IF;

    -- R.N.13: no repetir reserva en la misma clase
    IF EXISTS (SELECT 1 FROM Reservas
               WHERE socioId = p_socioId AND claseId = p_claseId AND estado = 'Activa') THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'R.N.13: el socio ya tiene reserva en esta clase';
    END IF;

    -- R.N.04: quedan plazas libres
    IF fn_plazas_libres(p_claseId) <= 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'R.N.04: la clase esta completa';
    END IF;

    -- R.N.05: la clase no ha empezado
    IF EXISTS (SELECT 1 FROM Horarios
               WHERE claseId = p_claseId
                 AND diaSemana = v_hoy
                 AND CURTIME() >= horaInicio
                 AND CURTIME() < horaFin) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'R.N.05: la clase ya ha comenzado';
    END IF;

    INSERT INTO Reservas (socioId, claseId, fechaReserva)
    VALUES (p_socioId, p_claseId, NOW());
    SET p_reservaId = LAST_INSERT_ID();

    COMMIT;
END$$

-- Cancela una reserva (el socio solo puede cancelar las suyas, R.N.10)
CREATE PROCEDURE sp_cancelar_reserva(
    IN p_reservaId INT,
    IN p_socioId   INT)
BEGIN
    DECLARE v_estado VARCHAR(20) DEFAULT NULL;

    SELECT estado INTO v_estado
    FROM Reservas
    WHERE reservaId = p_reservaId AND socioId = p_socioId;

    IF v_estado IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'R.N.10: la reserva no existe o no pertenece al socio';
    ELSEIF v_estado = 'Cancelada' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La reserva ya estaba cancelada';
    END IF;

    UPDATE Reservas SET estado = 'Cancelada' WHERE reservaId = p_reservaId;
END$$


-- Mantenimiento

-- Marca como caducadas las matriculas cuya fecha de fin ya paso
CREATE PROCEDURE sp_caducar_matriculas()
BEGIN
    UPDATE Matriculas
    SET estado = 'Caducada'
    WHERE estado = 'Activa' AND fechaFin < CURDATE();

    SELECT ROW_COUNT() AS matriculas_caducadas;
END$$

DELIMITER ;

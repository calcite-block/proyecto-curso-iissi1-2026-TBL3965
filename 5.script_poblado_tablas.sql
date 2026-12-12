-- =====================================================================
-- Legion Gym - Datos de prueba (entregable 3)
-- Grupo L3-ABS-2
-- Ejecutar después de 1.scripts_tablas_restricciones.sql
-- Los datos siguen los escenarios de prueba del apartado 5.2
-- =====================================================================

-- ---------------------------------------------------------------------
-- Personas, socios y entrenadores
-- Marta (3) es socia y entrenadora a la vez: jerarquía solapada (EP-02)
-- ---------------------------------------------------------------------
INSERT INTO Personas (personaId, dni, nombre, apellidos, telefono, email) VALUES
(1, '11111111H', 'Lucía',  'Martín Vega',    '600000001', 'lucia@example.com'),
(2, '22222222J', 'Diego',  'Ruiz Soto',      '600000002', 'diego@example.com'),
(3, '33333333P', 'Marta',  'León Gil',       '600000003', 'marta@example.com'),
(4, '55555555K', 'Pablo',  'García Ruiz',    '600000004', 'pablo@example.com'),
(5, '66666666Q', 'Sara',   'Fernández Díaz', '600000005', 'sara@example.com'),
(6, '77777777B', 'Javier', 'Moreno Vega',    '600000006', 'javier@example.com'),
(7, '88888888Y', 'Carlos', 'Morales Blanco', '600000007', 'carlos@example.com'),
(8, '99999999R', 'Paula',  'Sánchez Torres', '600000008', 'paula@example.com');

INSERT INTO Socios (personaId, fechaNacimiento, fechaAlta) VALUES
(1, '2001-03-14', '2026-09-01'),
(3, '1995-07-22', '2026-09-10'),
(4, '1999-11-05', '2026-03-01'),
(5, '2003-01-30', '2026-11-01');

INSERT INTO Entrenadores (personaId, especialidad) VALUES
(2, 'CrossFit'),
(3, 'Calistenia'),
(6, 'Powerlifting');

INSERT INTO Administradores (personaId) VALUES
  (7),
  (8);

-- ---------------------------------------------------------------------
-- Planes de membresía
-- ---------------------------------------------------------------------
INSERT INTO Planes (planId, nombre, descripcion, precio, duracion) VALUES
(1, 'Mensual',    'Acceso a todas las zonas durante un mes',     35.00,  1),
(2, 'Trimestral', 'Acceso a todas las zonas durante tres meses', 95.00,  3),
(3, 'Semestral',  'Acceso a todas las zonas',                   180.00,  6),
(4, 'Anual',      'Acceso a todas las zonas y clases dirigidas', 330.00, 12);

-- ---------------------------------------------------------------------
-- Matrículas: cada socio tiene exactamente una (contrata 1:1)
-- ---------------------------------------------------------------------
INSERT INTO Matriculas (matriculaId, socioId, planId, fechaInicio, fechaFin, estado) VALUES
(1, 1, 3, '2026-09-01', '2027-02-28', 'Activa'),
(2, 3, 3, '2026-09-10', '2027-02-28', 'Activa'),
(3, 4, 1, '2026-12-01', '2026-12-31', 'Activa'),
(4, 5, 2, '2026-11-01', '2027-01-31', 'Activa');

-- ---------------------------------------------------------------------
-- Cuotas: todo socio tiene al menos una (paga 1..*)
-- ---------------------------------------------------------------------
INSERT INTO Cuotas (cuotaId, socioId, fechaCuota, importe, metodoPago, estado) VALUES
(1, 1, '2026-11-01',  30.00, 'Tarjeta',       'Realizado'),
(2, 1, '2026-12-01',  30.00, 'Tarjeta',       'Pendiente'),
(3, 3, '2026-09-10', 180.00, 'Transferencia', 'Realizado'),
(4, 4, '2026-12-01',  35.00, 'Efectivo',      'Realizado'),
(5, 5, '2026-11-01',  95.00, 'Bizum',         'Rechazado'),
(6, 5, '2026-11-02',  95.00, 'Tarjeta',       'Realizado');

-- ---------------------------------------------------------------------
-- Salas
-- ---------------------------------------------------------------------
INSERT INTO Salas (salaId, nombre, capacidad, ubicacion) VALUES
(1, 'Box CrossFit',     20, 'Planta baja'),
(2, 'Plataforma 1',      2, 'Planta baja - Zona powerlifting'),
(3, 'Sala Calistenia',  15, 'Planta 1'),
(4, 'Sala Musculación', 40, 'Planta 1');

-- ---------------------------------------------------------------------
-- Clases: todo entrenador imparte al menos una (imparte 1..*)
-- Ninguna clase supera la capacidad de su sala (R.N.08)
-- ---------------------------------------------------------------------
INSERT INTO Clases (claseId, salaId, entrenadorId, nombre, descripcion, duracion, capacidadMaxima) VALUES
(1, 1, 2, 'WOD CrossFit',              'Alta intensidad',                         60, 20),
(2, 1, 2, 'Funcional',                 'Circuito de entrenamiento funcional',     60, 20),
(3, 1, 3, 'Movilidad',                 'Movilidad articular y estiramientos',     60, 15),
(4, 2, 6, 'Peso muerto avanzado',      'Técnica y series pesadas de peso muerto', 90,  2),
(5, 3, 3, 'Iniciación a dominadas',    'Progresiones para la primera dominada',   60, 12);

-- ---------------------------------------------------------------------
-- Horarios: toda clase tiene al menos uno (tiene 1..*)
-- Diego da WOD CrossFit y Funcional seguidas, sin solaparse (R.N.11)
-- El Box CrossFit no tiene dos clases a la vez (R.N.12)
-- ---------------------------------------------------------------------
INSERT INTO Horarios (horarioId, claseId, diaSemana, horaInicio, horaFin) VALUES
(1, 1, 'Lunes',     '18:00:00', '19:00:00'),
(2, 2, 'Lunes',     '19:00:00', '20:00:00'),
(3, 3, 'Martes',    '18:00:00', '19:00:00'),
(4, 4, 'Jueves',    '19:00:00', '20:30:00'),
(5, 5, 'Miércoles', '10:00:00', '11:00:00'),
(6, 5, 'Viernes',   '10:00:00', '11:00:00');

-- ---------------------------------------------------------------------
-- Reservas
-- Peso muerto avanzado queda completa con 2 reservas (R.N.04)
-- Sara cancela una reserva y vuelve a reservar la misma clase:
-- solo cuenta la activa (R.N.13)
-- Marta, entrenadora, reserva como socia (jerarquía solapada)
-- ---------------------------------------------------------------------
INSERT INTO Reservas (reservaId, socioId, claseId, fechaReserva, estado) VALUES
(1, 1, 1, '2026-12-10 10:15:00', 'Activa'),
(2, 1, 3, '2026-12-10 10:25:00', 'Activa'),
(3, 1, 4, '2026-12-10 10:30:00', 'Activa'),
(4, 4, 4, '2026-12-10 10:40:00', 'Activa'),
(5, 5, 1, '2026-12-11 09:00:00', 'Cancelada'),
(6, 5, 1, '2026-12-11 09:30:00', 'Activa'),
(7, 3, 1, '2026-12-11 12:00:00', 'Activa');

-- ---------------------------------------------------------------------
-- Máquinas: toda sala tiene al menos una (contiene 1..*)
-- ---------------------------------------------------------------------
INSERT INTO Maquinas (maquinaId, salaId, nombre, tipo, marca, modelo, estado, fechaAdquisicion) VALUES
(1, 1, 'Remo',                 'Cardio',     'Concept2',  'RowErg',        'Operativa',         '2026-06-15'),
(2, 2, 'Rack de potencia',     'Peso libre', 'Eleiko',    'XF 80',         'Operativa',         '2026-05-20'),
(3, 3, 'Estructura de barras', 'Calistenia', 'Kenguru',   'Street Pro',    'Operativa',         '2026-05-20'),
(4, 4, 'Prensa de piernas',    'Fuerza',     'Technogym', 'Selection 900', 'Operativa',         '2026-04-10'),
(5, 4, 'Jalón al pecho',       'Fuerza',     'Technogym', 'Selection 700', 'En mantenimiento',  '2026-04-10');

INSERT INTO Musculos (musculoId, nombre, descripcion) VALUES
(1, 'Espalda', 'Dorsales y trapecio'),
(2, 'Pierna',  'Cuádriceps, isquiotibiales y glúteos'),
(3, 'Pecho',   'Pectoral mayor y menor'),
(4, 'Brazo',   'Bíceps, tríceps y antebrazo');

-- Toda máquina trabaja al menos un músculo y todo músculo es trabajado
-- por al menos una máquina (trabaja 1..* : 1..*)
INSERT INTO MaquinasMusculos (maquinaId, musculoId) VALUES
(1, 1), (1, 4),
(2, 2), (2, 1),
(3, 1), (3, 3), (3, 4),
(4, 2),
(5, 1), (5, 4);

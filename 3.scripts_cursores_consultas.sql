-- =====================================================================
-- 1. CONSULTAS SIMPLES (1 POR TABLA/ENTIDAD)
-- =====================================================================

-- 1. Personas
SELECT personaId, dni, nombre, apellidos, email
FROM Personas
ORDER BY apellidos ASC, nombre ASC;

-- 2. Socios 
SELECT personaId, fechaNacimiento, fechaAlta
FROM Socios
WHERE fechaAlta >= '2026-09-01'
ORDER BY fechaAlta ASC;

-- 3. Entrenadores 
SELECT personaId, especialidad
FROM Entrenadores
WHERE especialidad IN ('CrossFit', 'Powerlifting');

-- 4. Administradores 
SELECT personaId
FROM Administradores
ORDER BY personaId ASC;

-- 5. Planes 
SELECT nombre, precio, duracion
FROM Planes
WHERE precio < 50
ORDER BY precio ASC;

-- 6. Matrículas
SELECT matriculaId, socioId, planId, fechaInicio, fechaFin
FROM Matriculas
WHERE estado = 'Activa'
ORDER BY fechaFin ASC;

-- 7. Cuotas 
SELECT cuotaId, socioId, fechaCuota, importe, metodoPago, estado
FROM Cuotas
WHERE estado IN ('Pendiente', 'Rechazado')
ORDER BY fechaCuota DESC;

-- 8. Salas 
SELECT salaId, nombre, capacidad, ubicacion
FROM Salas
WHERE capacidad > 15
ORDER BY capacidad DESC;

-- 9. Clases 
SELECT claseId, nombre, duracion, capacidadMaxima
FROM Clases
WHERE duracion = 60
ORDER BY capacidadMaxima DESC;

-- 10. Horarios 
SELECT horarioId, claseId, diaSemana, horaInicio, horaFin
FROM Horarios
WHERE diaSemana = 'Lunes'
ORDER BY horaInicio ASC;

-- 11. Reservas 
SELECT reservaId, socioId, claseId, fechaReserva
FROM Reservas
WHERE estado = 'Activa'
ORDER BY fechaReserva DESC;

-- 12. Máquinas 
SELECT maquinaId, nombre, tipo, marca, modelo, fechaAdquisicion
FROM Maquinas
WHERE estado = 'Operativa'
ORDER BY fechaAdquisicion ASC;

-- 13. Músculos 
SELECT musculoId, nombre, descripcion
FROM Musculos
ORDER BY nombre ASC;

-- 14. MaquinasMusculos 
SELECT musculoId
FROM MaquinasMusculos
WHERE maquinaId = 1;


-- =====================================================================
-- 2. CONSULTAS COMPLEJAS
-- =====================================================================

-- 1. Socios con matrícula activa y el nombre del plan que tienen contratado
SELECT p.dni, p.nombre, p.apellidos, pl.nombre AS plan, m.fechaFin
FROM Personas p
JOIN Socios s ON p.personaId = s.personaId
JOIN Matriculas m ON s.personaId = m.socioId
JOIN Planes pl ON m.planId = pl.planId
WHERE m.estado = 'Activa'
ORDER BY m.fechaFin ASC;

-- 2. Programación de clases con su sala, horario y el nombre del entrenador
SELECT h.diaSemana, h.horaInicio, h.horaFin, c.nombre AS clase, s.nombre AS sala, p.nombre AS entrenador
FROM Horarios h
JOIN Clases c ON h.claseId = c.claseId
JOIN Salas s ON c.salaId = s.salaId
JOIN Entrenadores e ON c.entrenadorId = e.personaId
JOIN Personas p ON e.personaId = p.personaId
ORDER BY h.diaSemana ASC, h.horaInicio ASC;

-- 3. Número de reservas activas que tiene cada clase
SELECT c.nombre AS clase, c.capacidadMaxima, COUNT(r.reservaId) AS reservasActivas
FROM Clases c
LEFT JOIN Reservas r ON c.claseId = r.claseId AND r.estado = 'Activa'
GROUP BY c.claseId, c.nombre, c.capacidadMaxima
ORDER BY reservasActivas DESC;

-- 4. Socios inscritos en las clases de un entrenador concreto
SELECT c.nombre AS clase, p.nombre, p.apellidos, p.telefono
FROM Clases c
JOIN Reservas r ON c.claseId = r.claseId
JOIN Socios s ON r.socioId = s.personaId
JOIN Personas p ON s.personaId = p.personaId
WHERE c.entrenadorId = 2 AND r.estado = 'Activa'
ORDER BY c.nombre ASC, p.apellidos ASC;

-- 5. Socios que tienen alguna cuota pendiente o rechazada
SELECT p.dni, p.nombre, p.apellidos, c.importe, c.fechaCuota, c.estado
FROM Personas p
JOIN Socios s ON p.personaId = s.personaId
JOIN Cuotas c ON s.personaId = c.socioId
WHERE c.estado IN ('Pendiente', 'Rechazado')
ORDER BY c.fechaCuota DESC;

-- 6. Máquinas operativas que trabajan un músculo concreto y su sala
SELECT m.nombre AS maquina, m.marca, m.modelo, s.nombre AS sala
FROM Maquinas m
JOIN Salas s ON m.salaId = s.salaId
JOIN MaquinasMusculos mm ON m.maquinaId = mm.maquinaId
JOIN Musculos mu ON mm.musculoId = mu.musculoId
WHERE mu.nombre = 'Espalda' AND m.estado = 'Operativa'
ORDER BY s.nombre ASC;

-- 7. Personas que son socios y entrenadores a la vez 
SELECT p.dni, p.nombre, p.apellidos, e.especialidad
FROM Personas p
JOIN Socios s ON p.personaId = s.personaId
JOIN Entrenadores e ON p.personaId = e.personaId
ORDER BY p.apellidos ASC;

-- 8. Entrenadores que imparten más de una clase distinta 
SELECT p.nombre, p.apellidos, e.especialidad, COUNT(c.claseId) AS totalClases
FROM Personas p
JOIN Entrenadores e ON p.personaId = e.personaId
JOIN Clases c ON e.personaId = c.entrenadorId
GROUP BY p.personaId, p.nombre, p.apellidos, e.especialidad
HAVING COUNT(c.claseId) > 1
ORDER BY totalClases DESC;

-- 9. Socios con matrícula activa que no tienen ninguna reserva activa
SELECT p.dni, p.nombre, p.apellidos, p.email
FROM Personas p
JOIN Socios s ON p.personaId = s.personaId
JOIN Matriculas m ON s.personaId = m.socioId
WHERE m.estado = 'Activa'
  AND s.personaId NOT IN (
      SELECT socioId
      FROM Reservas
      WHERE estado = 'Activa'
  )
ORDER BY p.apellidos ASC;

-- 10. Total de ingresos realizados y número de cuotas cobradas por método de pago
SELECT metodoPago, COUNT(cuotaId) AS totalCobros, SUM(importe) AS totalRecaudado
FROM Cuotas
WHERE estado = 'Realizado'
GROUP BY metodoPago
ORDER BY totalRecaudado DESC;

-- 11. Clases que han alcanzado su aforo máximo (sin plazas libres)
SELECT c.nombre AS clase, s.nombre AS sala, c.capacidadMaxima, COUNT(r.reservaId) AS inscritos
FROM Clases c
JOIN Salas s ON c.salaId = s.salaId
JOIN Reservas r ON c.claseId = r.claseId
WHERE r.estado = 'Activa'
GROUP BY c.claseId, c.nombre, s.nombre, c.capacidadMaxima
HAVING COUNT(r.reservaId) >= c.capacidadMaxima
ORDER BY c.nombre ASC;

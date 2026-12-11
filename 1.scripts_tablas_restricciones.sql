-- =====================================================================
-- Legion Gym - Creación de tablas (entregable 3)
-- Grupo L3-ABS-2
-- =====================================================================

DROP TABLE IF EXISTS MaquinasMusculos;
DROP TABLE IF EXISTS Musculos;
DROP TABLE IF EXISTS Maquinas;
DROP TABLE IF EXISTS Reservas;
DROP TABLE IF EXISTS Horarios;
DROP TABLE IF EXISTS Clases;
DROP TABLE IF EXISTS Salas;
DROP TABLE IF EXISTS Cuotas;
DROP TABLE IF EXISTS Matriculas;
DROP TABLE IF EXISTS Planes;
DROP TABLE IF EXISTS Administradores;
DROP TABLE IF EXISTS Entrenadores;
DROP TABLE IF EXISTS Socios;
DROP TABLE IF EXISTS Personas;

-- ---------------------------------------------------------------------
-- Jerarquía Persona {solapada, completa}: una tabla por clase
-- ---------------------------------------------------------------------
CREATE TABLE Personas (
    personaId  INT NOT NULL AUTO_INCREMENT,
    dni        CHAR(9) NOT NULL,
    nombre     VARCHAR(50) NOT NULL,
    apellidos  VARCHAR(100) NOT NULL,
    telefono   VARCHAR(15),
    email      VARCHAR(100) NOT NULL,
    PRIMARY KEY (personaId),
    UNIQUE (dni),
    UNIQUE (email)
);

CREATE TABLE Socios (
    personaId        INT NOT NULL,
    fechaNacimiento  DATE NOT NULL,
    fechaAlta        DATE NOT NULL,
    PRIMARY KEY (personaId),
    FOREIGN KEY (personaId) REFERENCES Personas (personaId)
        ON DELETE CASCADE,
    CONSTRAINT altaPosteriorNacimiento CHECK (fechaAlta > fechaNacimiento)
);

CREATE TABLE Entrenadores (
    personaId     INT NOT NULL,
    especialidad  ENUM('Culturismo', 'Powerlifting', 'Calistenia', 'CrossFit', 'Funcional') NOT NULL,
    PRIMARY KEY (personaId),
    FOREIGN KEY (personaId) REFERENCES Personas (personaId)
        ON DELETE CASCADE
);

CREATE TABLE Administradores (
    personaId INT NOT NULL,
    PRIMARY KEY (personaId),
    FOREIGN KEY (personaId) REFERENCES Personas (personaId)
        ON DELETE CASCADE
);
-- ---------------------------------------------------------------------
-- Planes, matrículas y cuotas
-- ---------------------------------------------------------------------
CREATE TABLE Planes (
    planId       INT NOT NULL AUTO_INCREMENT,
    nombre       VARCHAR(50) NOT NULL,
    descripcion  VARCHAR(255),
    precio       DECIMAL(6,2) NOT NULL,
    duracion     INT NOT NULL,                -- en meses
    PRIMARY KEY (planId),
    UNIQUE (nombre),
    CONSTRAINT RN07_precioNoNegativo CHECK (precio >= 0),        -- R.N.07
    CONSTRAINT RN07_duracionPositiva CHECK (duracion > 0)        -- R.N.07
);

CREATE TABLE Matriculas (
    matriculaId  INT NOT NULL AUTO_INCREMENT,
    socioId      INT NOT NULL,
    planId       INT NOT NULL,
    fechaInicio  DATE NOT NULL,
    fechaFin     DATE NOT NULL,
    estado       ENUM('Activa', 'Caducada', 'Cancelada') NOT NULL DEFAULT 'Activa',
    PRIMARY KEY (matriculaId),
    UNIQUE (socioId),                         -- contrata 1:1: una matrícula por socio
    FOREIGN KEY (socioId) REFERENCES Socios (personaId)
        ON DELETE CASCADE,
    FOREIGN KEY (planId) REFERENCES Planes (planId),
    CONSTRAINT RN06_fechasMatricula CHECK (fechaFin > fechaInicio) -- R.N.06
);

CREATE TABLE Cuotas (
    cuotaId     INT NOT NULL AUTO_INCREMENT,
    socioId     INT NOT NULL,
    fechaCuota  DATE NOT NULL,
    importe     DECIMAL(6,2) NOT NULL,
    metodoPago  ENUM('Efectivo', 'Tarjeta', 'Transferencia', 'Bizum') NOT NULL,
    estado      ENUM('Pendiente', 'Realizado', 'Rechazado') NOT NULL DEFAULT 'Pendiente',
    PRIMARY KEY (cuotaId),
    FOREIGN KEY (socioId) REFERENCES Socios (personaId)
        ON DELETE CASCADE,
    CONSTRAINT RN09_importePositivo CHECK (importe > 0)           -- R.N.09
);

-- ---------------------------------------------------------------------
-- Salas, clases y horarios
-- ---------------------------------------------------------------------
CREATE TABLE Salas (
    salaId     INT NOT NULL AUTO_INCREMENT,
    nombre     VARCHAR(50) NOT NULL,
    capacidad  INT NOT NULL,
    ubicacion  VARCHAR(100) NOT NULL,
    PRIMARY KEY (salaId),
    UNIQUE (nombre),
    CONSTRAINT RN08_capacidadSala CHECK (capacidad > 0)           -- R.N.08
);

-- R.N.03: sala y entrenador obligatorios (NOT NULL)
CREATE TABLE Clases (
    claseId          INT NOT NULL AUTO_INCREMENT,
    salaId           INT NOT NULL,
    entrenadorId     INT NOT NULL,
    nombre           VARCHAR(50) NOT NULL,
    descripcion      VARCHAR(255),
    duracion         INT NOT NULL,            -- en minutos
    capacidadMaxima  INT NOT NULL,
    PRIMARY KEY (claseId),
    FOREIGN KEY (salaId) REFERENCES Salas (salaId),
    FOREIGN KEY (entrenadorId) REFERENCES Entrenadores (personaId),
    CONSTRAINT duracionPositiva CHECK (duracion > 0),
    CONSTRAINT RN08_capacidadClase CHECK (capacidadMaxima > 0)     -- R.N.08
);

CREATE TABLE Horarios (
    horarioId   INT NOT NULL AUTO_INCREMENT,
    claseId     INT NOT NULL,
    diaSemana   ENUM('Lunes', 'Martes', 'Miércoles', 'Jueves', 'Viernes', 'Sábado', 'Domingo') NOT NULL,
    horaInicio  TIME NOT NULL,
    horaFin     TIME NOT NULL,
    PRIMARY KEY (horarioId),
    FOREIGN KEY (claseId) REFERENCES Clases (claseId)
        ON DELETE CASCADE,
    CONSTRAINT horasValidas CHECK (horaFin > horaInicio)
);

CREATE TABLE Reservas (
    reservaId     INT NOT NULL AUTO_INCREMENT,
    socioId       INT NOT NULL,
    claseId       INT NOT NULL,
    fechaReserva  DATETIME NOT NULL,
    estado        ENUM('Activa', 'Cancelada') NOT NULL DEFAULT 'Activa',
    PRIMARY KEY (reservaId),
    FOREIGN KEY (socioId) REFERENCES Socios (personaId)
        ON DELETE CASCADE,
    FOREIGN KEY (claseId) REFERENCES Clases (claseId)
        ON DELETE CASCADE
);

-- ---------------------------------------------------------------------
-- Máquinas y músculos (M:N)
-- ---------------------------------------------------------------------
CREATE TABLE Maquinas (
    maquinaId         INT NOT NULL AUTO_INCREMENT,
    salaId            INT NOT NULL,
    nombre            VARCHAR(50) NOT NULL,
    tipo              ENUM('Cardio', 'Fuerza', 'Peso libre', 'Calistenia') NOT NULL,
    marca             VARCHAR(50),
    modelo            VARCHAR(50),
    estado            ENUM('Operativa', 'En mantenimiento', 'Averiada') NOT NULL DEFAULT 'Operativa',
    fechaAdquisicion  DATE NOT NULL,
    PRIMARY KEY (maquinaId),
    FOREIGN KEY (salaId) REFERENCES Salas (salaId)
);

CREATE TABLE Musculos (
    musculoId    INT NOT NULL AUTO_INCREMENT,
    nombre       VARCHAR(50) NOT NULL,
    descripcion  VARCHAR(255),
    PRIMARY KEY (musculoId),
    UNIQUE (nombre)
);

CREATE TABLE MaquinasMusculos (
    maquinaId  INT NOT NULL,
    musculoId  INT NOT NULL,
    PRIMARY KEY (maquinaId, musculoId),
    FOREIGN KEY (maquinaId) REFERENCES Maquinas (maquinaId)
        ON DELETE CASCADE,
    FOREIGN KEY (musculoId) REFERENCES Musculos (musculoId)
        ON DELETE CASCADE
);

-- Crear la base de datos
CREATE DATABASE VidaSanaDb;
GO

-- Usar la base de datos
USE VidaSanaDb;
GO

-- Tabla: Médicos
CREATE TABLE Medicos (
    id_medico INT IDENTITY(1,1) PRIMARY KEY,
    nombre NVARCHAR(50) NOT NULL,
    especialidad NVARCHAR(50),
    telefono NVARCHAR(20),
    email NVARCHAR(50)
);
GO

-- Tabla: Pacientes
CREATE TABLE Pacientes (
    id_paciente INT IDENTITY(1,1) PRIMARY KEY,
    nombre NVARCHAR(50) NOT NULL,
    fecha_nacimiento DATE,
    telefono NVARCHAR(20),
    email NVARCHAR(50)
);
GO

-- Tabla: Turnos
CREATE TABLE Turnos (
    id_turno INT IDENTITY(1,1) PRIMARY KEY,
    id_medico INT NOT NULL,
    id_paciente INT NOT NULL,
    fecha DATE NOT NULL,
    hora TIME NOT NULL,
    estado NVARCHAR(20) DEFAULT 'Programado',
    FOREIGN KEY (id_medico) REFERENCES Medicos(id_medico),
    FOREIGN KEY (id_paciente) REFERENCES Pacientes(id_paciente)
);
GO


INSERT INTO Medicos (nombre, especialidad, telefono, email)
VALUES
('Dr. Juan Pérez', 'Cardiología', '8888-1111', 'juanp@mail.com'),
('Dra. Ana Gómez', 'Pediatría', '8888-2222', 'anag@mail.com'),
('Dr. Luis Soto', 'Dermatología', '8888-3333', 'luiss@mail.com');
INSERT INTO Pacientes (nombre, fecha_nacimiento, telefono, email)
VALUES
('Carlos Méndez', '1985-04-10', '8555-1111', 'carlosm@mail.com'),
('María López', '1992-09-21', '8555-2222', 'marial@mail.com'),
('Sofía Ramírez', '2000-12-01', '8555-3333', 'sofiar@mail.com');

INSERT INTO Turnos (id_medico, id_paciente, fecha, hora)
VALUES
(1, 1, CAST(GETDATE() AS DATE), '08:30:00'),
(2, 2, CAST(GETDATE() AS DATE), '09:00:00'),
(3, 3, CAST(GETDATE() AS DATE), '10:15:00'),
(3, 2, CAST(GETDATE() AS DATE), '11:00:00'); -- Segundo turno para Dr. Juan

SELECT * FROM Turnos;
SELECT * FROM Medicos;
Select * from Pacientes;
--Listar pacientes con su médico asignado
SELECT p.nombre AS paciente, m.nombre AS medico, t.fecha, t.hora
FROM Turnos t
JOIN Pacientes p ON t.id_paciente = p.id_paciente
JOIN Medicos m ON t.id_medico = m.id_medico;
--Pacientes sin citas
SELECT nombre
FROM Pacientes
WHERE id_paciente NOT IN (
    SELECT id_paciente
    FROM Turnos
);





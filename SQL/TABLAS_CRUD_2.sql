-- Crear la base de datos (si aún no la tienes)
-- CREATE DATABASE BD_6931953;
-- GO
-- USE BD_6931953;

-- 1. Crear Tabla Alumno
CREATE TABLE Alumno (
    CodigoAlumno CHAR(8) NOT NULL PRIMARY KEY,
    PrimerNombre VARCHAR(20) NULL,
    SegundoNombre VARCHAR(20) NOT NULL, -- Según tu imagen, este no permite nulos
    PrimerApellido VARCHAR(20) NULL,
    SegundoApellido VARCHAR(20) NOT NULL, -- Según tu imagen, este no permite nulos
    Edad INT NULL,
    Direccion VARCHAR(100) NULL
);

-- 2. Crear Tabla Materia
CREATE TABLE Materia (
    CodigoMateria CHAR(5) NOT NULL PRIMARY KEY,
    NombreMateria VARCHAR(25) NULL,
    UV INT NULL,
    Prerequisitos VARCHAR(150) NULL
);

-- 5 Registros de prueba para Alumno
INSERT INTO Alumno VALUES ('AA200010', 'Juan', 'Carlos', 'Perez', 'Lopez', 20, 'Calle Principal #5');
INSERT INTO Alumno VALUES ('BB200020', 'Maria', 'Elena', 'Gomez', 'Sosa', 22, 'Colonia Las Flores');
INSERT INTO Alumno VALUES ('CC200030', 'Luis', 'Alberto', 'Martinez', 'Rivas', 19, 'Avenida Central 123');
INSERT INTO Alumno VALUES ('DD200040', 'Ana', 'Lucia', 'Torres', 'Castro', 21, 'Barrio El Centro');
INSERT INTO Alumno VALUES ('EE200050', 'Pedro', 'Jose', 'Ramirez', 'Pena', 23, 'Residencial Santa Fe');

-- 5 Registros de prueba para Materia
INSERT INTO Materia VALUES ('MAT01', 'Matematica I', 4, 'Ninguno');
INSERT INTO Materia VALUES ('PRO02', 'Programacion II', 4, 'Programacion I');
INSERT INTO Materia VALUES ('BAS03', 'Base de Datos I', 3, 'Algoritmos');
INSERT INTO Materia VALUES ('RED04', 'Redes de Computo', 4, 'Sistemas Operativos');
INSERT INTO Materia VALUES ('ING05', 'Ingles Tecnico', 2, 'Bachillerato');
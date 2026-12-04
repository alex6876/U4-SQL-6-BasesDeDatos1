CREATE DATABASE IF NOT EXISTS proyectos_3fn;
USE proyectos_3fn;

CREATE TABLE Proyectos (
    codigo_proyecto VARCHAR(30) PRIMARY KEY,
    nombre_comercial VARCHAR(120) NOT NULL,
    Descripcion_objetivo VARCHAR(180),
    Fecha_de_inicio DATE NOT NULL,
    Fecha_de_finalizacion DATE,
    Presupuesto_asignado DECIMAL(12, 2) NOT NULL
);

CREATE TABLE Fases (
    id_fase VARCHAR(30) PRIMARY KEY,
    codigo_proyecto VARCHAR(30) NOT NULL,
    Nombre VARCHAR(100) NOT NULL,
    Descripcion VARCHAR(180),
    Estimacion_de_horas INT NOT NULL,
    Estado VARCHAR(40) NOT NULL,
    CONSTRAINT fk_fase_proyecto
        FOREIGN KEY (codigo_proyecto) REFERENCES Proyectos(codigo_proyecto)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE Tareas (
    id_Tarea VARCHAR(30) PRIMARY KEY,
    id_fase VARCHAR(30) NOT NULL,
    descripcion_t VARCHAR(180) NOT NULL,
    Prioridad VARCHAR(40) NOT NULL,
    Horas_estimadas INT NOT NULL,
    Estado_t VARCHAR(40) NOT NULL,
    CONSTRAINT fk_tarea_fase
        FOREIGN KEY (id_fase) REFERENCES Fases(id_fase)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE Empleados (
    legajo VARCHAR(30) PRIMARY KEY,
    DNI VARCHAR(20) NOT NULL UNIQUE,
    Nombre VARCHAR(100) NOT NULL,
    Categoria_laboral VARCHAR(60),
    Perfil_tecnico VARCHAR(80)
);

CREATE TABLE Asignacion_Tareas (
    id_asignacion VARCHAR(30) PRIMARY KEY,
    id_Tarea VARCHAR(30) NOT NULL,
    legajo VARCHAR(30) NOT NULL,
    Horas_en_tareas INT NOT NULL,
    Estado_asignacion VARCHAR(40) NOT NULL,
    CONSTRAINT fk_asignacion_tarea
        FOREIGN KEY (id_Tarea) REFERENCES Tareas(id_Tarea)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_asignacion_empleado
        FOREIGN KEY (legajo) REFERENCES Empleados(legajo)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE Recursos_Materiales (
    id_material VARCHAR(30) PRIMARY KEY,
    Nombre VARCHAR(100) NOT NULL,
    Tipo_recurso VARCHAR(60) NOT NULL,
    Estado_m VARCHAR(40) NOT NULL,
    Descripcion_m VARCHAR(180),
    Formato_de_serie VARCHAR(60)
);

CREATE TABLE Asignacion_Recursos (
    asignacion_material VARCHAR(30) PRIMARY KEY,
    codigo_proyecto VARCHAR(30) NOT NULL,
    id_material VARCHAR(30) NOT NULL,
    Fecha_devolucion DATE,
    Observaciones VARCHAR(180),
    CONSTRAINT fk_asig_rec_proyecto
        FOREIGN KEY (codigo_proyecto) REFERENCES Proyectos(codigo_proyecto)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_asig_rec_material
        FOREIGN KEY (id_material) REFERENCES Recursos_Materiales(id_material)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

INSERT INTO Proyectos (codigo_proyecto, nombre_comercial, Descripcion_objetivo, Fecha_de_inicio, Fecha_de_finalizacion, Presupuesto_asignado) VALUES
    ('PRJ-01', 'Portal Web Ventas', 'Desarrollo e-commerce', '2026-03-01', '2026-06-30', 800000.00),
    ('PRJ-02', 'App Movil Logistica', 'Seguimiento de envios', '2026-04-01', '2026-08-15', 1200000.00);

INSERT INTO Fases (id_fase, codigo_proyecto, Nombre, Descripcion, Estimacion_de_horas, Estado) VALUES
    ('F-01', 'PRJ-01', 'Analisis', 'Levantamiento de requisitos', 120, 'Finalizada'),
    ('F-02', 'PRJ-02', 'Prototipado', 'Diseno UX/UI', 80, 'Pendiente');

INSERT INTO Tareas (id_Tarea, id_fase, descripcion_t, Prioridad, Horas_estimadas, Estado_t) VALUES
    ('T-10', 'F-01', 'Diseno BD', 'Alta', 40, 'Completada'),
    ('T-20', 'F-02', 'Wireframes', 'Media', 30, 'Pendiente');

INSERT INTO Empleados (legajo, DNI, Nombre, Categoria_laboral, Perfil_tecnico) VALUES
    ('E-100', '33111222', 'Marcos Diaz', 'Senior', 'Fullstack'),
    ('E-105', '38777888', 'Sofia Paz', 'Junior', 'UX/UI');

INSERT INTO Asignacion_Tareas (id_asignacion, id_Tarea, legajo, Horas_en_tareas, Estado_asignacion) VALUES
    ('AS-01', 'T-10', 'E-100', 35, 'Activa'),
    ('AS-02', 'T-20', 'E-105', 18, 'Asignada');

INSERT INTO Recursos_Materiales (id_material, Nombre, Tipo_recurso, Estado_m, Descripcion_m, Formato_de_serie) VALUES
    ('RM-01', 'Git', 'Software', 'Activo', 'Control versiones', 'SN-001'),
    ('RM-02', 'Figma', 'Software', 'Activo', 'Diseno interfaces', 'SN-002');

INSERT INTO Asignacion_Recursos (asignacion_material, codigo_proyecto, id_material, Fecha_devolucion, Observaciones) VALUES
    ('AR-01', 'PRJ-01', 'RM-01', '2026-05-01', 'OK'),
    ('AR-02', 'PRJ-02', 'RM-02', '2026-06-15', 'Pendiente');

SELECT * FROM Proyectos;

SELECT
    codigo_proyecto AS codigo,
    nombre_comercial AS proyecto,
    Presupuesto_asignado AS presupuesto
FROM Proyectos;

SELECT DISTINCT Estado
FROM Fases;

SELECT id_Tarea, id_fase, descripcion_t, Prioridad, Horas_estimadas
FROM Tareas
WHERE Horas_estimadas >= 30 AND Estado_t = 'Pendiente';

SELECT legajo, Nombre, Perfil_tecnico
FROM Empleados
WHERE Perfil_tecnico LIKE '%Full%';

SELECT asignacion_material, codigo_proyecto, id_material, Fecha_devolucion
FROM Asignacion_Recursos
WHERE Fecha_devolucion IS NOT NULL;

SELECT codigo_proyecto, nombre_comercial, Presupuesto_asignado
FROM Proyectos
ORDER BY Presupuesto_asignado DESC, codigo_proyecto ASC;

SELECT id_asignacion, id_Tarea, legajo, Horas_en_tareas
FROM Asignacion_Tareas
ORDER BY Horas_en_tareas DESC;

UPDATE Tareas
SET Estado_t = 'Completada'
WHERE id_Tarea = 'T-20';

UPDATE Asignacion_Recursos
SET Observaciones = 'Devuelto en fecha'
WHERE asignacion_material = 'AR-02';

DELETE FROM Asignacion_Recursos
WHERE asignacion_material = 'AR-02';
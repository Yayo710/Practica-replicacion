-- ==========================================================
-- Script 2: Carga de datos de prueba (DML)
-- Proyecto: Replicación en MariaDB 11.8.6
-- ==========================================================

-- 1. Datos iniciales en Maestro-Esclavo (ejecutados en Servidor A)
USE laboratorio_replica;

INSERT INTO alumnos (nombre, grupo)
VALUES ('Ana López', 'A'), ('Luis Pérez', 'B');

INSERT INTO alumnos (nombre, grupo)
VALUES ('María Torres', 'C');

-- 2. Datos bidireccionales en Maestro-Maestro (ejecutados en Servidor A y Servidor B)
USE laboratorio_mm;

-- Inserción originada en Servidor A (genera ID impar)
INSERT INTO movimientos (origen, descripcion)
VALUES ('Servidor A', 'Registro creado en A');

-- Inserciones originadas en Servidor B (generan IDs pares)
INSERT INTO movimientos (origen, descripcion)
VALUES ('Servidor B', 'Registro creado en B');

INSERT INTO movimientos (origen, descripcion)
VALUES ('Servidor B', 'Prueba bidireccional B hacia A');
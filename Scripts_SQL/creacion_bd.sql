-- ==========================================================
-- Script 1: Creación de usuarios de replicación, bases y tablas
-- Proyecto: Replicación en MariaDB 11.8.6 (Maestro-Esclavo y Maestro-Maestro)
-- ==========================================================

-- 1. Usuario de replicación en Servidor A (10.0.7.110) hacia Servidor B (10.0.2.22)
CREATE USER IF NOT EXISTS 'replicador'@'10.0.2.22' IDENTIFIED BY '<PASSWORD_OCULTA>';
GRANT REPLICATION SLAVE ON *.* TO 'replicador'@'10.0.2.22';

-- 2. Usuarios de replicación en Servidor B (WSL) hacia Servidor A y puente Windows
CREATE USER IF NOT EXISTS 'replicador'@'10.0.7.110' IDENTIFIED BY '<PASSWORD_OCULTA>';
GRANT REPLICATION SLAVE ON *.* TO 'replicador'@'10.0.7.110';
CREATE USER IF NOT EXISTS 'replicador'@'LAPTOP-1BE6QTDN.mshome.net' IDENTIFIED BY '<PASSWORD_OCULTA>';
GRANT REPLICATION SLAVE ON *.* TO 'replicador'@'LAPTOP-1BE6QTDN.mshome.net';
FLUSH PRIVILEGES;

-- 3. Base de datos y tabla para Topología Maestro-Esclavo
CREATE DATABASE IF NOT EXISTS laboratorio_replica;
USE laboratorio_replica;

CREATE TABLE IF NOT EXISTS alumnos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    grupo VARCHAR(20)
);

-- 4. Base de datos y tabla para Topología Maestro-Maestro
CREATE DATABASE IF NOT EXISTS laboratorio_mm;
USE laboratorio_mm;

CREATE TABLE IF NOT EXISTS movimientos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    origen VARCHAR(20) NOT NULL,
    descripcion VARCHAR(150) NOT NULL
);
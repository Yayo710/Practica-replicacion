-- ==========================================================
-- Script 3: Comandos de enlace, verificación e interrupción
-- Proyecto: Replicación en MariaDB 11.8.6
-- ==========================================================

-- 1. Verificación de variables de configuración en cada nodo
SHOW VARIABLES LIKE 'server_id';
SHOW VARIABLES LIKE 'log_bin';
SHOW VARIABLES LIKE 'binlog_format';
SHOW VARIABLES LIKE 'relay_log';
SHOW VARIABLES LIKE 'auto_increment%';

-- 2. Consulta de posición del registro binario en el nodo origen
SHOW MASTER STATUS;

-- 3. Configuración de enlace en Servidor B apuntando a Servidor A (Maestro-Maestro)
STOP SLAVE;
CHANGE MASTER TO
    MASTER_HOST='10.0.7.110',
    MASTER_PORT=3306,
    MASTER_USER='replicador',
    MASTER_PASSWORD='<PASSWORD_OCULTA>',
    MASTER_LOG_FILE='mysql-bin.000171',
    MASTER_LOG_POS=845;
START SLAVE;
SHOW SLAVE STATUS\G

-- 4. Configuración de enlace en Servidor A apuntando a Servidor B (Maestro-Maestro)
STOP SLAVE;
CHANGE MASTER TO
    MASTER_HOST='10.0.2.22',
    MASTER_PORT=3306,
    MASTER_USER='replicador',
    MASTER_PASSWORD='<PASSWORD_OCULTA>',
    MASTER_LOG_FILE='mariadb-bin.000009',
    MASTER_LOG_POS=871;
START SLAVE;
SHOW SLAVE STATUS\G

-- 5. Prueba de interrupción controlada y recuperación de eventos pendientes
-- (a) Pausar replicación en Servidor B:
STOP SLAVE;

-- (b) Insertar registro en Servidor A mientras B está detenido:
INSERT INTO laboratorio_mm.movimientos (origen, descripcion)
VALUES ('servidor A', 'ejemplo interrupcion');

-- (c) Verificar estado antes de reanudar en Servidor B:
SELECT * FROM laboratorio_mm.movimientos;

-- (d) Reanudar enlace en Servidor B y comprobar sincronización:
START SLAVE;
SELECT * FROM laboratorio_mm.movimientos;
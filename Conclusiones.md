# **TECNOLÓGICO NACIONAL DE MÉXICO**
## **INSTITUTO TECNOLÓGICO DE MILPA ALTA II**
## **CONCLUSIONES — PROYECTO FINAL: REPLICACIÓN DE UNA BASE DE DATOS**
### **ADMINISTRACIÓN DE BASES DE DATOS / FUNDAMENTOS DE INGENIERÍA DE SOFTWARE**
#### **Alumnos:** Ángel Miguel De Jesús Rodríguez, Alexander Castañeda Meza
#### **Profesor:** Diego Alberto Bollas Paredes
##### **Fecha:** 9 de diciembre de 2026

---

## Conclusiones

La implementación práctica de la replicación de bases de datos en MariaDB `11.8.6` bajo las topologías **maestro–esclavo** y **maestro–maestro** nos permitió comprobar de forma directa cómo interactúan el *binary log*, el *relay log* y los hilos `Slave_IO_Running` y `Slave_SQL_Running` para mantener consistencia eventual entre dos servidores independientes. En el esquema unidireccional verificamos la propagación automática de operaciones DDL y DML desde el primario hacia la réplica, mientras que en el esquema bidireccional comprobamos que la configuración de `auto_increment_increment = 2` y `auto_increment_offset` (`1` y `2`) evita colisiones en llaves primarias autoincrementales cuando ambos nodos reciben escrituras, además de validar la recuperación automática de eventos pendientes tras una interrupción controlada con `STOP SLAVE` y `START SLAVE`.

Desde la perspectiva de administración de sistemas y redes, el mayor aprendizaje surgió al integrar un servidor Linux nativo con una instancia Ubuntu ejecutándose en WSL sobre Windows. Los errores reales de conectividad (`Connection refused`, `Connection timed out` y `Access denied` por traducción de host en `portproxy`) demostraron que una replicación funcional no depende únicamente de las sentencias SQL, sino de una correcta configuración de red, escucha en `0.0.0.0:3306`, reglas de firewall y control estricto de privilegios por host. Finalmente, corroboramos que la replicación mejora la disponibilidad y la distribución de carga, pero no sustituye a las copias de seguridad ni resuelve automáticamente conflictos de escritura concurrente en maestro–maestro, por lo que en entornos productivos debe complementarse con respaldos periódicos, monitoreo continuo y políticas claras de escritura.
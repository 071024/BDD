# Base de Datos Distribuida · Nodo 1 y Nodo 4

Proyecto final de **Bases de Datos Distribuidas** · Instituto Tecnológico de Apizaco · Ingeniería en TICs · Diciembre 2026
Docente: Luis Alberto Luna Hernández

**Integrantes:** Jared Iván Benítez Varela (Nodo 1) · Janeth Herrera López (Nodo 4) · Melany Joselín Hernández Pérez (Nodo 2) · Miguel Vasquez Vasquez (Nodo 3)

Dos servidores Oracle independientes, en máquinas virtuales distintas, se comunican por la red mediante **Database Links** y funcionan como una sola base de datos: la tabla `ASIGNATURAS` vive en Nodo 1, la tabla `DOCENTES` vive en Nodo 4, y se consultan, unen y modifican desde cualquiera de los dos.

## Arquitectura

| | Nodo 1 | Nodo 4 |
|---|---|---|
| Hostname | oracle-nodo1 | oracle-nodo4 |
| IP de laboratorio | 192.168.43.201 | 192.168.43.204 |
| Sistema | Oracle Linux 9.8 (VirtualBox) | Oracle Linux 9.8 (VirtualBox) |
| Base de datos | Oracle AI Database 26ai Enterprise (23.26.1.0) | Oracle AI Database 26ai Enterprise (23.26.1.0) |
| CDB / PDB | ORCLCDB / ORCLPDB1 | ORCLCDB / ORCLPDB1 |
| Esquema | DESARROLLO | DESARROLLO |
| Tabla principal | ASIGNATURAS | DOCENTES |
| Procedimientos | CLASIFICAR_ASIGNATURA, REPORTE_ASIGNATURAS_DOCENTES | CLASIFICAR_DOCENTE |
| Database Link saliente | LINK_NODE4 → usuario DBLINK_4 | LINK_NODE1 → usuario DBLINK_USER |

```
 NODO 1 (192.168.43.201)                         NODO 4 (192.168.43.204)
 ASIGNATURAS ── LINK_NODE4 ──────────────────▶  DOCENTES
             ◀────────────────── LINK_NODE1 ──
                     Oracle Net · TCP 1521
```

La relación `ASIGNATURAS.ID_DOCENTE → DOCENTES.ID_DOCENTE` es **lógica**: Oracle no permite llaves foráneas hacia otra base a través de un Database Link, así que se resuelve con un JOIN distribuido.

## Contenido del repositorio

```
red/                    tnsnames.ora de cada nodo y comandos de Linux (ping, tnsping, firewall)
nodo1/                  scripts de Nodo 1, en orden de ejecución
  00_permisos_sysdba.sql
  01_tabla_asignaturas.sql
  02_procedimiento_clasificar_asignatura.sql
  03_dblink_hacia_nodo4.sql
  04_consultas_distribuidas.sql
  05_dml_remoto.sql
  06_reporte_asignaturas_docentes.sql
  07_plan_y_optimizacion.sql
nodo4/                  scripts de Nodo 4, en orden de ejecución
  00_permisos_sysdba.sql
  01_prueba_nodo4.sql
  02_tabla_docentes.sql
  03_procedimiento_clasificar_docente.sql
  04_dblink_hacia_nodo1.sql
  05_optimizacion.sql
practica-base-nodo4/    práctica previa local de Nodo 4 (ALUMNOS, ASIGNATURAS, DOCENTES, procedimiento de becas)
docs/                   guía de comandos para la demostración, presentación y reporte
```

## Orden de ejecución

1. **Red:** IP fija en ambos nodos, `ping` en los dos sentidos, puerto 1521 abierto y alias en `tnsnames.ora` (`red/`).
2. **Permisos (SYSDBA):** `nodo1/00_…` y `nodo4/00_…`.
3. **Tablas y procedimientos:** Nodo 4 `01` a `03`, Nodo 1 `01` y `02`.
4. **Database Links:** `nodo1/03_…` y `nodo4/04_…`.
5. **Operaciones distribuidas (Nodo 1):** `04` consultas y JOIN, `05` INSERT remoto, `06` procedimiento distribuido.
6. **Optimización:** `nodo1/07_…` y `nodo4/05_…`.

## Resultados principales

- `SELECT SYSDATE FROM DUAL@LINK_NODE4` y `@LINK_NODE1` responden en ambos sentidos.
- JOIN distribuido con `CREDITOS >= 5`: *Bases de Datos Distribuidas – Luis Alberto Luna Hernandez* y *Telecomunicaciones – Docente Telecomunicaciones*.
- INSERT remoto del docente 40005 desde Nodo 1, confirmado con COMMIT y visible en Nodo 4.
- Integridad: repetir el ID 40004 devuelve `ORA-00001` + `ORA-02063` (error generado en el nodo remoto).
- `REPORTE_ASIGNATURAS_DOCENTES` compilado (VALID) y ejecutado con datos de ambos nodos.
- El plan de ejecución muestra *Remote SQL Information*: Nodo 1 aplica el filtro localmente y a Nodo 4 solo le pide `ID_DOCENTE, NOMBRE, CARGA_ACADEMICA`.

## Limitaciones

- Solo se integraron Nodo 1 y Nodo 4; los nodos 2 y 3 quedaron a medio configurar por fallas en los equipos.
- La red fue Wi-Fi (latencia hasta 1070 ms y 25 % de pérdida en una prueba); la mejora propuesta es switch + Ethernet.
- Las contraseñas se reemplazaron por `****` en los scripts.

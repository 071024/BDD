-- =============================================================
-- NODO 1 (oracle-nodo1 · 192.168.43.201) · Permisos como SYSDBA
-- Ejecutar con:  sqlplus / as sysdba
-- Las contraseñas se reemplazaron por **** antes de subir al repositorio.
-- =============================================================

ALTER SESSION SET CONTAINER = ORCLPDB1;

-- Usuario con el que entra el enlace LINK_NODE1 que se creó en Nodo 4
CREATE USER DBLINK_USER IDENTIFIED BY "****";
GRANT CREATE SESSION TO DBLINK_USER;

-- Permisos del esquema de trabajo DESARROLLO
GRANT CREATE TABLE, CREATE PROCEDURE, CREATE DATABASE LINK TO DESARROLLO;

-- Permisos para ver estadísticas reales del plan (DBMS_XPLAN.DISPLAY_CURSOR).
-- Sin ellos aparece: "User has no SELECT privilege on V$SESSION"
GRANT SELECT ON V_$SESSION                 TO DESARROLLO;
GRANT SELECT ON V_$SQL                     TO DESARROLLO;
GRANT SELECT ON V_$SQL_PLAN                TO DESARROLLO;
GRANT SELECT ON V_$SQL_PLAN_STATISTICS_ALL TO DESARROLLO;

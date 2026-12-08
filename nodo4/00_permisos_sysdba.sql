-- =============================================================
-- NODO 4 (oracle-nodo4 · 192.168.43.204) · Permisos como SYSDBA
-- Ejecutar con:  sqlplus / as sysdba
-- Las contraseñas se reemplazaron por **** antes de subir al repositorio.
-- =============================================================

ALTER SESSION SET CONTAINER = ORCLPDB1;

-- Permisos del esquema de trabajo DESARROLLO
GRANT CREATE TABLE     TO DESARROLLO;
GRANT CREATE PROCEDURE TO DESARROLLO;
GRANT CREATE DATABASE LINK TO DESARROLLO;

-- Usuario con el que entra el enlace LINK_NODE4 que se creó en Nodo 1
CREATE USER DBLINK_4 IDENTIFIED BY "****";
GRANT CREATE SESSION TO DBLINK_4;

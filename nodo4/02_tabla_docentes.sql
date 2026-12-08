-- =============================================================
-- NODO 4 · Tabla DOCENTES (esquema DESARROLLO, PDB ORCLPDB1)
-- =============================================================

CREATE TABLE DOCENTES (
    ID_DOCENTE       NUMBER PRIMARY KEY,
    NOMBRE           VARCHAR2(100) NOT NULL,
    HORAS_CLASE      NUMBER(3)     NOT NULL,
    CARGA_ACADEMICA  VARCHAR2(30)
);

DESC DOCENTES;

-- Permisos para el usuario del enlace que llega desde Nodo 1:
-- SELECT para las consultas y el JOIN, INSERT para el DML remoto
GRANT SELECT ON DOCENTES TO DBLINK_4;
GRANT INSERT ON DOCENTES TO DBLINK_4;

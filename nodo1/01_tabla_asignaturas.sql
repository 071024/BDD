-- =============================================================
-- NODO 1 · Tabla ASIGNATURAS (esquema DESARROLLO, PDB ORCLPDB1)
-- Conexión:  sqlplus DESARROLLO@"localhost:1521/ORCLPDB1"
-- =============================================================

CREATE TABLE ASIGNATURAS (
    ID_ASIGNATURA  NUMBER(8)     PRIMARY KEY,
    NOMBRE         VARCHAR2(100) NOT NULL,
    CREDITOS       NUMBER(2)     NOT NULL,
    CLASIFICACION  VARCHAR2(30),
    ID_DOCENTE     NUMBER
    -- Sin FOREIGN KEY: DOCENTES vive en Nodo 4 y Oracle no permite
    -- llaves foráneas hacia otra base a través de un Database Link.
    -- La relación ID_DOCENTE es lógica y se usa en el JOIN distribuido.
);

DESC ASIGNATURAS;

-- La tabla que pueda leer el usuario del enlace que llega desde Nodo 4
GRANT SELECT ON ASIGNATURAS TO DBLINK_USER;

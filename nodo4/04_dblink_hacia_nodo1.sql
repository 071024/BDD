-- =============================================================
-- NODO 4 · Database Link hacia Nodo 1
-- Requiere el alias LINK_NODE1 en tnsnames.ora (ver red/tnsnames_nodo4.ora)
-- y el usuario DBLINK_USER creado en Nodo 1.
-- =============================================================

CREATE DATABASE LINK LINK_NODE1
    CONNECT TO DBLINK_USER IDENTIFIED BY "****"
    USING 'LINK_NODE1';

-- Verificar el enlace
SELECT DB_LINK, USERNAME, HOST, CREATED FROM USER_DB_LINKS;

-- Prueba mínima: fecha del servidor remoto
SELECT SYSDATE FROM DUAL@LINK_NODE1;

-- Leer la tabla ASIGNATURAS que vive en Nodo 1
SELECT ID_ASIGNATURA, NOMBRE, CREDITOS, CLASIFICACION, ID_DOCENTE
FROM DESARROLLO.ASIGNATURAS@LINK_NODE1
ORDER BY ID_ASIGNATURA;

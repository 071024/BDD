-- =============================================================
-- NODO 1 · Database Link hacia Nodo 4
-- Requiere el alias LINK_NODE4 en tnsnames.ora (ver red/tnsnames_nodo1.ora)
-- y el usuario DBLINK_4 creado en Nodo 4.
-- =============================================================

CREATE DATABASE LINK LINK_NODE4
    CONNECT TO DBLINK_4 IDENTIFIED BY "****"
    USING 'LINK_NODE4';

-- Verificar el enlace
SELECT DB_LINK, USERNAME, HOST, CREATED FROM USER_DB_LINKS;

-- Prueba mínima: fecha del servidor remoto
SELECT SYSDATE FROM DUAL@LINK_NODE4;

-- Primera prueba distribuida: leer la tabla de prueba creada en Nodo 4
SELECT * FROM DESARROLLO.PRUEBA_NODO4@LINK_NODE4;

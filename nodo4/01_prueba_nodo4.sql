-- =============================================================
-- NODO 4 · Tabla de prueba para la primera consulta distribuida
-- Conexión:  sqlplus DESARROLLO@"localhost:1521/ORCLPDB1"
-- =============================================================

CREATE TABLE PRUEBA_NODO4 (
    ID          NUMBER PRIMARY KEY,
    DESCRIPCION VARCHAR2(100)
);

INSERT INTO PRUEBA_NODO4 VALUES (4, 'INFORMACION DEL NODO4');
COMMIT;

SELECT * FROM PRUEBA_NODO4;

-- Permitir que Nodo 1 la lea a través de LINK_NODE4
GRANT SELECT ON PRUEBA_NODO4 TO DBLINK_4;

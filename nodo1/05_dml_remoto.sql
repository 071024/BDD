-- =============================================================
-- NODO 1 · INSERT en la tabla DOCENTES de Nodo 4 a través de LINK_NODE4
-- En Nodo 4 se otorgó: GRANT INSERT ON DOCENTES TO DBLINK_4;
-- =============================================================

-- 1. Comprobar que el ID no existe (debe decir "ninguna fila seleccionada")
SELECT * FROM DESARROLLO.DOCENTES@LINK_NODE4 WHERE ID_DOCENTE = 40005;

-- 2. Insertar y confirmar
INSERT INTO DESARROLLO.DOCENTES@LINK_NODE4 (
    ID_DOCENTE, NOMBRE, HORAS_CLASE, CARGA_ACADEMICA
) VALUES (
    40005, 'Docente Insertado Desde Nodo1', 16, 'Carga media'
);

COMMIT;

-- 3. Verificar después del COMMIT
SELECT ID_DOCENTE, NOMBRE, HORAS_CLASE, CARGA_ACADEMICA
FROM DESARROLLO.DOCENTES@LINK_NODE4
WHERE ID_DOCENTE = 40005;

-- 4. Prueba de integridad: insertar un ID que ya existe
--    (40004 'Docente Remoto' se había insertado antes desde Nodo 1)
--    Resultado esperado:
--    ORA-00001: se ha violado la restricción única (DESARROLLO.SYS_C008569)
--    ORA-02063: precediendo a LINK_NODE4
INSERT INTO DESARROLLO.DOCENTES@LINK_NODE4 (
    ID_DOCENTE, NOMBRE, HORAS_CLASE, CARGA_ACADEMICA
) VALUES (
    40004, 'Docente Remoto', 12, 'Carga media'
);

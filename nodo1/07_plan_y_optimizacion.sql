-- =============================================================
-- NODO 1 · Plan de ejecución, índices y estadísticas
-- =============================================================

-- 1. Plan estimado del JOIN distribuido
EXPLAIN PLAN FOR
SELECT A.NOMBRE AS ASIGNATURA,
       A.CREDITOS,
       D.NOMBRE AS DOCENTE,
       D.CARGA_ACADEMICA
FROM ASIGNATURAS A
JOIN DESARROLLO.DOCENTES@LINK_NODE4 D
  ON A.ID_DOCENTE = D.ID_DOCENTE
WHERE A.CREDITOS >= 5;

-- Buscar "Remote SQL Information" y "accessing 'LINK_NODE4'"
SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY);

-- 2. Plan con estadísticas reales de la última ejecución
--    (requiere los GRANT sobre V_$... de 00_permisos_sysdba.sql)
SELECT /*+ GATHER_PLAN_STATISTICS */
       A.NOMBRE AS ASIGNATURA,
       A.CREDITOS,
       D.NOMBRE AS DOCENTE,
       D.CARGA_ACADEMICA
FROM ASIGNATURAS A
JOIN DESARROLLO.DOCENTES@LINK_NODE4 D
  ON A.ID_DOCENTE = D.ID_DOCENTE
WHERE A.CREDITOS >= 5;

SELECT *
FROM TABLE(
    DBMS_XPLAN.DISPLAY_CURSOR(
        NULL,
        NULL,
        'ALLSTATS LAST +PREDICATE +REMOTE'
    )
);

-- 3. Índices: columna del filtro y columna del JOIN
CREATE INDEX IX_ASIGNATURAS_CREDITOS ON ASIGNATURAS(CREDITOS);
CREATE INDEX IX_ASIGNATURAS_DOCENTE  ON ASIGNATURAS(ID_DOCENTE);

SELECT INDEX_NAME, TABLE_NAME, UNIQUENESS, STATUS
FROM USER_INDEXES
WHERE TABLE_NAME = 'ASIGNATURAS'
ORDER BY INDEX_NAME;

-- 4. Estadísticas (quitan el "dynamic sampling" del plan)
BEGIN
    DBMS_STATS.GATHER_TABLE_STATS(
        OWNNAME => USER,
        TABNAME => 'ASIGNATURAS',
        CASCADE => TRUE
    );
END;
/

SELECT TABLE_NAME, NUM_ROWS, BLOCKS, LAST_ANALYZED
FROM USER_TABLES
WHERE TABLE_NAME = 'ASIGNATURAS';

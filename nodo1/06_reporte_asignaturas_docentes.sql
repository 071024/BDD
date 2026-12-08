-- =============================================================
-- NODO 1 · Procedimiento distribuido REPORTE_ASIGNATURAS_DOCENTES
-- Une ASIGNATURAS (local) con DOCENTES (Nodo 4) e imprime un reporte.
-- =============================================================

CREATE OR REPLACE PROCEDURE REPORTE_ASIGNATURAS_DOCENTES IS
BEGIN
    FOR R IN (
        SELECT A.NOMBRE           AS ASIGNATURA,
               A.CREDITOS         AS CREDITOS,
               D.NOMBRE           AS DOCENTE,
               D.HORAS_CLASE      AS HORAS_CLASE,
               D.CARGA_ACADEMICA  AS CARGA_ACADEMICA
        FROM ASIGNATURAS A
        JOIN DESARROLLO.DOCENTES@LINK_NODE4 D
          ON A.ID_DOCENTE = D.ID_DOCENTE
        ORDER BY A.ID_ASIGNATURA
    ) LOOP
        DBMS_OUTPUT.PUT_LINE(
            'Asignatura: ' || R.ASIGNATURA ||
            ' | Creditos: ' || R.CREDITOS ||
            ' | Docente: ' || R.DOCENTE ||
            ' | Horas: ' || R.HORAS_CLASE ||
            ' | Carga docente: ' || R.CARGA_ACADEMICA
        );
    END LOOP;
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error en consulta distribuida: ' || SQLERRM);
        RAISE;
END REPORTE_ASIGNATURAS_DOCENTES;
/

SHOW ERRORS PROCEDURE REPORTE_ASIGNATURAS_DOCENTES;

SELECT OBJECT_NAME, OBJECT_TYPE, STATUS
FROM USER_OBJECTS
WHERE OBJECT_NAME IN ('ASIGNATURAS', 'CLASIFICAR_ASIGNATURA', 'REPORTE_ASIGNATURAS_DOCENTES')
ORDER BY OBJECT_TYPE, OBJECT_NAME;

SET SERVEROUTPUT ON;
EXEC REPORTE_ASIGNATURAS_DOCENTES;

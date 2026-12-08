-- =============================================================
-- NODO 4 · Procedimiento CLASIFICAR_DOCENTE
-- Clasifica la carga académica de un docente según sus horas de clase y lo guarda.
-- Resultados obtenidos: 8 horas -> Carga baja · 18 -> Carga media · 24 -> Carga alta
-- NOTA: los límites exactos (<=10, 11-20, >20) se reconstruyeron a partir de las
-- evidencias; ajústalos si en tu código original eran otros.
-- =============================================================

CREATE OR REPLACE PROCEDURE CLASIFICAR_DOCENTE (
    P_ID_DOCENTE  IN NUMBER,
    P_NOMBRE      IN VARCHAR2,
    P_HORAS_CLASE IN NUMBER
) IS
    V_CARGA VARCHAR2(30);
BEGIN
    IF P_HORAS_CLASE <= 10 THEN
        V_CARGA := 'Carga baja';
    ELSIF P_HORAS_CLASE <= 20 THEN
        V_CARGA := 'Carga media';
    ELSE
        V_CARGA := 'Carga alta';
    END IF;

    INSERT INTO DOCENTES (
        ID_DOCENTE,
        NOMBRE,
        HORAS_CLASE,
        CARGA_ACADEMICA
    )
    VALUES (
        P_ID_DOCENTE,
        P_NOMBRE,
        P_HORAS_CLASE,
        V_CARGA
    );

    COMMIT;

    DBMS_OUTPUT.PUT_LINE(
        'Docente registrado: ' || P_NOMBRE ||
        ' | Horas: ' || P_HORAS_CLASE ||
        ' | Clasificacion: ' || V_CARGA
    );
END CLASIFICAR_DOCENTE;
/

SHOW ERRORS PROCEDURE CLASIFICAR_DOCENTE;

SELECT OBJECT_NAME, OBJECT_TYPE, STATUS
FROM USER_OBJECTS
WHERE OBJECT_NAME = 'CLASIFICAR_DOCENTE';

-- ---------- Registros del proyecto ----------
SET SERVEROUTPUT ON;

BEGIN
    CLASIFICAR_DOCENTE(40001, 'Luis Alberto Luna Hernandez', 18);
END;
/
BEGIN
    CLASIFICAR_DOCENTE(40002, 'Docente Telecomunicaciones', 24);
END;
/
BEGIN
    CLASIFICAR_DOCENTE(40003, 'Docente Ingles', 8);
END;
/

SELECT * FROM DOCENTES ORDER BY ID_DOCENTE;

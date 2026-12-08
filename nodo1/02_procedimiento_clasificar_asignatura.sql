-- =============================================================
-- NODO 1 · Procedimiento CLASIFICAR_ASIGNATURA
-- Clasifica la carga de una asignatura según sus créditos y la guarda.
-- Resultados obtenidos: 3 créditos -> Carga baja · 5 -> Carga media · 6 -> Carga alta
-- NOTA: los límites exactos (<=3, 4-5, >=6) se reconstruyeron a partir de las
-- evidencias; ajústalos si en tu código original eran otros.
-- =============================================================

CREATE OR REPLACE PROCEDURE CLASIFICAR_ASIGNATURA (
    P_ID_ASIGNATURA IN NUMBER,
    P_NOMBRE        IN VARCHAR2,
    P_CREDITOS      IN NUMBER,
    P_ID_DOCENTE    IN NUMBER
) IS
    V_CLASIFICACION VARCHAR2(30);
BEGIN
    IF P_CREDITOS <= 3 THEN
        V_CLASIFICACION := 'Carga baja';
    ELSIF P_CREDITOS <= 5 THEN
        V_CLASIFICACION := 'Carga media';
    ELSE
        V_CLASIFICACION := 'Carga alta';
    END IF;

    INSERT INTO ASIGNATURAS (ID_ASIGNATURA, NOMBRE, CREDITOS, CLASIFICACION, ID_DOCENTE)
    VALUES (P_ID_ASIGNATURA, P_NOMBRE, P_CREDITOS, V_CLASIFICACION, P_ID_DOCENTE);

    COMMIT;

    DBMS_OUTPUT.PUT_LINE(
        'Asignatura registrada: ' || P_NOMBRE ||
        ' | Creditos: ' || P_CREDITOS ||
        ' | Clasificacion: ' || V_CLASIFICACION
    );
END CLASIFICAR_ASIGNATURA;
/

SHOW ERRORS PROCEDURE CLASIFICAR_ASIGNATURA;

SELECT OBJECT_NAME, OBJECT_TYPE, STATUS
FROM USER_OBJECTS
WHERE OBJECT_NAME = 'CLASIFICAR_ASIGNATURA';

-- ---------- Registros del proyecto ----------
SET SERVEROUTPUT ON;

BEGIN
    CLASIFICAR_ASIGNATURA(50001, 'Bases de Datos Distribuidas', 5, 40001);
END;
/
BEGIN
    CLASIFICAR_ASIGNATURA(50002, 'Telecomunicaciones', 6, 40002);
END;
/
BEGIN
    CLASIFICAR_ASIGNATURA(50003, 'Ingles', 3, 40003);
END;
/

SELECT * FROM ASIGNATURAS ORDER BY ID_ASIGNATURA;

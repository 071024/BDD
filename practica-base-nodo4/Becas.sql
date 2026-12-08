CREATE OR REPLACE PROCEDURE evaluar_beca (
    p_nombre       IN VARCHAR2,
    p_calificacion IN NUMBER
) IS
    v_beca VARCHAR2(30);
BEGIN
    IF p_calificacion >= 95 AND p_calificacion <= 100 THEN
        v_beca := 'Beca completa';
    ELSIF p_calificacion >= 90 AND p_calificacion < 95 THEN
        v_beca := 'Media beca';
    ELSE
        v_beca := 'Sin beca';
    END IF;

    DBMS_OUTPUT.PUT_LINE(p_nombre || ' (' || p_calificacion || '): ' || v_beca);
END;
/






SET SERVEROUTPUT ON;

BEGIN
    evaluar_beca('Ana', 96);
    evaluar_beca('Luis', 92);
    evaluar_beca('Sofia', 85);
END;
/
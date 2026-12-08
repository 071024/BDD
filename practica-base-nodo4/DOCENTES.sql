-- Tabla DOCENTES 

CREATE TABLE docentes (
    id_docente  NUMBER    PRIMARY KEY,
    nombre  VARCHAR2(50) NOT NULL
);

INSERT INTO docentes VALUES (40001, 'Gabriel');
INSERT INTO docentes VALUES (40002, 'Manuel');
INSERT INTO docentes VALUES (40003, 'Joel');
INSERT INTO docentes VALUES (40004, 'Gabriela');
INSERT INTO docentes VALUES (40005, 'Diego');
INSERT INTO docentes VALUES (40006, 'Gabriela');
INSERT INTO docentes VALUES (40007, 'Ricardo');
INSERT INTO docentes VALUES (40008, 'Andrea');
INSERT INTO docentes VALUES (40009, 'Eduardo');
INSERT INTO docentes VALUES (40010, 'Lucia');
INSERT INTO docentes VALUES (40011, 'Mariana');
COMMIT; 

SELECT * FROM docentes;
-- Tabla ASIGNATURAS  

CREATE TABLE Asignaturas (
    id_Asignatura  NUMBER(8)    PRIMARY KEY,
    nombre  VARCHAR2(50) NOT NULL,
    creditos NUMBER(2) NOT NULL,
    id_docente NUMBER, CONSTRAINT 
fk_docente FOREIGN KEY (id_docente) REFERENCES Docentes(id_docente)
);

INSERT INTO Asignaturas VALUES (50001, 'Matematicas', 5, 40001);
INSERT INTO Asignaturas VALUES (50002, 'Fisica', 4, 40002);
INSERT INTO Asignaturas VALUES (50003, 'Quimica', 4, 40003);
INSERT INTO Asignaturas VALUES (50004, 'Programacion', 5, 40004);
INSERT INTO Asignaturas VALUES (50005, 'Base de datos', 5, 40005); 
COMMIT;   

SELECT * FROM Asignaturas;
-- Tabla ALUMNOS - Nodo 4 (150 registros)

CREATE TABLE alumnos (
    id_matricula NUMBER(8)    PRIMARY KEY,
    nombre       VARCHAR2(50) NOT NULL,
    app          VARCHAR2(50) NOT NULL,
    edad         NUMBER(3)    CHECK (edad BETWEEN 15 AND 99),
    sexo         CHAR(1)      CHECK (sexo IN ('M','F')),
    universidad  VARCHAR2(80),
    correo VARCHAR2(100) NOT NULL
);

INSERT INTO alumnos VALUES (40001, 'Miguel', 'Romero', 24, 'M', 'BUAP', 'miguel.romero40001@email.com');
INSERT INTO alumnos VALUES (40002, 'Jorge', 'Hernandez', 24, 'M', 'UNAM', 'jorge.hernandez40002@email.com');
INSERT INTO alumnos VALUES (40003, 'Ximena', 'Garcia', 21, 'F', 'UNAM', 'ximena.garcia40003@email.com');
INSERT INTO alumnos VALUES (40004, 'Gabriela', 'Herrera', 20, 'F', 'Tec de Monterrey', 'gabriela.herrera40004@email.com');
INSERT INTO alumnos VALUES (40005, 'Diego', 'Cortes', 18, 'M', 'Tec de Monterrey', 'diego.cortes40005@email.com');
INSERT INTO alumnos VALUES (40006, 'Gabriela', 'Luna', 22, 'F', 'Universidad Autonoma de Tlaxcala', 'gabriela.luna40006@email.com');
INSERT INTO alumnos VALUES (40007, 'Ricardo', 'Aguilar', 23, 'M', 'Instituto Tecnologico de Apizaco', 'ricardo.aguilar40007@email.com');
INSERT INTO alumnos VALUES (40008, 'Andrea', 'Ortiz', 24, 'F', 'UNAM', 'andrea.ortiz40008@email.com');
INSERT INTO alumnos VALUES (40009, 'Eduardo', 'Torres', 22, 'M', 'Instituto Tecnologico de Apizaco', 'eduardo.torres40009@email.com');
INSERT INTO alumnos VALUES (40010, 'Lucia', 'Rivera', 22, 'F', 'Instituto Tecnologico de Apizaco', 'lucia.rivera40010@email.com');
INSERT INTO alumnos VALUES (40011, 'Mariana', 'Castillo', 22, 'F', 'Tec de Monterrey', 'mariana.castillo40011@email.com');
INSERT INTO alumnos VALUES (40012, 'Karla', 'Morales', 24, 'F', 'UNAM', 'karla.morales40012@email.com');
INSERT INTO alumnos VALUES (40013, 'Oscar', 'Perez', 21, 'M', 'Universidad Politecnica de Tlaxcala', 'oscar.perez40013@email.com');
INSERT INTO alumnos VALUES (40014, 'Carlos', 'Martinez', 18, 'M', 'BUAP', 'carlos.martinez40014@email.com');
INSERT INTO alumnos VALUES (40015, 'Gabriela', 'Vazquez', 26, 'F', 'Instituto Politecnico Nacional', 'gabriela.vazquez40015@email.com');
INSERT INTO alumnos VALUES (40016, 'Alejandro', 'Gonzalez', 28, 'M', 'Universidad Autonoma de Tlaxcala', 'alejandro.gonzalez40016@email.com');
INSERT INTO alumnos VALUES (40017, 'Diego', 'Aguilar', 28, 'M', 'BUAP', 'diego.aguilar40017@email.com');
INSERT INTO alumnos VALUES (40018, 'Daniel', 'Morales', 27, 'M', 'Universidad Politecnica de Tlaxcala', 'daniel.morales40018@email.com');
INSERT INTO alumnos VALUES (40019, 'Karla', 'Salazar', 23, 'F', 'Instituto Tecnologico de Apizaco', 'karla.salazar40019@email.com');
INSERT INTO alumnos VALUES (40020, 'Elena', 'Sanchez', 22, 'F', 'Tec de Monterrey', 'elena.sanchez40020@email.com');
INSERT INTO alumnos VALUES (40021, 'Paola', 'Lopez', 23, 'F', 'Universidad Autonoma de Tlaxcala', 'paola.lopez40021@email.com');
INSERT INTO alumnos VALUES (40022, 'Luis', 'Garcia', 23, 'M', 'Instituto Politecnico Nacional', 'luis.garcia40022@email.com');
INSERT INTO alumnos VALUES (40023, 'Ricardo', 'Romero', 28, 'M', 'Universidad Politecnica de Tlaxcala', 'ricardo.romero40023@email.com');
INSERT INTO alumnos VALUES (40024, 'Ricardo', 'Gomez', 20, 'M', 'Tec de Monterrey', 'ricardo.gomez40024@email.com');
INSERT INTO alumnos VALUES (40025, 'Natalia', 'Ortiz', 19, 'F', 'Universidad Politecnica de Tlaxcala', 'natalia.ortiz40025@email.com');
INSERT INTO alumnos VALUES (40026, 'Janeth', 'Flores', 20, 'F', 'Universidad Politecnica de Tlaxcala', 'janeth.flores40026@email.com');
INSERT INTO alumnos VALUES (40027, 'Pedro', 'Gomez', 27, 'M', 'Instituto Tecnologico de Apizaco', 'pedro.gomez40027@email.com');
INSERT INTO alumnos VALUES (40028, 'Oscar', 'Perez', 23, 'M', 'Tec de Monterrey', 'oscar.perez40028@email.com');
INSERT INTO alumnos VALUES (40029, 'Valeria', 'Ruiz', 19, 'F', 'BUAP', 'valeria.ruiz40029@email.com');
INSERT INTO alumnos VALUES (40030, 'Jessica', 'Cortes', 21, 'F', 'Instituto Tecnologico de Apizaco', 'jessica.cortes40030@email.com');
INSERT INTO alumnos VALUES (40031, 'Carlos', 'Romero', 20, 'M', 'UNAM', 'carlos.romero40031@email.com');
INSERT INTO alumnos VALUES (40032, 'Daniela', 'Mendoza', 18, 'F', 'UNAM', 'daniela.mendoza40032@email.com');
INSERT INTO alumnos VALUES (40033, 'Eduardo', 'Gomez', 18, 'M', 'Instituto Tecnologico de Apizaco', 'eduardo.gomez40033@email.com');
INSERT INTO alumnos VALUES (40034, 'Valeria', 'Herrera', 24, 'F', 'Instituto Politecnico Nacional', 'valeria.herrera40034@email.com');
INSERT INTO alumnos VALUES (40035, 'Alejandra', 'Rodriguez', 21, 'F', 'BUAP', 'alejandra.rodriguez40035@email.com');
INSERT INTO alumnos VALUES (40036, 'Carlos', 'Sanchez', 24, 'M', 'BUAP', 'carlos.sanchez40036@email.com');
INSERT INTO alumnos VALUES (40037, 'Javier', 'Rivera', 21, 'M', 'BUAP', 'javier.rivera40037@email.com');
INSERT INTO alumnos VALUES (40038, 'Carlos', 'Ramirez', 22, 'M', 'Universidad Autonoma de Tlaxcala', 'carlos.ramirez40038@email.com');
INSERT INTO alumnos VALUES (40039, 'Ximena', 'Sanchez', 24, 'F', 'Tec de Monterrey', 'ximena.sanchez40039@email.com');
INSERT INTO alumnos VALUES (40040, 'Alejandro', 'Garcia', 23, 'M', 'UNAM', 'alejandro.garcia40040@email.com');
INSERT INTO alumnos VALUES (40041, 'Hugo', 'Cruz', 28, 'M', 'Instituto Politecnico Nacional', 'hugo.cruz40041@email.com');
INSERT INTO alumnos VALUES (40042, 'Elena', 'Romero', 18, 'F', 'BUAP', 'elena.romero40042@email.com');
INSERT INTO alumnos VALUES (40043, 'Javier', 'Rodriguez', 27, 'M', 'Universidad Autonoma de Tlaxcala', 'javier.rodriguez40043@email.com');
INSERT INTO alumnos VALUES (40044, 'Emilio', 'Torres', 28, 'M', 'Universidad Politecnica de Tlaxcala', 'emilio.torres40044@email.com');
INSERT INTO alumnos VALUES (40045, 'Karen', 'Rodriguez', 28, 'F', 'Tec de Monterrey', 'karen.rodriguez40045@email.com');
INSERT INTO alumnos VALUES (40046, 'Gabriela', 'Gomez', 24, 'F', 'BUAP', 'gabriela.gomez40046@email.com');
INSERT INTO alumnos VALUES (40047, 'Fernando', 'Aguilar', 28, 'M', 'Universidad Autonoma de Tlaxcala', 'fernando.aguilar40047@email.com');
INSERT INTO alumnos VALUES (40048, 'Mario', 'Gonzalez', 22, 'M', 'Instituto Politecnico Nacional', 'mario.gonzalez40048@email.com');
INSERT INTO alumnos VALUES (40049, 'Fernanda', 'Castillo', 28, 'F', 'BUAP', 'fernanda.castillo40049@email.com');
INSERT INTO alumnos VALUES (40050, 'Patricia', 'Cruz', 24, 'F', 'Universidad Autonoma de Tlaxcala', 'patricia.cruz40050@email.com');
INSERT INTO alumnos VALUES (40051, 'Karla', 'Cortes', 20, 'F', 'Instituto Tecnologico de Apizaco', 'karla.cortes40051@email.com');
INSERT INTO alumnos VALUES (40052, 'Gabriela', 'Lopez', 24, 'F', 'Tec de Monterrey', 'gabriela.lopez40052@email.com');
INSERT INTO alumnos VALUES (40053, 'Brenda', 'Salazar', 21, 'F', 'UNAM', 'brenda.salazar40053@email.com');
INSERT INTO alumnos VALUES (40054, 'Diego', 'Perez', 28, 'M', 'UNAM', 'diego.perez40054@email.com');
INSERT INTO alumnos VALUES (40055, 'Sergio', 'Herrera', 25, 'M', 'UNAM', 'sergio.herrera40055@email.com');
INSERT INTO alumnos VALUES (40056, 'Jorge', 'Garcia', 27, 'M', 'Instituto Tecnologico de Apizaco', 'jorge.garcia40056@email.com');
INSERT INTO alumnos VALUES (40057, 'Fernando', 'Mendoza', 20, 'M', 'Instituto Tecnologico de Apizaco', 'fernando.mendoza40057@email.com');
INSERT INTO alumnos VALUES (40058, 'Victor', 'Salazar', 26, 'M', 'Instituto Tecnologico de Apizaco', 'victor.salazar40058@email.com');
INSERT INTO alumnos VALUES (40059, 'Daniel', 'Rivera', 19, 'M', 'Instituto Tecnologico de Apizaco', 'daniel.rivera40059@email.com');
INSERT INTO alumnos VALUES (40060, 'Janeth', 'Cruz', 21, 'F', 'Tec de Monterrey', 'janeth.cruz40060@email.com');
INSERT INTO alumnos VALUES (40061, 'Brenda', 'Sanchez', 25, 'F', 'Tec de Monterrey', 'brenda.sanchez40061@email.com');
INSERT INTO alumnos VALUES (40062, 'Sofia', 'Martinez', 19, 'F', 'UNAM', 'sofia.martinez40062@email.com');
INSERT INTO alumnos VALUES (40063, 'Monica', 'Vazquez', 24, 'F', 'BUAP', 'monica.vazquez40063@email.com');
INSERT INTO alumnos VALUES (40064, 'Ximena', 'Reyes', 19, 'F', 'Instituto Politecnico Nacional', 'ximena.reyes40064@email.com');
INSERT INTO alumnos VALUES (40065, 'Karla', 'Aguilar', 22, 'F', 'Tec de Monterrey', 'karla.aguilar40065@email.com');
INSERT INTO alumnos VALUES (40066, 'Miguel', 'Luna', 26, 'M', 'Universidad Autonoma de Tlaxcala', 'miguel.luna40066@email.com');
INSERT INTO alumnos VALUES (40067, 'Pedro', 'Perez', 20, 'M', 'Universidad Politecnica de Tlaxcala', 'pedro.perez40067@email.com');
INSERT INTO alumnos VALUES (40068, 'Alejandro', 'Ramirez', 26, 'M', 'Instituto Tecnologico de Apizaco', 'alejandro.ramirez40068@email.com');
INSERT INTO alumnos VALUES (40069, 'Maria', 'Aguilar', 22, 'F', 'Instituto Tecnologico de Apizaco', 'maria.aguilar40069@email.com');
INSERT INTO alumnos VALUES (40070, 'Alejandra', 'Luna', 27, 'F', 'BUAP', 'alejandra.luna40070@email.com');
INSERT INTO alumnos VALUES (40071, 'Karen', 'Sanchez', 24, 'F', 'Tec de Monterrey', 'karen.sanchez40071@email.com');
INSERT INTO alumnos VALUES (40072, 'Eduardo', 'Herrera', 20, 'M', 'Tec de Monterrey', 'eduardo.herrera40072@email.com');
INSERT INTO alumnos VALUES (40073, 'Rosa', 'Garcia', 27, 'F', 'Universidad Politecnica de Tlaxcala', 'rosa.garcia40073@email.com');
INSERT INTO alumnos VALUES (40074, 'Janeth', 'Luna', 27, 'F', 'Universidad Politecnica de Tlaxcala', 'janeth.luna40074@email.com');
INSERT INTO alumnos VALUES (40075, 'Karen', 'Luna', 25, 'F', 'UNAM', 'karen.luna40075@email.com');
INSERT INTO alumnos VALUES (40076, 'Brenda', 'Gonzalez', 22, 'F', 'Tec de Monterrey', 'brenda.gonzalez40076@email.com');
INSERT INTO alumnos VALUES (40077, 'Rosa', 'Gomez', 20, 'F', 'BUAP', 'rosa.gomez40077@email.com');
INSERT INTO alumnos VALUES (40078, 'Juan', 'Ortiz', 27, 'M', 'Universidad Autonoma de Tlaxcala', 'juan.ortiz40078@email.com');
INSERT INTO alumnos VALUES (40079, 'Daniel', 'Rodriguez', 27, 'M', 'Tec de Monterrey', 'daniel.rodriguez40079@email.com');
INSERT INTO alumnos VALUES (40080, 'Mario', 'Salazar', 19, 'M', 'Instituto Tecnologico de Apizaco', 'mario.salazar40080@email.com');
INSERT INTO alumnos VALUES (40081, 'Pedro', 'Gomez', 28, 'M', 'Universidad Politecnica de Tlaxcala', 'pedro.gomez40081@email.com');
INSERT INTO alumnos VALUES (40082, 'Ricardo', 'Salazar', 18, 'M', 'UNAM', 'ricardo.salazar40082@email.com');
INSERT INTO alumnos VALUES (40083, 'Victor', 'Rivera', 19, 'M', 'Tec de Monterrey', 'victor.rivera40083@email.com');
INSERT INTO alumnos VALUES (40084, 'Miguel', 'Perez', 20, 'M', 'UNAM', 'miguel.perez40084@email.com');
INSERT INTO alumnos VALUES (40085, 'Rosa', 'Ruiz', 19, 'F', 'Tec de Monterrey', 'rosa.ruiz40085@email.com');
INSERT INTO alumnos VALUES (40086, 'Sofia', 'Perez', 28, 'F', 'BUAP', 'sofia.perez40086@email.com');
INSERT INTO alumnos VALUES (40087, 'Patricia', 'Sanchez', 27, 'F', 'Tec de Monterrey', 'patricia.sanchez40087@email.com');
INSERT INTO alumnos VALUES (40088, 'Valeria', 'Ramos', 24, 'F', 'UNAM', 'valeria.ramos40088@email.com');
INSERT INTO alumnos VALUES (40089, 'Andres', 'Castillo', 21, 'M', 'Universidad Politecnica de Tlaxcala', 'andres.castillo40089@email.com');
INSERT INTO alumnos VALUES (40090, 'Ivan', 'Gomez', 26, 'M', 'Instituto Politecnico Nacional', 'ivan.gomez40090@email.com');
INSERT INTO alumnos VALUES (40091, 'Janeth', 'Salazar', 24, 'F', 'UNAM', 'janeth.salazar40091@email.com');
INSERT INTO alumnos VALUES (40092, 'Alejandro', 'Flores', 25, 'M', 'BUAP', 'alejandro.flores40092@email.com');
INSERT INTO alumnos VALUES (40093, 'Gabriela', 'Perez', 26, 'F', 'BUAP', 'gabriela.perez40093@email.com');
INSERT INTO alumnos VALUES (40094, 'Natalia', 'Rivera', 23, 'F', 'BUAP', 'natalia.rivera40094@email.com');
INSERT INTO alumnos VALUES (40095, 'Natalia', 'Hernandez', 20, 'F', 'UNAM', 'natalia.hernandez40095@email.com');
INSERT INTO alumnos VALUES (40096, 'Angel', 'Cortes', 23, 'M', 'UNAM', 'angel.cortes40096@email.com');
INSERT INTO alumnos VALUES (40097, 'Laura', 'Herrera', 22, 'F', 'BUAP', 'laura.herrera40097@email.com');
INSERT INTO alumnos VALUES (40098, 'Andres', 'Salazar', 27, 'M', 'Tec de Monterrey', 'andres.salazar40098@email.com');
INSERT INTO alumnos VALUES (40099, 'Eduardo', 'Martinez', 22, 'M', 'Universidad Autonoma de Tlaxcala', 'eduardo.martinez40099@email.com');
INSERT INTO alumnos VALUES (40100, 'Fernanda', 'Cruz', 27, 'F', 'Instituto Politecnico Nacional', 'fernanda.cruz40100@email.com');
INSERT INTO alumnos VALUES (40101, 'Elena', 'Jimenez', 22, 'F', 'Instituto Tecnologico de Apizaco', 'elena.jimenez40101@email.com');
INSERT INTO alumnos VALUES (40102, 'Fernanda', 'Herrera', 19, 'F', 'Universidad Autonoma de Tlaxcala', 'fernanda.herrera40102@email.com');
INSERT INTO alumnos VALUES (40103, 'Alejandro', 'Martinez', 19, 'M', 'Universidad Politecnica de Tlaxcala', 'alejandro.martinez40103@email.com');
INSERT INTO alumnos VALUES (40104, 'Angel', 'Flores', 27, 'M', 'Instituto Politecnico Nacional', 'angel.flores40104@email.com');
INSERT INTO alumnos VALUES (40105, 'Patricia', 'Gonzalez', 28, 'F', 'BUAP', 'patricia.gonzalez40105@email.com');
INSERT INTO alumnos VALUES (40106, 'Elena', 'Romero', 19, 'F', 'UNAM', 'elena.romero40106@email.com');
INSERT INTO alumnos VALUES (40107, 'Luis', 'Romero', 26, 'M', 'Universidad Autonoma de Tlaxcala', 'luis.romero40107@email.com');
INSERT INTO alumnos VALUES (40108, 'Daniela', 'Rodriguez', 22, 'F', 'BUAP', 'daniela.rodriguez40108@email.com');
INSERT INTO alumnos VALUES (40109, 'Brenda', 'Perez', 20, 'F', 'Tec de Monterrey', 'brenda.perez40109@email.com');
INSERT INTO alumnos VALUES (40110, 'Karen', 'Cruz', 26, 'F', 'Instituto Politecnico Nacional', 'karen.cruz40110@email.com');
INSERT INTO alumnos VALUES (40111, 'Roberto', 'Gomez', 20, 'M', 'BUAP', 'roberto.gomez40111@email.com');
INSERT INTO alumnos VALUES (40112, 'Luis', 'Ramirez', 28, 'M', 'Instituto Tecnologico de Apizaco', 'luis.ramirez40112@email.com');
INSERT INTO alumnos VALUES (40113, 'Juan', 'Martinez', 20, 'M', 'Instituto Tecnologico de Apizaco', 'juan.martinez40113@email.com');
INSERT INTO alumnos VALUES (40114, 'Maria', 'Sanchez', 21, 'F', 'UNAM', 'maria.sanchez40114@email.com');
INSERT INTO alumnos VALUES (40115, 'Gerardo', 'Jimenez', 20, 'M', 'Tec de Monterrey', 'gerardo.jimenez40115@email.com');
INSERT INTO alumnos VALUES (40116, 'Ivan', 'Castillo', 28, 'M', 'Instituto Politecnico Nacional', 'ivan.castillo40116@email.com');
INSERT INTO alumnos VALUES (40117, 'Pedro', 'Rivera', 26, 'M', 'UNAM', 'pedro.rivera40117@email.com');
INSERT INTO alumnos VALUES (40118, 'Andres', 'Mendoza', 23, 'M', 'Universidad Politecnica de Tlaxcala', 'andres.mendoza40118@email.com');
INSERT INTO alumnos VALUES (40119, 'Jessica', 'Mendoza', 18, 'F', 'Tec de Monterrey', 'jessica.mendoza40119@email.com');
INSERT INTO alumnos VALUES (40120, 'Gabriela', 'Ruiz', 28, 'F', 'UNAM', 'gabriela.ruiz40120@email.com');
INSERT INTO alumnos VALUES (40121, 'Andres', 'Aguilar', 23, 'M', 'Tec de Monterrey', 'andres.aguilar40121@email.com');
INSERT INTO alumnos VALUES (40122, 'Paola', 'Salazar', 23, 'F', 'Instituto Tecnologico de Apizaco', 'paola.salazar40122@email.com');
INSERT INTO alumnos VALUES (40123, 'Elena', 'Garcia', 27, 'F', 'Universidad Politecnica de Tlaxcala', 'elena.garcia40123@email.com');
INSERT INTO alumnos VALUES (40124, 'Monica', 'Cortes', 19, 'F', 'Universidad Autonoma de Tlaxcala', 'monica.cortes40124@email.com');
INSERT INTO alumnos VALUES (40125, 'Alejandra', 'Vazquez', 26, 'F', 'Tec de Monterrey', 'alejandra.vazquez40125@email.com');
INSERT INTO alumnos VALUES (40126, 'Paola', 'Garcia', 21, 'F', 'Instituto Politecnico Nacional', 'paola.garcia40126@email.com');
INSERT INTO alumnos VALUES (40127, 'Mario', 'Cortes', 20, 'M', 'Instituto Politecnico Nacional', 'mario.cortes40127@email.com');
INSERT INTO alumnos VALUES (40128, 'Raul', 'Salazar', 26, 'M', 'Tec de Monterrey', 'raul.salazar40128@email.com');
INSERT INTO alumnos VALUES (40129, 'Eduardo', 'Mendoza', 22, 'M', 'UNAM', 'eduardo.mendoza40129@email.com');
INSERT INTO alumnos VALUES (40130, 'Patricia', 'Garcia', 18, 'F', 'BUAP', 'patricia.garcia40130@email.com');
INSERT INTO alumnos VALUES (40131, 'Karla', 'Diaz', 21, 'F', 'Instituto Politecnico Nacional', 'karla.diaz40131@email.com');
INSERT INTO alumnos VALUES (40132, 'Valeria', 'Ramos', 24, 'F', 'Instituto Politecnico Nacional', 'valeria.ramos40132@email.com');
INSERT INTO alumnos VALUES (40133, 'Ana', 'Perez', 24, 'F', 'BUAP', 'ana.perez40133@email.com');
INSERT INTO alumnos VALUES (40134, 'Ximena', 'Vazquez', 26, 'F', 'Universidad Politecnica de Tlaxcala', 'ximena.vazquez40134@email.com');
INSERT INTO alumnos VALUES (40135, 'Valeria', 'Luna', 21, 'F', 'Instituto Politecnico Nacional', 'valeria.luna40135@email.com');
INSERT INTO alumnos VALUES (40136, 'Andrea', 'Perez', 21, 'F', 'Instituto Tecnologico de Apizaco', 'andrea.perez40136@email.com');
INSERT INTO alumnos VALUES (40137, 'Javier', 'Cortes', 22, 'M', 'Universidad Politecnica de Tlaxcala', 'javier.cortes40137@email.com');
INSERT INTO alumnos VALUES (40138, 'Jessica', 'Aguilar', 24, 'F', 'Universidad Politecnica de Tlaxcala', 'jessica.aguilar40138@email.com');
INSERT INTO alumnos VALUES (40139, 'Karla', 'Ramirez', 22, 'F', 'UNAM', 'karla.ramirez40139@email.com');
INSERT INTO alumnos VALUES (40140, 'Roberto', 'Ramirez', 27, 'M', 'Universidad Politecnica de Tlaxcala', 'roberto.ramirez40140@email.com');
INSERT INTO alumnos VALUES (40141, 'Diana', 'Gonzalez', 27, 'F', 'Tec de Monterrey', 'diana.gonzalez40141@email.com');
INSERT INTO alumnos VALUES (40142, 'Pedro', 'Mendoza', 19, 'M', 'Instituto Politecnico Nacional', 'pedro.mendoza40142@email.com');
INSERT INTO alumnos VALUES (40143, 'Fernando', 'Ortiz', 21, 'M', 'Instituto Politecnico Nacional', 'fernando.ortiz40143@email.com');
INSERT INTO alumnos VALUES (40144, 'Miguel', 'Aguilar', 23, 'M', 'Instituto Tecnologico de Apizaco', 'miguel.aguilar40144@email.com');
INSERT INTO alumnos VALUES (40145, 'Diego', 'Perez', 19, 'M', 'Universidad Autonoma de Tlaxcala', 'diego.perez40145@email.com');
INSERT INTO alumnos VALUES (40146, 'Sofia', 'Lopez', 23, 'F', 'Universidad Politecnica de Tlaxcala', 'sofia.lopez40146@email.com');
INSERT INTO alumnos VALUES (40147, 'Mariana', 'Ortiz', 20, 'F', 'Instituto Politecnico Nacional', 'mariana.ortiz40147@email.com');
INSERT INTO alumnos VALUES (40148, 'Pedro', 'Salazar', 18, 'M', 'Tec de Monterrey', 'pedro.salazar40148@email.com');
INSERT INTO alumnos VALUES (40149, 'Fernanda', 'Ortiz', 21, 'F', 'Universidad Politecnica de Tlaxcala', 'fernanda.ortiz40149@email.com');
INSERT INTO alumnos VALUES (40150, 'Alejandro', 'Aguilar', 23, 'M', 'Instituto Politecnico Nacional', 'alejandro.aguilar40150@email.com');


COMMIT;

SELECT * FROM alumnos;





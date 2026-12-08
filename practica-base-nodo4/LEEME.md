# Práctica base de Nodo 4

Scripts de la práctica previa, hecha de forma **local** en Nodo 4 (esquema NODO4), antes de la integración distribuida.

- `DOCENTES.sql`: tabla DOCENTES (ID y nombre) con 11 registros.
- `ASIGNATURAS.sql`: tabla ASIGNATURAS con llave foránea hacia DOCENTES. Ejecutar **después** de `DOCENTES.sql`, porque la llave foránea necesita que DOCENTES ya exista.
- `alumnos.sql`: tabla ALUMNOS con 150 registros de prueba (datos ficticios).
- `Becas.sql`: procedimiento `evaluar_beca`, que clasifica por calificación (≥95 beca completa, 90–94 media beca).

Aquí la llave foránea sí funciona porque las dos tablas están en la misma base. En el proyecto distribuido (`nodo1/` y `nodo4/`) las tablas quedan en servidores distintos y la relación pasa a ser lógica.

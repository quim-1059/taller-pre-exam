--ingresamos datos la tabla programa 
INSERT INTO centro.programa
(Id_programa, codigo, nombre, nivel, duracion_meses)
VALUES
(1, 'ADSO-001', 'Software', 'tecnologo', 24),
(2, 'CONT-002', 'Contabilidad', 'tecnico', 18),
(3, 'GEST-003', 'Administracion', 'tecnologo', 24),
(4, 'MEC-004', 'Mecanica', 'tecnico', 12),
(5, 'AUX-005', 'Enfermeria', 'auxiliar', 6);

--vamos a agregar un error en el check de duracion programa
INSERT INTO centro.programa
(Id_programa, codigo, nombre, nivel, duracion_meses)
VALUES
(90, 'TEST-090', 'Prueba', 'tecnico', 2);
--el error que nos muestra es:ERROR:  el nuevo registro para la relación «programa» viola la restricción «check» «chk_duracion_meses»


--ingresamos datos a la tbla instructor 
INSERT INTO centro.instructor
(Id_instructor, documento, nombre, apellido, correo, area)
VALUES
(1, '1034567849', 'Carlos', 'Martinez', 'carlos@gmail.com', 'Programacion'),
(2, '1098345675', 'Laura', 'Rodriguez', 'laura@yahoo.com', 'Contabilidad'),
(3, '1029846658', 'Andres', 'Gomez', 'andres@outlook.com', 'Administracion'),
(4, '1859373648', 'Maria', 'Lopez', 'maria@hotmail.com', 'Mecanica'),
(5, '1758472903', 'Jorge', 'Ramirez', 'jorge@gmail.com', 'Enfermeria');

--vamos a agregar un error en el domain documento
INSERT INTO centro.instructor
(Id_instructor, documento, nombre, apellido, correo, area)
VALUES
(90, '123456789', 'Pedro', 'Lopez', 'pedro@gmail.com', 'Programacion');
--el error que nos muestra es:ERROR:  value for domain centro.dom_documento violates check constraint "dom_documento_check" 


--ingresamos datos a la tabla ficha 
INSERT INTO centro.ficha
(Id_ficha, numero_ficha, fecha_inicio, fecha_fin, estado, Id_programa)
VALUES
(1, 2870001, '2026-01-15', '2027-12-15', 'activa', 1),
(2, 2870002, '2026-02-01', '2027-08-01', 'activa', 2),
(3, 2870003, '2026-03-10', '2028-03-10', 'activa', 3),
(4, 2870004, '2026-04-05', '2027-04-05', 'activa', 4),
(5, 2870005, '2026-05-20', '2026-11-20', 'finalizada', 5);

--ingresamos datos a la tabla aprendiz 
INSERT INTO centro.aprendiz
(Id_aprendiz, documento, tipo_documento, nombre, apellido, correo, estado, Id_ficha)
VALUES
(1, '1034567890', 'CC', 'Daniel', 'Perez', 'daniel@gmail.com', 'en_formacion', 1),
(2, '1098765432', 'CC', 'Sofia', 'Torres', 'sofia@yahoo.com', 'en_formacion', 2),
(3, '1023456789', 'TI', 'Pedro', 'Gonzalez', 'pedro@outlook.com', 'condicionado', 3),
(4, '1856789345', 'CC', 'Valentina', 'Ruiz', 'valentina@hotmail.com', 'certificado', 4),
(5, '1756789234', 'CC', 'Andres', 'Castro', 'andres@gmail.com', 'en_formacion', 5);


--ingresamos datos a la tabla evidencia 
INSERT INTO centro.evidencia
(Id_evidencia, nombre, tipo_evidencia, fecha_entrega, juicio, Id_aprendiz, Id_instructor)
VALUES
(1, 'Taller SQL', 'conocimiento', '2026-09-10', 'aprobado', 1, 1),
(2, 'Exposicion', 'desempeño', '2026-09-15', 'aprobado', 2, 2),
(3, 'Proyecto Web', 'producto', '2026-10-05', 'pendiente', 3, 1),
(4, 'Evaluacion', 'conocimiento', '2026-10-20', 'no_aprobado', 4, 4),
(5, 'Practica', 'desempeño', '2026-11-10', 'aprobado', 5, 5);


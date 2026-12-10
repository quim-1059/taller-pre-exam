--Ingresamos datos a la tabla socio 
INSERT INTO gimnasio.socio
(id_socio, documento, nombre, apellido, fecha_nacimiento, genero, telefono, estado)
VALUES (1, '1034567849', 'Lina', 'Llanten', '2000-05-15', 'femenino', '3234565432', 'activo'),
       (2, '1098345675', 'Natalia', 'Quinayaz', '1998-08-20', 'femenino', '3193456784', 'activo'),
       (3, '1029846658', 'Kiwi', 'Gomez', '2002-03-10', 'masculino', '3234564321', 'inactivo'),
        (4, '1859373648', 'Maria', 'Guauña', '1995-11-05', 'femenino', '3507897654', 'suspendido'),
        (5, '1758472903', 'Ana', 'Tosne', '2001-09-12', 'femenino', '3156786543', 'activo');

		
--vamos a poner un error en documento 	
INSERT INTO gimnasio.socio
(id_socio, documento, nombre, apellido, fecha_nacimiento, genero, telefono, estado)
VALUES
(90, '123456789', 'Pedro', 'Lopez', '2000-05-15', 'masculino', '3234567890', 'activo');
-- el error que nos muestra es:ERROR:  el valor para el dominio gimnasio.dom_documento viola la restricción «check» «dom_documento_check» 

		
--Ingresamos datos a la plan 
INSERT INTO gimnasio.plan
(id_plan, nombre, duracion_dias, precio, tipo_plan)
VALUES
(11, 'Plan Basico','30', '5000000', 'mensual'),
(12, 'Plan Premium', '90', '13500000', 'trimestral'),
(13, 'Plan Fitness', '180', '25000000', 'semestral'),
(14, 'Plan Completo', '365', '45000000', 'anual'),
(15, 'Plan Economico', '30', '4000000', 'mensual');

--vamos a poner otro error en el check de duracion dias 
INSERT INTO gimnasio.plan
(id_plan, nombre, duracion_dias, precio, tipo_plan)
VALUES
(90, 'Plan Prueba', 20, 50000.00, 'mensual');
--al querer ejecutar el codigo nos muestra  esto:ERROR:  el nuevo registro para la relación «plan» viola la restricción «check» «chk_duracion_dias»


INSERT INTO gimnasio.entrenador
(id_entrenador, nombre, apellido, especialidad, turno)
VALUES
(16, 'Carlos', 'Martinez', 'Musculacion', 'mañana'),
(17, 'Laura', 'Rodriguez', 'Yoga', 'tarde'),
(18, 'Andres', 'Gomez', 'Spinning', 'noche'),
(19, 'Daniela', 'Lopez', 'Pilates', 'mañana'),
(20, 'Jorge', 'Ramirez', 'Funcional', 'tarde');


INSERT INTO gimnasio.membresia
(id_membresia, fecha_inicio, fecha_fin, valor_pagado, id_socio, id_plan)
VALUES
(21, '2026-11-01', '2026-12-01', '5000000', '1', '11'),
(22, '2026-10-15', '2027-01-15', '13500000', '2', '12'),
(23, '2026-09-01', '2027-03-01', '25000000', '3', '13'),
(24, '2026-08-01', '2027-08-01', '45000000', '4', '14'),
(25, '2026-12-01', '2026-12-31', '4000000', '5', '15');


INSERT INTO gimnasio.asistencia(id_asistencia, fecha, hora_entrada, hora_salida, id_socio, id_entrenador)
VALUES (26, '2026-12-01', '07:00:00', '08:30:00', '1', '16'),
       (27, '2026-12-02', '09:00:00', '10:30:00', '2', '17'),
        (28, '2026-12-03', '17:00:00', '18:30:00', '3', '18'),
        (29, '2026-12-04', '06:00:00', '07:30:00', '4', '19'),
         (30, '2026-12-05', '14:00:00', '15:30:00', '5', '20');




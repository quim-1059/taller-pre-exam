--ingresamos datos a la tabla propietario 
INSERT INTO 
clinica.propietario(Id_propietario,documento,nombre,apellido, telefono,direccion,barrio)
VALUES  (1,'1034567849','lina','llanten','323456543', 'carrera99','la esmeralda'),
        (2,'1098345675','natalia','quinayaz','319345678', 'carrera56','el uvo'),
		(3,'1029846658','kiwi','gomez', '323456432','carrera77','bellavista'),
		(4,'1859373648','maria','guauña', '350789765','carrera66','torres'),
		(5,'1758472903','ana','tosne','315678654','carrera2','centro');

--ingresamos datos a la tabla veterinario 
INSERT INTO 
clinica.veterinario(Id_veterinario,tarjeta_profesional,nombre,apellido,especialidad)
VALUES  (6, '231-673', 'maria', 'guampe', 'dermatologia'),
        (7, '789-238', 'daniel', 'tosne', 'cirugia'),
	    (8,'678-267', 'jua', 'mera', 'cardiologia'),
	    (9,'345-564', 'jose', 'garzon', 'medicina_general'),
	    (10,'234-987', 'pedro', 'astaiza', 'oncologia');

--ingresamos datos a la tabla mascota
INSERT INTO 
clinica.mascota(Id_mascota,nombre_mascota,especie,raza,sexo,fecha_nacimiento,Peso_kg,Id_propietario)
VALUES(11,'Max','perro','Labrador','macho','2022-05-15','25.50','1'),
      (12,'Luna','gato','Siames','hembra','2023-08-20','4.20','2'),
      (13,'mathius','ave','Canario','macho','2024-03-10','0.50','3'),
      (14,'Nieve','conejo','Cabeza de leon','hembra','2023-11-05','2.30','4'),
      (15,'Toby','perro','Poodle','macho','2020-09-12','8.50','5');


--intento incorrecto
--violacion de dominio dom_peso
--superamos el peso maximo del DOMAIN 
INSERT INTO clinica.mascota
(Id_mascota,nombre_mascota,especie,raza,sexo,fecha_nacimiento,Peso_kg,Id_propietario)
VALUES
(6,'Bruno','perro','Gran danes','macho','2024-05-10','150','1');
-- el error que nos sale al ejecutar el inser into es:ERROR:  el valor para el dominio clinica.dom_peso viola la restricción «check» «dom_peso_check» 



--ingresamos datos a la tabla consulta
INSERT INTO
clinica.consulta(Id_consulta,fecha_hora,motivo,diagnostico,tipo_consulta,valor,Id_veterinario,Id_mascota)
VALUES  (16,'2026-08-10','Dolor de estomago','Gastritis','general','50000','6','11'),
        (17,'2026-08-15','Dificultad para respirar','Infeccion respiratoria','urgencia','8500000','7','12'),
        (18,'2026-08-20','Revision de rutina','Buen estado de salud','control','350000','8','13'),
        (19,'2026-08-25','Fractura en una pata','Fractura leve','cirugia','25000000','9','14'),
        (20,'2026-09-01','Aplicacion de vacuna','Vacunacion completa','vacunacion','60000','10','15');

--ingresamos datos a la tabla vacuna_aplicada 
INSERT INTO
clinica.vacuna_aplicada(Id_vacuna_aplicada,nombre_vacuna,dosis,fecha_proxima,Id_consulta)
VALUES(21,'Antirrabica','1 ml','2026-09-30','16'),
      (22,'Triple felina','1 ml','2026-10-15','17'),
      (23,'Newcastle','0.5 ml','2026-09-20','18'),
      (24,'Mixomatosis','1 dosis','2026-11-05','19'),
      (25,'Parvovirus','1 ml','2026-12-01','20');


--intento incorrecto
--violacion de CHECK DE FECHA PROXIMA 
--PONEMOS UNA FECHA INCORRECTA, ES DECIR UNA FECHA QUE YA PASO	
INSERT INTO clinica.vacuna_aplicada
(Id_vacuna_aplicada,nombre_vacuna,dosis,fecha_proxima,Id_consulta)
VALUES  (6,'Rabia','1 ml','2026-08-20','17');
-- el error que nos sale al ejecutar el inser into es:ERROR:  el nuevo registro para la relación «vacuna_aplicada» viola la restricción «check» «chk_fecha_proxima»
La fila que falla contiene (6, Rabia, 1 ml, 2026-08-20, 17). 
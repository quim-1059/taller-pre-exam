--ingresamos datos a la tabla productor 
INSERT INTO 
cooperativa.productor(Id_productor,Documento,Apellido,Telefono,Correo,Municipio,Fecha_afiliacion)
VALUES(1,'1023456734','Benavidez','3162345677','benavidez16@gmail.com','Tambo','2024-12-03'),
      (2,'1023456578','Toro','3234567898','toro123@gmail.com','timbio','2025-11-12'),
	  (3,'1023456776','Cruz','3234567665','cruz12@gmail.com','Jamabalo','2023-12-03'),
	  (4,'1022345678','gomez','3124567876','gomez456@gmail.com','pitalito','2022-10-07'),
	  (5,'1054567876','serna','3124567898','serna234@gmail.com','totoro','2022-11-09');
--intento incorrecto
--violacion de dominio dom_documento 
--agregamos un numero de mas 
	  INSERT INTO
	  cooperativa.productor(Id_productor,Documento,Apellido,Telefono,Correo,Municipio,Fecha_afiliacion)
VALUES(6,'10234567344','dorado','3162345677','dorado16@gmail.com','Tambo','2024-12-03'),
      (7,'10234565787','vega','3234567898','vega123@gmail.com','timbio','2025-11-12');
-- el error que nos sale al ejecutar el inser into es: el valor para el dominio cooperativa.dom_documento viola la restricción «check» «dom_documento_check» 




--ingresamos datos a la tabla finca
INSERT INTO 
cooperativa.finca(Id_finca,Nombre_finca,Vereda_finca,Municipio_finca, Altitud_msnm, Hectareas,Id_productor)
VALUES(11,'macarena','torres','tambo','900','10','2'),
      (12,'florecita','pandiguando','jambalo','1000','20','3'),
	  (13,'esperanza','la cuchilla','timbio','1100','30','1'),
	  (14,'paraiso','la palma','totoro','1200','40','5'),
	  (15,'naranjos','los angeles','popayan','1300','23','4');
--intento incorrecto 
--violacion de un check en altitud 
--ponemos un numero menor del que nos piden en el check 

INSERT INTO 
cooperativa.finca(Id_finca,Nombre_finca,Vereda_finca,Municipio_finca, Altitud_msnm, Hectareas,Id_productor)
VALUES(16,'macarenaa','torress','tamboo','400','10','2'),
      (17,'florecitaa','pandiguandoo','jambaloo','100','20','3');
-- el error que nos arroja es:ERROR:  el nuevo registro para la relación «finca» viola la restricción «check» «chk_altitud_msnm»




--ingresamos datos a la tabla lote_cafe
INSERT INTO 
cooperativa.lote_cafe(Id_lote_cafe,fecha_entrega,kilos, variedad,proceso, factor_rendimiento, estado, Id_finca)
VALUES(21,'2022-12-03','200','tabi','lavado','85','aprobado','11'),
      (22,'2023-12-09','300','geisha','natural','90','rechazado','12'),
	  (23,'2025-12-05','500','colombia','honey','98','en_analisis','13'),
      (24,'2023-11-11','1000','caturra','natural','100','recibido','14'),
	  (25,'2026-10-10','2000','tabi','lavado','82','rechazado','15');


--ingresamos datos a la tabla pago 
INSERT INTO 
cooperativa.pago(Id_pago,fecha_pago,valor_kilo,valor_total,medio_pago,Id_lote_cafe)
VALUES(31,'2025-12-09','1500','30000','transferencia','21'),
      (32,'2026-11-08','1500','10000','cheque','22'),
	  (33,'2022-12-11','2000','500000','efectivo','23'),
	  (34,'2021-7-09','1000','370000','cheque','24'),
	  (35,'2023-12-14','3000','1000000','efectivo','25');
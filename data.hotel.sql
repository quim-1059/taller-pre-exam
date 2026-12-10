--ingresamos datos a la tabla huesped
INSERT INTO hotel.huesped
(Id_huesped, tipo_documento, numero_documento, nombre, apellido, nacionalidad, correo)
VALUES
(1, 'CC', '1034567849', 'Lina', 'Llanten', 'Colombiana', 'lina@gmail.com'),
(2, 'CE', '1098345675', 'Natalia', 'Quinayaz', 'Colombiana', 'natalia@yahoo.com'),
(3, 'pasaporte', 'PA12345678', 'Kiwi', 'Gomez', 'Colombiana', 'kiwi@outlook.com'),
(4, 'TI', '1859373648', 'Maria', 'Guauña', 'Colombiana', 'maria@hotmail.com'),
(5, 'CC', '1758472903', 'Ana', 'Tosne', 'Colombiana', 'ana@correo.co');

--vamos a agregar un error al domain, en el correo de huesped
INSERT INTO hotel.huesped
(Id_huesped, tipo_documento, numero_documento, nombre, apellido, nacionalidad, correo)
VALUES
(90, 'CC', '1234567890', 'Pedro', 'Lopez', 'Colombiana', 'pedrogmail.com');
--el error que nos aparece es:ERROR:  value for domain hotel.dom_correo violates check constraint "dom_correo_check" 


--ingresamos datos a la tabla habitacion 
INSERT INTO hotel.habitacion
(Id_habitacion, numero_habitacion, tipo_habitacion, piso, capacidad, tarifa_noche, estado)
VALUES
(11, 101, 'sencilla', 1, 1, 90000.00, 'disponible'),
(12, 102, 'doble', 1, 2, 130000.00, 'disponible'),
(13, 201, 'triple', 2, 3, 180000.00, 'ocupada'),
(14, 301, 'suite', 3, 4, 300000.00, 'disponible'),
(15, 401, 'doble', 4, 2, 150000.00, 'disponible');

--vamos a agregar un error en el check de habitacion
INSERT INTO hotel.habitacion
(Id_habitacion, numero_habitacion, tipo_habitacion, piso, capacidad, tarifa_noche, estado)
VALUES
(90, 501, 'doble', 5, 2, 150000.00, 'disponible');
--el error que nos muestra es:ERROR:  el nuevo registro para la relación «habitacion» viola la restricción «check» «chk_piso»

--ingresamos datos a la tbla servicio
INSERT INTO hotel.servicio
(Id_servicio, nombre, precio)
VALUES
(31, 'Desayuno', 18000.00),
(32, 'Minibar', 25000.00),
(33, 'Lavanderia', 30000.00),
(34, 'Restaurante', 45000.00),
(35, 'Spa', 80000.00);


--ingresamos datos a la tbla servicio reserva
INSERT INTO hotel.reserva
(Id_reserva, fecha_entrada, fecha_salida, num_personas, estado_reserva, Id_huesped, Id_habitacion)
VALUES
(41, '2026-11-01', '2026-11-03', 1, 'finalizada', 1, 11),
(42, '2026-11-05', '2026-11-08', 2, 'finalizada', 2, 12),
(43, '2026-12-09', '2026-12-11', 3, 'confirmada', 3, 13),
(44, '2026-12-15', '2026-12-17', 2, 'pendiente', 4, 14),
(45, '2026-12-20', '2026-12-22', 2, 'confirmada', 5, 15);


--ingresamos datos a la tbla servicio consumo
INSERT INTO hotel.consumo
(Id_consumo, cantidad, fecha, Id_reserva, Id_servicio)
VALUES
(51, 2, '2026-11-02', 41, 31),
(52, 1, '2026-11-06', 42, 32),
(53, 2, '2026-12-10', 43, 33),
(54, 1, '2026-12-16', 44, 34),
(55, 2, '2026-12-21', 45, 35);


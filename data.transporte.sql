--ingresamos datos a la tabla ruta 
INSERT INTO transporte.ruta
(id_ruta, origen, destino, distancia_km, duracion_estimada)
VALUES
(1, 'Popayan', 'Cali', '14000', '03:30:00'),
(2, 'Popayan', 'Pasto', '25000', '06:00:00'),
(3, 'Cali', 'Bogota', '46000', '10:00:00'),
(4, 'Popayan', 'Santander de Quilichao', '10000', '02:30:00'),
(5, 'Bogota', 'Medellin', '41500', '09:00:00');

--ingresamos datos a la tabla bus 
INSERT INTO transporte.bus
(id_bus, placa, numero_interno, marca, modelo_anio, capacidad, tipo_vehiculo)
VALUES
(11, 'ABC123', '101', 'Chevrolet', '2018', '40', 'bus'),
(12, 'DEF456', '102', 'Mercedes', '2020', '30', 'buseta'),
(13, 'GHI789', '103', 'Hino', '2019', '25', 'microbus'),
(14, 'JKL012', '104', 'Nissan', '2022', '15', 'van'),
(15, 'MNO345', '105', 'Volvo', '2023', '50', 'bus');

--vamos a agregar un error en el domain de placa
INSERT INTO transporte.bus
(id_bus, placa, numero_interno, marca, modelo_anio, capacidad, tipo_vehiculo)
VALUES
(90, 'abc123', 190, 'Chevrolet', 2020, 40, 'bus');
--al ejecutar el codigo nos muestra:ERROR:  value for domain transporte.dom_placa_bus violates check constraint "dom_placa_bus_check" 

--vamos a agregar un error en check, capacidad de bus 
INSERT INTO transporte.bus
(id_bus, placa, numero_interno, marca, modelo_anio, capacidad, tipo_vehiculo)
VALUES
(91, 'XYZ789', 191, 'Mercedes', 2020, 7, 'bus');
--el error que nos muestra en pantalla es:ERROR:  el nuevo registro para la relación «bus» viola la restricción «check» «chk_capacidad»


--ingresamos datos a la tabla conductor 
INSERT INTO transporte.conductor
(id_conductor, documento, nombre, apellido, numero_licencia, categoria_licencia, vencimiento_licencia)
VALUES
(21, '1034567849', 'Carlos', 'Martinez', 'LIC123456', 'C2', '2028-05-15'),
(22, '1098345675', 'Andres', 'Gomez', 'LIC234567', 'C3', '2029-08-20'),
(23, '1029846658', 'Luis', 'Rodriguez', 'LIC345678', 'B2', '2027-03-10'),
(24, '1859373648', 'Maria', 'Lopez', 'LIC456789', 'B3', '2028-11-05'),
(25, '1758472903', 'Jorge', 'Ramirez', 'LIC567890', 'C2', '2029-09-12');

--ingresamos datos a la tabla viaje 
INSERT INTO transporte.viaje
(id_viaje, fecha_salida, hora_salida, estado, id_ruta, id_bus, id_conductor)
VALUES
(31, '2026-12-11', '06:00:00', 'programado', '1', '11', '21'),
(32, '2026-12-12', '08:30:00', 'programado', '2', '12', '22'),
(33, '2026-12-13', '07:00:00', 'programado', '3', '13', '23'),
(34, '2026-12-14', '09:00:00', 'programado', '4', '14', '24'),
(35, '2026-12-15', '05:30:00', 'programado', '5', '15', '25');

--ingresamos datoss a la tabla tiquete 
INSERT INTO transporte.tiquete
(id_tiquete, documento_pasajero, nombre_pasajero, numero_silla, valor, id_viaje)
VALUES
(41, '1034567890', 'Ana Perez', '1', '3500000', '31'),
(42, '1098765432', 'Pedro Lopez', '2', '4500000', '32'),
(43, '1023456789', 'Laura Gomez', '3', '8000000', '33'),
(44, '1856789345', 'Daniel Ruiz', '4', '2500000', '34'),
(45, '1756789234', 'Sofia Torres', '5', '7000000', '35');
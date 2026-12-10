--ingresamos datos a la tbla cliente
INSERT INTO taller.cliente
(Id_cliente, documento, nombre, apellido, telefono, correo)
VALUES
(1, '1034567849', 'Lina', 'Llanten', '3234565432', 'lina@gmail.com'),
(2, '1098345675', 'Natalia', 'Quinayaz', '3193456784', 'natalia@yahoo.com'),
(3, '1029846658', 'Kiwi', 'Gomez', '3234564321', 'kiwi@outlook.com'),
(4, '1859373648', 'Maria', 'Guauña', '3507897654', 'maria@hotmail.com'),
(5, '1758472903', 'Ana', 'Tosne', '3156786543', 'ana@correo.co');


--ingresamos datos a la tabla mecanico
INSERT INTO taller.mecanico
(Id_mecanico, nombre, apellido, especialidad, valor_hora)
VALUES
(1, 'Carlos', 'Martinez', 'Motor', 45000.00),
(2, 'Laura', 'Rodriguez', 'Electricidad', 50000.00),
(3, 'Andres', 'Gomez', 'Frenos', 40000.00),
(4, 'Jorge', 'Ramirez', 'Suspension', 42000.00),
(5, 'Pedro', 'Castro', 'Diagnostico', 55000.00);


--ingresamos datos a la tabla vehiculo
INSERT INTO taller.vehiculo
(Id_vehiculo, placa, tipo, marca, linea, modelo_anio, kilometraje, Id_cliente)
VALUES
(1, 'ABC123', 'automovil', 'Chevrolet', 'Spark', 2018, 65000, 1),
(2, 'DEF456', 'camioneta', 'Toyota', 'Hilux', 2020, 45000, 2),
(3, 'GHI789', 'moto', 'Yamaha', 'FZ 150', 2019, 28000, 3),
(4, 'JKL01M', 'camion', 'Hino', 'Dutro', 2022, 35000, 4),
(5, 'MNO345', 'automovil', 'Mazda', 'Mazda 3', 2017, 80000, 5);
--vamos a ingrsar un error en un domain de placa
INSERT INTO taller.vehiculo
(Id_vehiculo, placa, tipo, marca, linea, modelo_anio, kilometraje, Id_cliente)
VALUES
(90, 'abc123', 'automovil', 'Chevrolet', 'Spark', 2020, 50000, 1);
--el error que nos muestra es: ERROR:  value for domain taller.dom_placa violates check constraint "dom_placa_check"

--ingresamos un error al check de kilometraje 
INSERT INTO taller.vehiculo
(Id_vehiculo, placa, tipo, marca, linea, modelo_anio, kilometraje, Id_cliente)
VALUES
(91, 'XYZ789', 'automovil', 'Mazda', 'Mazda 3', 2020, -500, 1);
--el error que nos muestra es:ERROR:  el nuevo registro para la relación «vehiculo» viola la restricción «check» «chk_kilometraje»



--ingresamos datos a la tabla orden_servicio
INSERT INTO taller.orden_servicio
(Id_orden_servicio, fecha_ingreso, fecha_entrega, tipo, horas_trabajo, estado_servicio, Id_vehiculo, Id_mecanico)
VALUES
(1, '2026-11-01', '2026-11-03', 'preventivo', 4, 'terminada', 1, 1),
(2, '2026-11-10', NULL, 'correctivo', 12, 'en_proceso', 2, 2),
(3, '2026-11-15', '2026-11-16', 'diagnostico', 2, 'terminada', 3, 3),
(4, '2026-11-20', NULL, 'latoneria-pintura', 20, 'abierta', 4, 4),
(5, '2026-12-01', '2026-12-05', 'correctivo', 8, 'entregada', 5, 5);


--ingresamos datos a la tabla repuesto usado
INSERT INTO taller.repuesto_usado
(Id_repuesto_usado, descripcion, cantidad, valor_unitario, Id_orden_servicio)
VALUES
(1, 'Filtro de aceite', 1, 25000.00, 1),
(2, 'Aceite para motor', 4, 35000.00, 1),
(3, 'Pastillas de freno', 1, 85000.00, 2),
(4, 'Bujias', 4, 18000.00, 3),
(5, 'Bateria', 1, 280000.00, 3),
(6, 'Llantas', 2, 160000.00, 4),
(7, 'Pintura automotriz', 1, 95000.00, 4),
(8, 'Filtro de aire', 1, 30000.00, 5);

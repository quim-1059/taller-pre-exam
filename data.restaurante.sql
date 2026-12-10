--ingresamos datos a la tabla cliente
INSERT INTO restaurante.cliente
(Id_cliente, nombre, telefono, direccion, barrio)
VALUES
(1, 'Lina', '3234567890', 'Carrera 9 # 10-20', 'La Esmeralda'),
(2, 'Natalia', '3193456784', 'Carrera 5 # 15-30', 'El Uvo'),
(3, 'Kiwi', '3234564321', 'Carrera 7 # 20-15', 'Bellavista'),
(4, 'Maria', '3507897654', 'Carrera 6 # 12-40', 'Torres'),
(5, 'Ana', '3156786543', 'Carrera 2 # 5-10', 'Centro');

--vamos a agregar un error al domain de telefono
INSERT INTO restaurante.cliente
(Id_cliente, nombre, telefono, direccion, barrio)
VALUES
(90, 'Pedro', '2234567890', 'Carrera 10', 'Centro');
--el error que nos muestra es:ERROR:  value for domain restaurante.dom_telefono violates check constraint "dom_telefono_check"


--ingresamos datos a la tabla plato
INSERT INTO restaurante.plato
(Id_plato, nombre, categoria, precio, disponible)
VALUES
(1, 'Empanadas', 'entrada', 8000.00, TRUE),
(2, 'Hamburguesa', 'plato_fuerte', 25000.00, TRUE),
(3, 'Limonada', 'bebida', 7000.00, TRUE),
(4, 'Torta chocolate', 'postre', 9000.00, TRUE),
(5, 'Pasta boloñesa', 'plato_fuerte', 22000.00, FALSE);

--ingresamos datos a la tabla domiciliario
INSERT INTO restaurante.domiciliario
(Id_domiciliario, nombre, telefono, tipo_vehiculo, placa)
VALUES
(1, 'Carlos', '3234567891', 'Motocicleta', 'ABC12D'),
(2, 'Andres', '3193456785', 'Motocicleta', 'DEF34G'),
(3, 'Luis', '3234564322', 'Bicicleta', 'GHI56J'),
(4, 'Jorge', '3507897655', 'Motocicleta', 'KLM78N'),
(5, 'Pedro', '3156786544', 'Bicicleta', 'OPQ90R');

--ingresamos datos a la tabla pedido
INSERT INTO restaurante.pedido
(Id_pedido, fecha_hora, canal, estado, metodo_pago, Id_cliente, Id_domiciliario)
VALUES
(1, '2026-12-08 12:30:00', 'mesa', 'entregado', 'efectivo', 1, NULL),
(2, '2026-12-08 13:00:00', 'domicilio', 'despachado', 'nequi', 2, 1),
(3, '2026-12-09 14:15:00', 'para_llevar', 'entregado', 'tarjeta', 3, NULL),
(4, '2026-12-09 18:30:00', 'domicilio', 'en_preparacion', 'daviplata', 4, 2),
(5, '2026-12-10 19:00:00', 'mesa', 'recibido', 'efectivo', 5, NULL);

--vamos a agregar un error en el check de domiciliario
INSERT INTO restaurante.pedido
(Id_pedido, fecha_hora, canal, estado, metodo_pago, Id_cliente, Id_domiciliario)
VALUES
(90, '2026-12-10 14:00:00', 'domicilio', 'recibido', 'efectivo', 1, NULL);
--el error que nos muestra es:ERROR:  el nuevo registro para la relación «pedido» viola la restricción «check» «chk_domiciliario_canal»
La fila que falla contiene (90, 2026-12-10 14:00:00, domicilio, recibido, efectivo, 1, null). 

--ingresamos datos a la tabla detalle_pedido
INSERT INTO restaurante.detalle_pedido
(id_pedido, id_plato, cantidad, precio_unitario)
VALUES
(1, 1, 2, 8000.00),
(1, 2, 1, 25000.00),
(2, 2, 2, 25000.00),
(2, 3, 2, 7000.00),
(3, 4, 1, 9000.00),
(4, 1, 3, 8000.00),
(4, 3, 2, 7000.00),
(5, 5, 1, 22000.00);
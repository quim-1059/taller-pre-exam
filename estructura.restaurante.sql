-- Eliminamos el esquema base o por defecto
DROP SCHEMA public;

-- Creamos el esquema para nuestra base de datos
CREATE SCHEMA IF NOT EXISTS restaurante;

-- Agregamos el DOMAIN
CREATE DOMAIN restaurante.dom_telefono AS VARCHAR(10)
CHECK (VALUE ~ '^[3][0-9]{9}$');

-- creamos la tabla para la entidad independiente cliente
CREATE TABLE IF NOT EXISTS restaurante.cliente(
    Id_cliente INT UNIQUE NOT NULL PRIMARY KEY,
    nombre VARCHAR(20) NOT NULL,
    telefono restaurante.dom_telefono NOT NULL,
    direccion VARCHAR(50) NOT NULL,
    barrio VARCHAR(30) NOT NULL
);

-- agregamos el ENUM a plato
CREATE TYPE restaurante.categoria_plato AS ENUM ('entrada', 'plato_fuerte', 'bebida', 'postre');

-- Agregamos el DOMAIN
CREATE DOMAIN restaurante.dom_precio AS NUMERIC(10,2)
CHECK (VALUE > 0);

-- creamos la segunda tabla independiente plato 
CREATE TABLE IF NOT EXISTS restaurante.plato(
    Id_plato INT UNIQUE NOT NULL PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    categoria restaurante.categoria_plato NOT NULL,
    precio restaurante.dom_precio NOT NULL,
    disponible BOOLEAN NOT NULL
);

-- creamos la tabla para entidad independiente domiciliario
CREATE TABLE IF NOT EXISTS restaurante.domiciliario(
    Id_domiciliario INT UNIQUE NOT NULL PRIMARY KEY,
    nombre VARCHAR(20) NOT NULL,
    telefono restaurante.dom_telefono NOT NULL,
    tipo_vehiculo VARCHAR(30) NOT NULL,
    placa VARCHAR(10) NOT NULL
);

-- creamos el ENUM para pedido
CREATE TYPE restaurante.canal_pedido AS ENUM ('mesa', 'domicilio', 'para_llevar');

CREATE TYPE restaurante.estado_pedido AS ENUM ('recibido', 'en_preparacion', 'despachado', 'entregado', 'cancelado');

CREATE TYPE restaurante.metodo_pago AS ENUM ('efectivo', 'nequi', 'daviplata', 'tarjeta');

-- creamos la tabla dependiente pedido
CREATE TABLE IF NOT EXISTS restaurante.pedido(
    Id_pedido INT UNIQUE NOT NULL PRIMARY KEY,
    fecha_hora TIMESTAMP NOT NULL,
    canal restaurante.canal_pedido NOT NULL,
    estado restaurante.estado_pedido NOT NULL,
    metodo_pago restaurante.metodo_pago NOT NULL,
    Id_cliente INT NOT NULL,
    CONSTRAINT FK_cliente FOREIGN KEY (Id_cliente)
    REFERENCES restaurante.cliente(Id_cliente),
    Id_domiciliario INT,
    CONSTRAINT FK_domiciliario FOREIGN KEY (Id_domiciliario)
    REFERENCES restaurante.domiciliario(Id_domiciliario),
    CONSTRAINT chk_domiciliario_canal
    CHECK (
	(canal = 'domicilio' AND Id_domiciliario IS NOT NULL)
    OR (canal = 'mesa' AND Id_domiciliario IS NULL)
    OR (canal = 'para_llevar' AND Id_domiciliario IS NULL)
	)
);

-- Agregamos el DOMAIN
CREATE DOMAIN restaurante.dom_cantidad
AS INTEGER CHECK (VALUE BETWEEN 1 AND 50);

-- Creamos la tabla para entidad dependiente detalle_pedido
CREATE TABLE IF NOT EXISTS restaurante.detalle_pedido(
    id_pedido INT NOT NULL,
    id_plato INT NOT NULL,
    cantidad restaurante.dom_cantidad NOT NULL,
    precio_unitario restaurante.dom_precio NOT NULL,
    CONSTRAINT chk_precio_unitario CHECK (precio_unitario > 0),
    CONSTRAINT PK_detalle_pedido PRIMARY KEY (id_pedido, id_plato),
    CONSTRAINT FK_pedido FOREIGN KEY (id_pedido)
    REFERENCES restaurante.pedido(id_pedido),
    CONSTRAINT FK_plato FOREIGN KEY (id_plato)
    REFERENCES restaurante.plato(id_plato)
);
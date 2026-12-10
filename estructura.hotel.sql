-- vamos a eliminar el esquema base o por defecto
DROP SCHEMA public;

-- vamos a crear el esquema para nuestra base de datos
CREATE SCHEMA IF NOT EXISTS hotel;

-- Agregamos el ENUM a nuestra tabla huesped
CREATE TYPE hotel.tipo_documento AS ENUM ('CC', 'CE', 'pasaporte', 'TI');

-- Agregamos el DOMAIN
CREATE DOMAIN hotel.dom_correo AS VARCHAR(120)
CHECK (VALUE ~* '^[A-Z0-9]+@[A-Z0-9]+\.[A-Z]{2,}$');

-- creamos nuestra tabla independiente huesped
CREATE TABLE IF NOT EXISTS hotel.huesped(
    Id_huesped INT UNIQUE NOT NULL PRIMARY KEY,
    tipo_documento hotel.tipo_documento NOT NULL,
    numero_documento VARCHAR(10) NOT NULL,
    nombre VARCHAR(20) NOT NULL,
    apellido VARCHAR(20) NOT NULL,
    nacionalidad VARCHAR(20) NOT NULL,
    correo hotel.dom_correo NOT NULL
);

-- agregamos el ENUM a habitacion
CREATE TYPE hotel.tipo_habitacion AS ENUM ('sencilla', 'doble', 'triple', 'suite');

CREATE TYPE hotel.estado_habitacion AS ENUM ('disponible', 'ocupada', 'mantenimiento');

-- Agregamos el DOMAIN
CREATE DOMAIN hotel.dom_dinero AS NUMERIC(12,2)
CHECK (VALUE > 0);

-- vamos a crear la segunda tabla para la entidad independiente habitacion
CREATE TABLE IF NOT EXISTS hotel.habitacion(
    Id_habitacion INT UNIQUE NOT NULL PRIMARY KEY,
    numero_habitacion INT NOT NULL,
    tipo_habitacion hotel.tipo_habitacion NOT NULL,
    piso INT NOT NULL,
    CONSTRAINT chk_piso CHECK (piso BETWEEN 1 AND 4),
    capacidad INT NOT NULL,
    CONSTRAINT chk_capacidad CHECK (capacidad BETWEEN 1 AND 6),
    tarifa_noche hotel.dom_dinero NOT NULL,
    estado hotel.estado_habitacion NOT NULL
);

-- vamos a crear la segunda tabla para la entidad independiente
CREATE TABLE IF NOT EXISTS hotel.servicio(
    Id_servicio INT UNIQUE NOT NULL PRIMARY KEY,
    nombre VARCHAR(20) NOT NULL,
    precio hotel.dom_dinero NOT NULL
);

-- agregamos el ENUM a reserva
CREATE TYPE hotel.estado_reserva AS ENUM ('pendiente', 'confirmada', 'cancelada', 'finalizada');

-- vamos a crear la tabla dependiente reserva
CREATE TABLE IF NOT EXISTS hotel.reserva(
    Id_reserva INT UNIQUE NOT NULL PRIMARY KEY,
    fecha_entrada DATE NOT NULL,
    fecha_salida DATE NOT NULL,
    CONSTRAINT chk_fecha_salida CHECK (fecha_salida > fecha_entrada),
    num_personas INT NOT NULL,
    CONSTRAINT chk_num_personas CHECK (num_personas BETWEEN 1 AND 6),
    estado_reserva hotel.estado_reserva NOT NULL,
    Id_huesped INT NOT NULL,
    CONSTRAINT FK_huesped FOREIGN KEY (Id_huesped) REFERENCES hotel.huesped(Id_huesped),
    Id_habitacion INT NOT NULL,
    CONSTRAINT FK_habitacion FOREIGN KEY (Id_habitacion) REFERENCES hotel.habitacion(Id_habitacion)
);

-- vamos a crear la tabla para la entidad dependiente consumo
CREATE TABLE IF NOT EXISTS hotel.consumo(
    Id_consumo INT UNIQUE NOT NULL PRIMARY KEY,
    cantidad INT NOT NULL,
    CONSTRAINT chk_cantidad CHECK (cantidad > 0),
    fecha DATE NOT NULL,
    Id_reserva INT NOT NULL,
    CONSTRAINT FK_reserva FOREIGN KEY (Id_reserva)
    REFERENCES hotel.reserva(Id_reserva),
    Id_servicio INT NOT NULL,
    CONSTRAINT FK_servicio FOREIGN KEY (Id_servicio)
    REFERENCES hotel.servicio(Id_servicio)
);
-- Eliminamos el esquema base o por defecto
DROP SCHEMA public;

-- creamos el esquema para nuestra base de datos
CREATE SCHEMA IF NOT EXISTS taller;

-- creamos nuestra tabla independiente cliente
CREATE TABLE IF NOT EXISTS taller.cliente(
    Id_cliente INT UNIQUE NOT NULL PRIMARY KEY,
    documento VARCHAR(10) NOT NULL,
    nombre VARCHAR(10) NOT NULL,
    apellido VARCHAR(10) NOT NULL,
    telefono VARCHAR(10) NOT NULL,
    correo VARCHAR(20) NOT NULL
);

-- creamos el dominio
CREATE DOMAIN taller.dom_dinero AS NUMERIC(12,2)
CHECK (VALUE >= 0);

-- creamos la tabla independiente mecanico
CREATE TABLE IF NOT EXISTS taller.mecanico(
    Id_mecanico INT UNIQUE NOT NULL PRIMARY KEY,
    nombre VARCHAR(20) NOT NULL,
    apellido VARCHAR(20) NOT NULL,
    especialidad VARCHAR(20) NOT NULL,
    valor_hora taller.dom_dinero NOT NULL
);

-- creamos los ENUM
CREATE TYPE taller.tipo_vehiculo AS ENUM ('automovil', 'camioneta', 'moto', 'camion');

CREATE TYPE taller.combustible_vehiculo AS ENUM ('gasolina', 'diesel', 'electrico', 'hibrido', 'gas');

-- creamos el DOMAIN
CREATE DOMAIN taller.dom_placa AS VARCHAR(6)
CHECK (VALUE = UPPER(VALUE) AND (VALUE ~ '^[A-Z]{3}[0-9]{3}$' OR VALUE ~ '^[A-Z]{3}[0-9]{2}[A-Z]$'));



-- creamos la tabla dependiente vehiculo
CREATE TABLE IF NOT EXISTS taller.vehiculo(
    Id_vehiculo INT UNIQUE NOT NULL PRIMARY KEY,
    placa taller.dom_placa NOT NULL,
    tipo taller.tipo_vehiculo NOT NULL,
    marca VARCHAR(20) NOT NULL,
    linea VARCHAR(20) NOT NULL,
    modelo_anio INT NOT NULL,
    CONSTRAINT chk_modelo_anio CHECK (modelo_anio BETWEEN 1980 AND EXTRACT(YEAR FROM CURRENT_DATE)::INT + 1),
    kilometraje INT NOT NULL,
    CONSTRAINT chk_kilometraje CHECK (kilometraje >= 0),
    Id_cliente INT NOT NULL,
    CONSTRAINT FK_cliente FOREIGN KEY (Id_cliente)
    REFERENCES taller.cliente(Id_cliente)
);

-- creamos los ENUM
CREATE TYPE taller.tipo_servicio AS ENUM ('preventivo', 'correctivo', 'diagnostico', 'latoneria-pintura');

CREATE TYPE taller.estado_servicio AS ENUM ('abierta', 'en_proceso', 'terminada', 'entregada');

-- creamos la tabla dependiente orden_servicio
CREATE TABLE IF NOT EXISTS taller.orden_servicio(
    Id_orden_servicio INT UNIQUE NOT NULL PRIMARY KEY,
    fecha_ingreso DATE NOT NULL,
    fecha_entrega DATE,
    CONSTRAINT chk_fecha_entrega CHECK (fecha_entrega IS NULL OR fecha_entrega >= fecha_ingreso),
    tipo taller.tipo_servicio NOT NULL,
    horas_trabajo INT NOT NULL,
    CONSTRAINT chk_horas_trabajo CHECK (horas_trabajo BETWEEN 0 AND 200),
    estado_servicio taller.estado_servicio NOT NULL,
    Id_vehiculo INT NOT NULL,
    CONSTRAINT FK_vehiculo FOREIGN KEY (Id_vehiculo)
    REFERENCES taller.vehiculo(Id_vehiculo),
    Id_mecanico INT NOT NULL,
    CONSTRAINT FK_mecanico FOREIGN KEY (Id_mecanico)
    REFERENCES taller.mecanico(Id_mecanico)
);

-- creamos la tabla dependiente repuesto_usado
CREATE TABLE IF NOT EXISTS taller.repuesto_usado(
    Id_repuesto_usado INT UNIQUE NOT NULL PRIMARY KEY,
    descripcion VARCHAR(50) NOT NULL,
    cantidad INT NOT NULL,
    valor_unitario taller.dom_dinero NOT NULL,
	Id_orden_servicio INT NOT NULL,
	CONSTRAINT fk_orden_servicio FOREIGN KEY (Id_orden_servicio) REFERENCES taller.orden_servicio(Id_orden_servicio)
);

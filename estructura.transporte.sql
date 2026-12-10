-- Eliminamos el esquema base o por defecto
DROP SCHEMA public;

-- Creamos el esquema para nuestra base de datos
CREATE SCHEMA IF NOT EXISTS transporte;

-- creamos la tabla para la entidad independiente ruta
CREATE TABLE IF NOT EXISTS transporte.ruta(
    id_ruta INT UNIQUE NOT NULL PRIMARY KEY,
    origen VARCHAR(100) NOT NULL,
    CONSTRAINT chk_origen_destino CHECK (origen <> destino),
    destino VARCHAR(100) NOT NULL,
    distancia_km NUMERIC(8,2)NOT NULL,
    duracion_estimada TIME NOT NULL
);

-- agregamos los tipos de datos ENUM a bus
CREATE TYPE transporte.tipo_vehiculo AS ENUM ('bus', 'buseta', 'microbus', 'van');

-- agregamos el DOMAIN a bus
CREATE DOMAIN transporte.dom_placa_bus AS VARCHAR(6)
CHECK (VALUE ~ '^[A-Z]{3}[0-9]{3}$');

-- creamos la tabla para la entidad independiente bus
CREATE TABLE IF NOT EXISTS transporte.bus(
    id_bus INT UNIQUE NOT NULL PRIMARY KEY,
    placa transporte.dom_placa_bus NOT NULL,
    numero_interno INT NOT NULL,
    marca VARCHAR(30) NOT NULL,
    modelo_anio INT NOT NULL,
    CONSTRAINT chk_modelo_anio CHECK (modelo_anio >= 2010),
    capacidad INT NOT NULL,
    CONSTRAINT chk_capacidad CHECK (capacidad BETWEEN 8 AND 50),
    tipo_vehiculo transporte.tipo_vehiculo NOT NULL
);




-- Agregamos el ENUM a conductor
CREATE TYPE transporte.categoria_licencia AS ENUM ('B2', 'B3', 'C2', 'C3');

-- creamos nuestra tercer tabla para la entidad independiente conductor
CREATE TABLE IF NOT EXISTS transporte.conductor(
    id_conductor INT UNIQUE NOT NULL PRIMARY KEY,
    documento VARCHAR(10) NOT NULL,
    nombre VARCHAR(20) NOT NULL,
    apellido VARCHAR(20) NOT NULL,
    numero_licencia VARCHAR(20) NOT NULL,
    categoria_licencia transporte.categoria_licencia,
    vencimiento_licencia DATE NOT NULL
);

-- Agregamos el ENUM a viaje
CREATE TYPE transporte.estado_viaje AS ENUM ('programado', 'en_ruta', 'finalizado', 'cancelado');

-- creamos nuestra 1 tabla para la entidad dependiente viaje
CREATE TABLE IF NOT EXISTS transporte.viaje(
    id_viaje INT UNIQUE NOT NULL PRIMARY KEY,
    fecha_salida DATE NOT NULL,
    hora_salida TIME NOT NULL,
    estado transporte.estado_viaje NOT NULL,
    id_ruta INT NOT NULL,
    CONSTRAINT FK_Ruta FOREIGN KEY (id_ruta)
    REFERENCES transporte.ruta(id_ruta),
    id_bus INT NOT NULL,CONSTRAINT FK_bus FOREIGN KEY (id_bus)REFERENCES transporte.bus(id_bus),
    id_conductor INT NOT NULL,CONSTRAINT FK_conductor FOREIGN KEY (id_conductor) REFERENCES transporte.conductor(id_conductor)
);


-- Agregamos el DOMAIN a tiquete
CREATE DOMAIN transporte.dom_valor AS NUMERIC(10,2)
CHECK (VALUE > 0);

-- creamos nuestra segunda tabla para la entidad independiente tiquete
CREATE TABLE IF NOT EXISTS transporte.tiquete(
    id_tiquete INT UNIQUE NOT NULL PRIMARY KEY,
    documento_pasajero VARCHAR(30) NOT NULL,
    nombre_pasajero VARCHAR(20) NOT NULL,
    numero_silla INT NOT NULL,
    CONSTRAINT chk_numero_silla CHECK (numero_silla > 0),
    CONSTRAINT uq_silla_viaje UNIQUE (id_viaje, numero_silla),
    valor transporte.dom_valor NOT NULL,
    id_viaje INT NOT NULL,CONSTRAINT fk_viaje FOREIGN KEY (id_viaje) REFERENCES transporte.viaje(id_viaje)
);
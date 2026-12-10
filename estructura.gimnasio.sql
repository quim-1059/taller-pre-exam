-- Eliminamos el esquema base o por defecto
DROP SCHEMA public;

-- Creamos el esquema para nuestra base de datos
CREATE SCHEMA IF NOT EXISTS gimnasio;

-- Agregamos los ENUM a socio
CREATE TYPE gimnasio.estado_socio AS ENUM ('activo', 'inactivo', 'suspendido');

CREATE TYPE gimnasio.genero_socio AS ENUM ('femenino', 'masculino', 'otro');

-- Agregamos el DOMAIN
CREATE DOMAIN gimnasio.dom_documento AS VARCHAR(10)
CHECK (VALUE ~ '^[0-9]{10}$');

-- creamos la tabla para la entidad independiente socio
CREATE TABLE IF NOT EXISTS gimnasio.socio(
    id_socio INT UNIQUE NOT NULL PRIMARY KEY,
    documento gimnasio.dom_documento NOT NULL UNIQUE,
    nombre VARCHAR(20) NOT NULL,
    apellido VARCHAR(20) NOT NULL,
    fecha_nacimiento DATE NOT NULL,
    CONSTRAINT chk_edad_socio
    CHECK (fecha_nacimiento <= (CURRENT_DATE - INTERVAL '14 years')::DATE),
    genero gimnasio.genero_socio NOT NULL,
    telefono VARCHAR(10),
    estado gimnasio.estado_socio NOT NULL
);

-- Agregamos los ENUM a plan
CREATE TYPE gimnasio.tipo_plan AS ENUM ('mensual', 'trimestral', 'semestral', 'anual');

-- Agregamos el DOMAIN
CREATE DOMAIN gimnasio.dom_precio AS NUMERIC(10,2)
CHECK (VALUE > 0);

-- creamos la segunda tabla para la entidad independiente plan
CREATE TABLE IF NOT EXISTS gimnasio.plan(
    id_plan INT UNIQUE NOT NULL PRIMARY KEY,
    nombre VARCHAR(20) NOT NULL,
    duracion_dias INT NOT NULL,
    CONSTRAINT chk_duracion_dias CHECK (duracion_dias BETWEEN 30 AND 365),
    precio gimnasio.dom_precio NOT NULL,
    tipo_plan gimnasio.tipo_plan NOT NULL
);

-- Agregamos el ENUM
CREATE TYPE gimnasio.turno_entrenador AS ENUM ('mañana', 'tarde', 'noche');

-- creamos la tabla para la entidad independiente entrenador
CREATE TABLE IF NOT EXISTS gimnasio.entrenador(
    id_entrenador INT UNIQUE NOT NULL PRIMARY KEY,
    nombre VARCHAR(20) NOT NULL,
    apellido VARCHAR(20) NOT NULL,
    especialidad VARCHAR(20) NOT NULL,
    turno gimnasio.turno_entrenador NOT NULL
);

-- creamos la tabla para la entidad dependiente membresia
CREATE TABLE IF NOT EXISTS gimnasio.membresia(
    id_membresia INT UNIQUE NOT NULL PRIMARY KEY,
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE NOT NULL,
    CONSTRAINT chk_fecha_fin CHECK (fecha_fin > fecha_inicio),
    valor_pagado NUMERIC(10,2) NOT NULL,
    id_socio INT NOT NULL,
    CONSTRAINT fk_socio FOREIGN KEY (id_socio)
    REFERENCES gimnasio.socio(id_socio),
    id_plan INT NOT NULL,
    CONSTRAINT fk_plan FOREIGN KEY (id_plan)
    REFERENCES gimnasio.plan(id_plan)
);

-- creamos la tabla para la entidad dependiente asistencia 
CREATE TABLE IF NOT EXISTS gimnasio.Asistencia(
    id_Asistencia INT UNIQUE NOT NULL PRIMARY KEY,
    fecha DATE NOT NULL,
    hora_entrada TIME NOT NULL,
    hora_salida TIME NOT NULL,
    CONSTRAINT chk_hora_salida CHECK (hora_salida > hora_entrada),
    id_Socio INT NOT NULL,
    CONSTRAINT chk_socio FOREIGN KEY (id_socio)
    REFERENCES gimnasio.socio(id_socio),
    id_entrenador INT NOT NULL,
    CONSTRAINT chk_entrenador FOREIGN KEY (id_entrenador)
    REFERENCES gimnasio.entrenador(id_entrenador)
);

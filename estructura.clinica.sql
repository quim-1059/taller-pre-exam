--vamos a eliminar el esquema base o por defecto
DROP SCHEMA Public; 

--vamos a crear el esquema para nuestra base de datos
CREATE SCHEMA IF NOT EXISTS clinica;

--agregamos el DOMAIN a la tabla propietario
CREATE DOMAIN clinica.dom_telefono AS VARCHAR (10)
CHECK (VALUE ~'^[0-9]{9}$');

--vamos a crear nuestra primer tabla para la entidad independiente propietario
CREATE TABLE IF NOT EXISTS clinica.propietario(
Id_propietario INT UNIQUE NOT NULL Primary key,
documento VARCHAR(10) NOT NULL,
nombre VARCHAR(30) NOT NULL,
apellido VARCHAR (20) NOT NULL, 
telefono clinica.dom_telefono NOT NULL,
direccion VARCHAR (100) NOT NULL,
barrio VARCHAR (100) NOT NULL
);

--creamos la segunda tabla para la entidad independiente veterinario
CREATE TABLE IF NOT EXISTS clinica.veterinario(
Id_veterinario INT UNIQUE NOT NULL Primary key,
tarjeta_profesional VARCHAR (30) UNIQUE NOT NULL,
nombre VARCHAR (30) NOT NULL,
apellido VARCHAR (20) NOT NULL,
especialidad VARCHAR (30)
);

-- agregamos los ENUM a la tabla mascota 
CREATE TYPE clinica.especie_mascota AS ENUM ('perro', 'gato', 'ave', 'conejo', 'otro');
CREATE TYPE clinica.sexo_mascota AS ENUM ('macho', 'hembra');


--agreamos el  DOMAIN a la tabla mascota
CREATE DOMAIN clinica.dom_peso AS NUMERIC (5,2)
  CHECK (VALUE BETWEEN 0.1 AND 120);

--creamos la tabla para la entidad dependiente mascota 
CREATE TABLE IF NOT EXISTS clinica.mascota(
Id_mascota INT UNIQUE NOT NULL primary key,
nombre_mascota VARCHAR (20) NOT NULL,
especie clinica.especie_mascota NOT NULL,
raza VARCHAR (30) NOT NULL,
sexo clinica.sexo_mascota NOT NULL,
fecha_nacimiento DATE NOT NULL,
CONSTRAINT chk_fecha_nacimiento  CHECK (fecha_nacimiento <= '2026-09-12'),
Peso_kg clinica.dom_peso NOT NULL,
Id_propietario INT NOT NULL,
CONSTRAINT fk_propietario FOREIGN KEY (Id_propietario) REFERENCES clinica.propietario (Id_propietario)
);

-- agregamos el  ENUM
CREATE TYPE clinica.tipo_consulta AS ENUM ('general', 'urgencia', 'control','cirugia','vacunacion');
--agregamos el DOMAIN 
CREATE DOMAIN clinica.dom_valor AS NUMERIC (10,2)
  CHECK (VALUE >=0 );
  
-- creamos la tercera tabla dependiente 
CREATE TABLE IF NOT EXISTS clinica.consulta(
Id_consulta INT UNIQUE NOT NULL primary key,
fecha_hora 	DATE NOT NULL,
motivo VARCHAR (100) NOT NULL,
diagnostico VARCHAR (50) NOT NULL,
tipo_consulta clinica.tipo_consulta NOT NULL,
valor clinica.dom_valor NOT NULL,
Id_veterinario INT NOT NULL,
CONSTRAINT fk_veterinario FOREIGN KEY (Id_veterinario) REFERENCES clinica.veterinario (Id_veterinario),
Id_mascota INT NOT NULL,
CONSTRAINT fk_mascota FOREIGN KEY (Id_mascota) REFERENCES clinica.mascota (Id_mascota)
);

-- creamos la  tabla para la entidad dependiente vacuna_aplicada
CREATE TABLE IF NOT EXISTS clinica.vacuna_aplicada(
Id_vacuna_aplicada 	INT UNIQUE NOT NULL primary key,
nombre_vacuna VARCHAR (50) NOT NULL,
dosis VARCHAR (60) NOT NULL,
fecha_proxima DATE NOT NULL,
CONSTRAINT chk_fecha_proxima CHECK (fecha_proxima > '2026-08-30'),
Id_consulta INT NOT NULL,
CONSTRAINT fk_consulta FOREIGN KEY (Id_consulta) REFERENCES clinica.consulta (Id_consulta)
);


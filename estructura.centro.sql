-- Eliminamos el esquema base o por defecto
DROP SCHEMA public;

-- creamos el esquema para nuestra base de datos
CREATE SCHEMA IF NOT EXISTS centro;

-- creamos un ENUM
CREATE TYPE centro.nivel_formacion AS ENUM ('auxiliar', 'operario', 'tecnico', 'tecnologo');
-- creamos nuestra tabla para la entidad independiente programa
CREATE TABLE IF NOT EXISTS centro.programa(
    Id_programa INT UNIQUE NOT NULL PRIMARY KEY,
    codigo VARCHAR(20) NOT NULL,
    nombre VARCHAR(20) NOT NULL,
    nivel centro.nivel_formacion NOT NULL,
    duracion_meses INT NOT NULL,
    CONSTRAINT chk_duracion_meses CHECK (duracion_meses BETWEEN 3 AND 36)
);



-- creamos los DOMAIN
CREATE DOMAIN centro.dom_correo AS VARCHAR(120)
CHECK (VALUE ~* '^[^@]+@[^@]+\.[^@]+$');

CREATE DOMAIN centro.dom_documento AS VARCHAR(12)
CHECK (VALUE ~ '^[0-9]{10}$');

-- creamos nuestra tabla para la entidad dependiente instructor
CREATE TABLE IF NOT EXISTS centro.instructor(
    Id_instructor INT UNIQUE NOT NULL,
    documento centro.dom_documento NOT NULL,
    nombre VARCHAR(20) NOT NULL,
    apellido VARCHAR(20) NOT NULL,
    correo centro.dom_correo NOT NULL,
    area VARCHAR(30)
);

-- creamos un ENUM
CREATE TYPE centro.jornada_ficha AS ENUM ('diurna', 'nocturna', 'mixta', 'virtual');

-- creamos nuestra tabla dependiente ficha 
CREATE TABLE IF NOT EXISTS centro.ficha(
    Id_ficha INT UNIQUE NOT NULL PRIMARY KEY,
    numero_ficha INT NOT NULL,
    CONSTRAINT chk_numero_ficha CHECK (numero_ficha > 0),
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE NOT NULL,
    CONSTRAINT chk_fecha_fin CHECK (fecha_fin > fecha_inicio),
    estado VARCHAR(20) NOT NULL,
    Id_programa INT NOT NULL,
    CONSTRAINT FK_programa FOREIGN KEY (Id_programa) REFERENCES centro.programa(Id_programa)
);

-- creamos el ENUM
CREATE TYPE centro.estado_aprendiz AS ENUM ('en_formacion', 'condicionado', 'cancelado', 'certificado');

-- creamos nuestra tabla dependiente aprendiz
CREATE TABLE IF NOT EXISTS centro.aprendiz(
    Id_aprendiz INT UNIQUE NOT NULL PRIMARY KEY,
    documento centro.dom_documento NOT NULL,
    tipo_documento VARCHAR(20) NOT NULL,
    nombre VARCHAR(20) NOT NULL,
    apellido VARCHAR(20) NOT NULL,
    correo centro.dom_correo NOT NULL,
    estado centro.estado_aprendiz NOT NULL,
    Id_ficha INT NOT NULL,
    CONSTRAINT FK_ficha FOREIGN KEY (Id_ficha)
    REFERENCES centro.ficha(Id_ficha)
);

-- creamos los ENUM
CREATE TYPE centro.tipo_evidencia AS ENUM ('conocimiento', 'desempeño', 'producto');

CREATE TYPE centro.juicio_evidencia AS ENUM ('aprobado', 'no_aprobado', 'pendiente');

-- creamos la tabla dependiente evidencia 
CREATE TABLE IF NOT EXISTS centro.evidencia(
    Id_evidencia INT UNIQUE NOT NULL PRIMARY KEY,
    nombre VARCHAR(20) NOT NULL,
    tipo_evidencia centro.tipo_evidencia NOT NULL,
    fecha_entrega DATE NOT NULL,
    CONSTRAINT chk_fecha_entrega CHECK (fecha_entrega <= CURRENT_DATE),
    juicio centro.juicio_evidencia NOT NULL,
    Id_aprendiz INT NOT NULL,
    CONSTRAINT FK_aprendiz FOREIGN KEY (Id_aprendiz)
    REFERENCES centro.aprendiz(Id_aprendiz),
    Id_instructor INT NOT NULL,
    CONSTRAINT FK_instructor FOREIGN KEY (Id_instructor)
    REFERENCES centro.instructor(Id_instructor)
);
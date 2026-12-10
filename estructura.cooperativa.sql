--vamos a eliminar el esquema base o por defecto 
DROP SCHEMA Public;

--Vamos a crear el esquema para nuestra base de datos
CREATE SCHEMA IF NOT EXISTS cooperativa; 

--Vamos a agregar el DOMAIN  nuestra tabla productor 
CREATE DOMAIN cooperativa.dom_documento AS VARCHAR (12) 
CHECK (VALUE ~'^[0-9]{10}$' );

CREATE DOMAIN cooperativa.dom_correo AS VARCHAR (120)
CHECK (VALUE ~*'^[^@\s]+@[^@\s]+\.[^@\s`]+$');

--vamos a crear nuestra primer tabla para la entidad independiente productor
CREATE TABLE IF NOT EXISTS cooperativa.productor(
Id_productor INT UNIQUE NOT NULL Primary key,
Documento cooperativa.dom_documento NOT NULL, 
Apellido VARCHAR (20) NOT NULL,
Telefono VARCHAR (10) NOT NULL,
Correo cooperativa.dom_correo NOT NULL, 
Municipio VARCHAR(20) NOT NULL, 
Fecha_afiliacion DATE NOT NULL
);

--creamos nuestra primer tabla para la entidad dependiente finca
CREATE TABLE IF NOT EXISTS cooperativa.finca(
Id_finca INT UNIQUE NOT NULL Primary key,
Nombre_finca VARCHAR (50) NOT NULL,
Vereda_finca VARCHAR (50) NOT NULL,
Municipio_finca VARCHAR (50) NOT NULL, 
Altitud_msnm NUMERIC (10,2) NOT NULL, 
CONSTRAINT chk_Altitud_msnm CHECK (Altitud_msnm BETWEEN 800 AND 2500),
Hectareas NUMERIC (10,2) NOT NULL, 
CONSTRAINT chk_Hectareas CHECK (Hectareas >0),
Id_productor INT NOT NULL, 
CONSTRAINT fk_productor FOREIGN KEY (Id_productor) REFERENCES cooperativa.productor(Id_productor)
);

--vamos a agregar los ENUM a la tabla lote
CREATE TYPE cooperativa.variedad_cafe AS ENUM ('castillo','caturra','colombia','tabi','geisha');
CREATE TYPE cooperativa.proceso_cafe AS ENUM ('lavado','honey','natural');
CREATE TYPE cooperativa.estado_lote AS ENUM ('recibido','en_analisis','aprobado','rechazado');

--vamos a agregar el DOMAIN a nuestra tabla lote
CREATE DOMAIN cooperativa.dom_kilos_cafe AS NUMERIC (8,2) CHECK (VALUE >0);

--creamos nuestra segunda tabla para la entidad dependiente lote_cafe
CREATE TABLE IF NOT EXISTS cooperativa.lote_cafe(
Id_lote_cafe INT UNIQUE NOT NULL Primary key,
fecha_entrega DATE NOT NULL,
kilos cooperativa.dom_kilos_cafe NOT NULL, 
variedad cooperativa.variedad_cafe NOT NULL,
proceso cooperativa.proceso_cafe NOT NULL, 
factor_rendimiento NUMERIC (10,2) NOT NULL, 
CONSTRAINT chk_factor_rendimiento CHECK (factor_rendimiento BETWEEN 80 AND 100),
estado cooperativa.estado_lote NOT NULL, 
Id_finca INT NOT NULL,
CONSTRAINT fk_finca FOREIGN KEY (Id_finca) REFERENCES cooperativa.finca (Id_finca)
);

--agregamos los ENUM a la tabla pago
CREATE TYPE cooperativa.medio_pago AS ENUM ('efectivo','transferencia','cheque');

--creamos la tercera tabla para la entidad dependiente pago
CREATE TABLE IF NOT EXISTS cooperativa.pago(
Id_pago INT UNIQUE NOT NULL Primary key,
fecha_pago DATE NOT NULL,
valor_kilo NUMERIC (10,2) NOT NULL,
valor_total NUMERIC(10,2) NOT NULL,
CONSTRAINT chk_valor_total CHECK (valor_total >0),
medio_pago cooperativa.medio_pago NOT NULL,
Id_lote_cafe INT NOT NULL,
CONSTRAINT fk_lote_cafe FOREIGN KEY (Id_lote_cafe) REFERENCES cooperativa.lote_cafe(Id_lote_cafe)
);
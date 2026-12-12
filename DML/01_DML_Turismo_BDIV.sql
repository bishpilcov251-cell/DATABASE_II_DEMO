/*
	LENGUAJE DE MANIPULACION DE DATOS (DML)
*/
USE Turismo_BDIV;
GO
--INSERTAR DATOS MEDIANTE CONSULTA

--Insertar Datos Tabla BDIV.PAIS
Select * from bdiv.pais
select * from TURISMO_JLLB.JLLB.pais
INSERT INTO BDIV.PAIS 
Select
	nombrepais,
	codigoiso,
	GETDATE() as fecha_registro
from Turismo_JLLB.JLLB.pais
--FROM TURISMO_JLLB.JLLB.pais

-- Cargar Datos Tabla Nacionalidad
Select * from bdiv.Nacionalidad
select * from Turismo_JLLB.jllb.nacionalidad

INSERT INTO BDIV.Nacionalidad
select
	nomnacionalidad,
	idpais,
	GETDATE() AS Fecha_registro
from Turismo_JLLB.jllb.nacionalidad

-- Cargar Datos Tabla Region (Departamentos)
select * from bdiv.Region
Select * from Turismo_JLLB.jllb.region
INSERT INTO bdiv.Region
Select
	nomregion,
	codigoubigeo,
	idpais,
	GETDATE() as fecha_registro
from Turismo_JLLB.jllb.region

-- Cargar Datos Tabla Subregion (Provincias)
select * from bdiv.Subregion
Select * from Turismo_JLLB.jllb.subregion
INSERT INTO bdiv.subRegion
Select
	nomsubregion,
	codigo_ubigeo,
	idregion,
	GETDATE() as fecha_registro
from Turismo_JLLB.jllb.subregion

-- Cargar Datos Tabla Ciudad (distritos)
select * from bdiv.ciudad
Select * from Turismo_JLLB.jllb.ciudad
INSERT INTO bdiv.ciudad
Select
	nomciudad,
	codigo_ubigeo,
	idsubregion,
	GETDATE() as fecha_registro
from Turismo_JLLB.jllb.ciudad

-- Cargar Datos Tabla Direccion (distritos)
DELETE FROM bdiv.Direccion;
DBCC CHECKIDENT ('BDIV.Direccion', RESEED, 0);
SELECT * FROM BDIV.Direccion

ALTER TABLE bdiv.direccion
ALTER COLUMN altitud DECIMAL(10,2) NULL;

ALTER TABLE bdiv.direccion
ALTER COLUMN longitud DECIMAL(11,8) NULL;

INSERT INTO bdiv.direccion (
    idciudad,
    tipo_calle,
    calle,
    numero,
    referencia,
    codigo_postal,
    latitud,
    longitud,
    altitud,
    fecha_registro
)
SELECT
    idciudad,
    CASE
        WHEN CHARINDEX(' ', LTRIM(RTRIM(ISNULL(calle, '')))) > 1
            THEN LEFT(LTRIM(RTRIM(calle)), CHARINDEX(' ', LTRIM(RTRIM(calle))) - 1)
        ELSE 'Calle'
    END AS tipo_calle,
    CASE
        WHEN CHARINDEX(' ', LTRIM(RTRIM(ISNULL(calle, '')))) > 1
            THEN LTRIM(SUBSTRING(
                LTRIM(RTRIM(calle)),
                CHARINDEX(' ', LTRIM(RTRIM(calle))) + 1,
                LEN(LTRIM(RTRIM(calle)))
            ))
        ELSE ISNULL(NULLIF(LTRIM(RTRIM(calle)), ''), 'Sin nombre')
    END AS calle,
    numero,
    referencia,
    codigo_postal,
    latitud,
    longitud,
    altitud,
    GETDATE() AS fecha_registro
FROM Turismo_JLLB.jllb.DIRECCION
WHERE iddireccion != 66;
GO

--Tabla Cargo RRHH
Select * from RRHH.Cargo
Select * from Turismo_JLLB.RRHH.cargo

INSERT INTO RRHH.Cargo
Select
	nomcargo,
	descripcion,
	salario_base,
	GETDATE() as fecha_registro
from Turismo_JLLB.RRHH.cargo


--Tabla Tipo Documento
Select * from RRHH.TipoDocumento
Select * from Turismo_JLLB.RRHH.TipoDocumento

INSERT INTO RRHH.TipoDocumento
Select
	nombredoc,
	abreviatura,
	GETDATE() as fecha_registro
from Turismo_JLLB.RRHH.TipoDocumento


--Tabla Tipo Transporte
Select * from Transporte.Tipo_Transporte
Select * from Turismo_JLLB.Transporte.Tipo_Transporte

INSERT INTO Transporte.Tipo_Transporte
Select
	nombre,
	descripcion,
	GETDATE() as fecha_registro
from Turismo_JLLB.Transporte.Tipo_Transporte

--Tabla Medio_Pago
Select * from Ventas.Medio_Pago
Select * from Turismo_JLLB.Ventas.Medio_Pago

delete Ventas.Medio_Pago
dbcc checkident("Ventas.Medio_Pago", reseed, 0)

INSERT INTO Ventas.Medio_Pago Values
('Efectivo Soles','Efectivo',0.00,'Activo','2026-12-07 19:28:19.470'),
('Efectivo Dólares','Efectivo',0.00,'Activo','2026-12-07 19:28:19.470'),
('Visa','Tarjeta',3.50,'Activo','2026-12-07 19:28:19.470'),
('Mastercard','Tarjeta',3.50,'Activo','2026-12-07 19:28:19.470'),
('American Express','Tarjeta',4.00,'Activo','2026-12-07 19:28:19.470'),
('Transferencia Bancaria','Transferencia',1.50,'Activo','2026-12-07 19:28:19.470'),
('Yape','Billetera Digital',1.00,'Activo','2026-12-07 19:28:19.470'),
('Plin','Billetera Digital',1.00,'Activo','2026-12-07 19:28:19.470'),
('PayPal','Billetera Digital',4.50,'Activo','2026-12-07 19:28:19.470'),
('Western Union','Transferencia',5.00,'Activo','2026-12-07 19:28:19.470'),
('MoneyGram','Transferencia',5.50,'Activo','2026-12-07 19:28:19.470'),
('Bitcoin','Billetera Digital',2.00,'Activo','2026-12-07 19:28:19.470'),
('Tarjeta de Débito','Tarjeta',2.50,'Activo','2026-12-07 19:28:19.470'),
('Cheque','Transferencia',2.00,'Activo','2026-12-07 19:28:19.470'),
('Depósito Bancario','Transferencia',1.00,'Activo','2026-12-07 19:28:19.470');


--Tabla Tipo Paquete
Select * from Lugar.Tipo_Paquete
Select * from Turismo_JLLB.Lugar.Tipo_Paquete

INSERT INTO lugar.Tipo_Paquete
Select
	nombre,
	descripcion,
	GETDATE() as fecha_registro
from Turismo_JLLB.Lugar.Tipo_Paquete

--Tabla Tipo Habitacion
Select * from Hospedaje.Tipo_Habitacion
Select * from Turismo_JLLB.Hospedaje.Tipo_Habitacion

INSERT INTO Hospedaje.Tipo_Habitacion
Select
	nombrehabitacion,
	capacidad_persona,
	descripcion,
	GETDATE() as fecha_registro
from Turismo_JLLB.Hospedaje.Tipo_Habitacion

--Tabla Tipo Alojamiento
Select * from Hospedaje.Tipo_Alojamiento
Select * from Turismo_JLLB.Hospedaje.Tipo_Alojamiento

INSERT INTO Hospedaje.Tipo_Alojamiento
Select
	Nombre_Tipo,
	descripcion,
	icono_url,
	GETDATE() as fecha_registro
from Turismo_JLLB.Hospedaje.Tipo_Alojamiento

--Tabla Categoria Proveedor
Select * from Compras.Categoria_Proveedor
Select * from Turismo_JLLB.Compras.Categoria_Proveedor

INSERT INTO Compras.Categoria_Proveedor
Select
	nomcat_proveedor,
	descripcion,
	GETDATE() as fecha_registro
from Turismo_JLLB.Compras.Categoria_Proveedor

--Tabla Estado Reserva
Select * from Ventas.Estado_Reserva
Select * from Turismo_JLLB.Ventas.Estado_Reserva

INSERT INTO Ventas.Estado_Reserva
Select
	nombre,
	descripcion,
	GETDATE() as fecha_registro
from Turismo_JLLB.Ventas.Estado_Reserva

--Tabla Lugar Turistico
Select * from lugar.Lugar_turistico
Select * from Turismo_JLLB.lugar.Lugar_turistico

delete lugar.Lugar_turistico
dbcc checkident ("lugar.Lugar_turistico", reseed, 0)

INSERT INTO lugar.Lugar_turistico
Select
	nombre,
	descripcion,
	precio_entrada,
	horario_apertura,
	horario_cierre,
	califacion,
	estado,
	GETDATE() as fecha_registro
from Turismo_JLLB.lugar.Lugar_turistico

ALTER TABLE LUGAR.PAQUETE
ADD descripcion varchar(MAX) null

--Tabla Paquete 
Select * from lugar.Paquete
Select * from Turismo_JLLB.lugar.Paquete
delete lugar.paquete
dbcc checkident ("lugar.paquete", reseed, 0)

INSERT INTO lugar.Paquete
Select
	nombre_paquete,
	idtipopaquete,
	duracion_dias,
	duracion_noches,
	precio_base,
	precio_persona_adicional,
	capacidad_min,
	capacidad_max,
	inc_hospedaje,
	inc_transporte,
	inc_alimentacion,
	inc_alimentacion,
	estado_paquete,
	GETDATE() as fecha_registro,
	descripcion
from Turismo_JLLB.lugar.Paquete

--Tabla Paquete Lugar
Select * from lugar.Paquete_Lugar
Select * from Turismo_JLLB.lugar.Paquete_Lugar

INSERT INTO lugar.Paquete_Lugar
Select
	idpaquete,
	idlugarturistico,
	orden_visita,
	tiempo_visita_horas,
	getdate() as fecha_registro
from Turismo_JLLB.lugar.Paquete_Lugar

--Tabla Direccion Lugar
Select * from lugar.Direccion_LugarTuristico
Select * from Turismo_JLLB.lugar.Direccion_LugarTuristico

INSERT INTO lugar.Direccion_LugarTuristico
Select
	idlugarturistico,
	iddireccion,
	tipo_direccion,
	referencia,
	es_principal,
	GETDATE () as fecha_registro
from Turismo_JLLB.lugar.Direccion_LugarTuristico


--Tabla RRHH Persona
Select * from rrhh.Persona
Select * from Turismo_JLLB.rrhh.Persona

delete rrhh.Persona
dbcc checkident ("rrhh.Persona", reseed, 0)

INSERT INTO rrhh.Persona
SELECT
    tipo_persona,
    nombres,
    apaterno,
    amaterno,
    razon_social,
    nombre_comercial,
    idtipodocumento,
    numero_documento,
    CASE 
        WHEN telefono IS NOT NULL 
             AND LEN(LTRIM(RTRIM(telefono))) >= 9 
             AND telefono NOT LIKE '%[^0-9]%'
        THEN '(+51)' + LTRIM(RTRIM(telefono))
        ELSE NULL  -- O un valor por defecto válido
    END AS telefono,
    email,
    idnacionalidad,
    estado,
    GETDATE() AS fecha_registro
FROM Turismo_JLLB.rrhh.Persona
where idpersona < 104;

INSERT INTO compras.proveedor (
    idpersona,
    cod_proveedor,
    fecha_inicio_relacion,
    fecha_fin_relacion,
    sitio_web,
    requiere_contrato,
    estado_proveedor,
    observaciones,
    idcat_proveedor,
    fecha_registro
) VALUES
(36,  'PROV-00036', '2026-06-19', NULL, NULL, 0, 'Activo', NULL, 1, GETDATE()),
(37,  'PROV-00037', '2026-06-19', NULL, NULL, 0, 'Activo', NULL, 1, GETDATE()),
(38,  'PROV-00038', '2026-06-19', NULL, NULL, 0, 'Activo', NULL, 1, GETDATE()),
(39,  'PROV-00039', '2026-06-19', NULL, NULL, 0, 'Activo', NULL, 2, GETDATE()),
(40,  'PROV-00040', '2026-06-19', NULL, NULL, 0, 'Activo', NULL, 2, GETDATE()),
(41,  'PROV-00041', '2026-06-19', NULL, NULL, 0, 'Activo', NULL, 2, GETDATE()),
(42,  'PROV-00042', '2026-06-19', NULL, NULL, 0, 'Activo', NULL, 3, GETDATE()),
(43,  'PROV-00043', '2026-06-19', NULL, NULL, 0, 'Activo', NULL, 3, GETDATE()),
(44,  'PROV-00044', '2026-06-19', NULL, NULL, 0, 'Activo', NULL, 4, GETDATE()),
(45,  'PROV-00045', '2026-06-19', NULL, NULL, 0, 'Activo', NULL, 5, GETDATE()),
(46,  'PROV-00046', '2026-06-19', NULL, NULL, 0, 'Activo', NULL, 5, GETDATE()),
(47,  'PROV-00047', '2026-06-19', NULL, NULL, 0, 'Activo', NULL, 6, GETDATE()),
(48,  'PROV-00048', '2026-06-19', NULL, NULL, 0, 'Activo', NULL, 7, GETDATE()),
(49,  'PROV-00049', '2026-06-19', NULL, NULL, 0, 'Activo', NULL, 7, GETDATE()),
(50,  'PROV-00050', '2026-06-19', NULL, NULL, 0, 'Activo', NULL, 8, GETDATE()),
(81,  'PROV-00081', '2026-06-19', NULL, NULL, 0, 'Activo', NULL, 9, GETDATE()),
(82,  'PROV-00082', '2026-06-19', NULL, NULL, 0, 'Activo', NULL, 10, GETDATE()),
(83,  'PROV-00083', '2026-06-19', NULL, NULL, 0, 'Activo', NULL, 11, GETDATE()),
(84,  'PROV-00084', '2026-06-19', NULL, NULL, 0, 'Activo', NULL, 12, GETDATE()),
(85,  'PROV-00085', '2026-06-19', NULL, NULL, 0, 'Activo', NULL, 13, GETDATE()),
(86,  'PROV-00086', '2026-06-19', NULL, NULL, 0, 'Activo', NULL, 14, GETDATE()),
(87,  'PROV-00087', '2026-06-19', NULL, NULL, 0, 'Activo', NULL, 15, GETDATE());

--Tabla Persona
SELECT * FROM RRHH.Persona
SELECT * FROM Turismo_JLLB.RRHH.Persona

INSERT INTO rrhh.Persona
SELECT
    tipo_persona,
    nombres,
    apaterno,
    amaterno,
    razon_social,
    nombre_comercial,
    idtipodocumento,
    numero_documento,
	telefono,
    email,
    idnacionalidad,
    estado,
    GETDATE() AS fecha_registro
FROM turismo_jllb.rrhh.persona

--Tabla Proveedor
DELETE FROM Compras.Proveedor;
SELECT * FROM Compras.Proveedor

INSERT INTO Compras.Proveedor (
    idpersona,
    cod_proveedor,
    fecha_inicio_relacion,
    fecha_fin_relacion,
    sitio_web,
    requiere_contrato,
    estado_proveedor,
    observaciones,
    idcat_proveedor,
    fecha_registro
)
SELECT
    idpersona,
    cod_proveedor,
    fecha_inicio_relacion,
    fecha_fin_relacion,
    sitio_web,
    requiere_contrato,
    estado_proveedor,
    observaciones,
    idcat_proveedor,
    GETDATE() AS fecha_registro
FROM turismo_jllb.Compras.Proveedor;
GO

--Tabla Direccion_Proveedor
INSERT INTO TURISMO_BDIV.COMPRAS.Direccion_Proveedor
values (87,64, 'Fiscal',0,'Activo',getdate())

--> 'Fiscal', 'Envio', 'Fisica', 'Atencion', 'Pago',
-->'Sucursal', 'Almacen', 'Operativa'


SELECT * FROM Compras.Direccion_Proveedor
insert into compras.Direccion_Proveedor
select *
from turismo_jllb.Compras.Direccion_Proveedor

-- Tabla Hospedaje Alojamiento
SELECT * from Hospedaje.Alojamiento
insert into Hospedaje.Alojamiento
select
	idtipoalojamiento,
	nombre,
	Telefono,
	correo,
	Categoria_Estrellas,
	GETDATE() as fecha_registro
from Turismo_JLLB.Hospedaje.Alojamiento

--Tabla Direccion_Alojamiento
SELECT * from Hospedaje.Direccion_Alojamiento
INSERT INTO Hospedaje.Direccion_Alojamiento
select
	idalojamiento,
	iddireccion,
	tipo_direccion,
	referencia,
	es_principal,
	GETDATE() as fecha_registro
from Turismo_JLLB.Hospedaje.Direccion_Alojamiento

/*
insert into compras.direccion_alojamiento
select *
from turismo_jllb.direccion_alojamiento
*/

--Tabla Hospedaje Habitacion
delete hospedaje.habitacion
dbcc checkident ("hospedaje.habitacion",reseed, 0)
SELECT * from Hospedaje.Habitacion
INSERT INTO Hospedaje.Habitacion
select
	idpersona,
	idalojamiento,
	numero_habitacion,
	idtipohabitacion,
	precio_noche,
	estado,
	descripcion,
	getdate() as fecha_Registro
from Turismo_JLLB.Hospedaje.Habitacion
where estado <> 'Fuera_Servicio'

--Tabla Proveedor Alojamiento
SELECT * from Hospedaje.Proveedor_Alojamiento
INSERT INTO Hospedaje.Proveedor_Alojamiento
select
	idpersona,
	idalojamiento,
	GETDATE() as fecha_registro
from Turismo_JLLB.Hospedaje.Proveedor_Alojamiento

--Tabla vehiculo
SELECT * from Transporte.Vehiculo
INSERT INTO Transporte.Vehiculo
select
	idproveedor,
	idtipotransporte,
	placa,
	marca,
	modelo,
	capacidad_pasajeros,
	anio_fabricacion,
	precio_km,
	precio_hora,
	null as precio_dia,
	CASE
        WHEN estado_vehiculo = 'En_servicio' THEN 'En Servicio'
        WHEN estado_vehiculo = 'En_mantenimiento' THEN 'En Mantenimiento'
        WHEN estado_vehiculo = 'Fuera_servicio' THEN 'Fuera Servicio'
        ELSE estado_vehiculo
    END AS estado_vehiculo,
	GETDATE() as fecha_registro
from Turismo_JLLB.Transporte.Vehiculo

--Tabla Paquete_Hospedaje
SELECT * from Lugar.Paquete_Hospedaje
INSERT INTO Lugar.Paquete_Hospedaje
select
	idproveedor, 
	noches, 
	precio_noche, 
	GETDATE() as fecha_registro
from Turismo_JLLB.Lugar.Paquete_Hospedaje

--Tabla EMPLEADO
SELECT * from rrhh.Empleado

select
	*
from Turismo_JLLB.RRHH.Empleado

INSERT INTO rrhh.Empleado
VALUES
(1, 1, 'EMP-001', '2018-03-15', NULL, 'Indeterminado', 'Activo', 'Completa', 'General', NULL, NULL, NULL, NULL, GETDATE()),
(2, 2, 'EMP-002', '2019-06-01', NULL, 'Indeterminado', 'Activo', 'Completa', 'General', NULL, NULL, NULL, NULL, GETDATE()),
(3, 12, 'EMP-003', '2019-08-20', NULL, 'Indeterminado', 'Activo', 'Completa', 'General', NULL, NULL, NULL, NULL, GETDATE()),
(4, 6, 'EMP-004', '2020-01-10', NULL, 'Indeterminado', 'Activo', 'Completa', 'General', NULL, NULL, NULL, NULL, GETDATE()),
(5, 14, 'EMP-005', '2020-04-15', NULL, 'Indeterminado', 'Activo', 'Completa', 'General', NULL, NULL, NULL, NULL, GETDATE()),
(6, 3, 'EMP-006', '2021-02-01', NULL, 'Indeterminado', 'Activo', 'Completa', 'General', NULL, NULL, NULL, NULL, GETDATE()),
(7, 3, 'EMP-007', '2021-05-10', NULL, 'Indeterminado', 'Activo', 'Completa', 'General', NULL, NULL, NULL, NULL, GETDATE()),
(8, 3, 'EMP-008', '2022-01-15', NULL, 'Indeterminado', 'Activo', 'Completa', 'General', NULL, NULL, NULL, NULL, GETDATE()),
(9, 11, 'EMP-009', '2021-08-20', NULL, 'Indeterminado', 'Activo', 'Completa', 'General', NULL, NULL, NULL, NULL, GETDATE()),
(10, 4, 'EMP-010', '2019-11-05', NULL, 'Indeterminado', 'Activo', 'Completa', 'General', NULL, NULL, NULL, NULL, GETDATE()),
(11, 4, 'EMP-011', '2020-03-12', NULL, 'Indeterminado', 'Activo', 'Completa', 'General', NULL, NULL, NULL, NULL, GETDATE()),
(12, 5, 'EMP-012', '2022-06-01', NULL, 'Indeterminado', 'Activo', 'Completa', 'General', NULL, NULL, NULL, NULL, GETDATE()),
(13, 5, 'EMP-013', '2023-01-15', NULL, 'Indeterminado', 'Activo', 'Completa', 'General', NULL, NULL, NULL, NULL, GETDATE()),
(14, 9, 'EMP-014', '2020-07-20', NULL, 'Indeterminado', 'Activo', 'Completa', 'General', NULL, NULL, NULL, NULL, GETDATE()),
(15, 9, 'EMP-015', '2021-09-01', NULL, 'Indeterminado', 'Activo', 'Completa', 'General', NULL, NULL, NULL, NULL, GETDATE()),
(16, 9, 'EMP-016', '2022-11-10', NULL, 'Indeterminado', 'Activo', 'Completa', 'General', NULL, NULL, NULL, NULL, GETDATE()),
(17, 7, 'EMP-017', '2021-04-15', NULL, 'Indeterminado', 'Activo', 'Completa', 'General', NULL, NULL, NULL, NULL, GETDATE()),
(18, 7, 'EMP-018', '2022-08-20', NULL, 'Indeterminado', 'Activo', 'Completa', 'General', NULL, NULL, NULL, NULL, GETDATE()),
(19, 10, 'EMP-019', '2023-03-01', NULL, 'Indeterminado', 'Activo', 'Completa', 'General', NULL, NULL, NULL, NULL, GETDATE()),
(20, 13, 'EMP-020', '2022-05-10', NULL, 'Indeterminado', 'Activo', 'Completa', 'General', NULL, NULL, NULL, NULL, GETDATE()),
(21, 8, 'EMP-021', '2019-09-15', NULL, 'Indeterminado', 'Activo', 'Completa', 'General', NULL, NULL, NULL, NULL, GETDATE()),
(22, 15, 'EMP-022', '2021-11-20', NULL, 'Indeterminado', 'Activo', 'Completa', 'General', NULL, NULL, NULL, NULL, GETDATE());


INSERT INTO RRHH.empleado
select
	*
from TURISMO_JLLB.RRHH.empleado

--Tabla Direccion_Empleado
SELECT * from rrhh.Direccion_Empleado
INSERT INTO rrhh.Direccion_Empleado
select
	idpersona,
	iddireccion,
	CASE
        WHEN tipo_direccion = 'Entrega' THEN 'Casa'
        WHEN tipo_direccion = 'Facturacion' THEN 'Trabajo'
        ELSE tipo_direccion
    END AS tipo_direccion,
	es_principal,
	'Activo' as estado_direccion,
	GETDATE() as fecha_registro
from Turismo_JLLB.rrhh.Direccion_Empleado

/*
INSERT INTO RRHH.Direccion_Empleado
select
	*
from TURISMO_JLLB.RRHH.Direccion_Empleado
*/

--Tabla cliente
SELECT * from ventas.Cliente
--INSERT INTO ventas.Cliente
select
*
from Turismo_JLLB.ventas.Cliente

INSERT INTO ventas.cliente
VALUES
(1, '1985-03-15', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(2, '1990-07-22', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(3, '1978-11-08', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(4, '1995-02-14', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(5, '1982-09-30', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(6, '1988-05-19', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(7, '1975-12-25', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(8, '1993-04-07', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(9, '1980-08-11', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(10, '1998-01-28', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(11, '1992-06-17', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(12, '1987-10-03', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(13, '1994-03-21', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(14, '1983-07-14', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(15, '1991-11-29', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(16, '1986-02-08', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(17, '1979-09-16', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(18, '1996-05-25', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(19, '1984-12-12', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(20, '1990-04-03', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(21, '1988-08-27', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(22, '1976-01-19', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(23, '1993-06-09', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(24, '1981-10-22', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(25, '1997-03-11', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(26, '1985-07-04', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(27, '1992-11-18', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(28, '1977-02-28', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(29, '1994-09-07', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(30, '1989-05-15', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(31, '1982-12-03', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(32, '1995-08-20', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(33, '1986-04-14', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(34, '1991-10-09', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(35, '1980-06-26', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(64, '1987-03-18', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(65, '1993-09-25', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(66, '1979-01-12', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(67, '1996-07-08', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(68, '1984-11-30', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(69, '1990-05-22', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(70, '1976-08-14', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(71, '1994-02-06', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(72, '1988-12-19', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(73, '1981-04-27', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(74, '1995-10-11', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(75, '1983-06-03', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(76, '1992-09-15', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(77, '1978-01-28', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(78, '1997-05-20', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE());

/*
INSERT INTO Ventas.Cliente
select
	*
from TURISMO_JLLB.Ventas.Cliente
*/

--Tabla direccion cliente
DELETE FROM ventas.Direccion_Cliente;
select * from Ventas.Direccion_Cliente

INSERT INTO ventas.Direccion_Cliente (
    idpersona,
    iddireccion,
    tipo_direccion,
    es_principal,
    estado_direccion,
    fecha_registro
)
SELECT
    dc.idpersona,
    dc.iddireccion,
    dc.tipo_direccion,
    ISNULL(dc.es_principal, 0),
    CASE
        WHEN dc.estado_direccion IN ('Activo', 'Inactivo', 'Suspendido') THEN dc.estado_direccion
        ELSE 'Activo'
    END,
    GETDATE() AS fecha_registro
FROM Turismo_JLLB.ventas.Direccion_Cliente AS dc
WHERE dc.idpersona <> 104;
GO
--Tabla reserva
delete ventas.Reserva
dbcc checkident ("ventas.Reserva",reseed, 0)

SELECT * from ventas.Reserva
INSERT INTO ventas.Reserva
select
	codigo_reserva,
	idcliente,
	idpaquete,
	idempleado,
	idalojamiento,
	idhabitacion,
	fecha_reserva,
	fecha_inicio,
	fecha_termini,
	numero_persona,
	precio_total,
	idestadoreserva,
	observaciones,
	GETDATE() as fecha_registro
from Turismo_JLLB.ventas.Reserva
where idhabitacion<40

--Tabla Pago
delete ventas.pago
dbcc checkident ("ventas.pago",reseed, 0)
SELECT * from ventas.Pago
INSERT INTO ventas.Pago
select
	idreserva,
	idmediopago,
	monto,
	fecha_pago,
	num_operacion,
	comprobante,
	estado_pago,
	GETDATE() as fecha_registro
from Turismo_JLLB.ventas.Pago
where idreserva <99
order by fecha_pago asc


--Tabla Reserva_Transporte
SELECT * from Transporte.Reserva_Transporte
INSERT INTO Transporte.Reserva_Transporte
select
*
from Turismo_JLLB.Transporte.Reserva_Transporte
where idvehiculo not in (2,3)

--Tabla Reserva Habitacion
SELECT * from Hospedaje.Reserva_Habitacion
INSERT INTO Hospedaje.Reserva_Habitacion
select
	idreserva,
	idhabitacion,
	fecha_checkin,
	fecha_checkout,
	precio_noche,
	getdate() as fecha_registro
from Turismo_JLLB.Hospedaje.Reserva_Habitacion
where idhabitacion <40 and idreserva <99

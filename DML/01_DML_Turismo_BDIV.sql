use Turismo_BDIV
go


--Insertar Datos a la tabla BDIV.Pais 
SELECT * FROM bdiv.pais
INSERT INTO BDIV.PAIS
select 
nombrepais, 
codigo_iso as codigoiso, 
GETDATE () as fecha_registro 
from TURISMOPERU_JLLB.JLLB.pais
--FROM TURISMO_JLLB.JLLB.pais
-- Cargar Datos Tabla Nacionalidad 
 Select * From BDIV.Nacionalidad 
 Select * from Turismo_JLLB.jllb.Nacionalidad 


  INSERT INTO BDIV.Nacionalidad
  select 
  nomnacionalidad, 
 idpais, 
 Fecha_Registro
  FROM TURISMO_JLLB.jllb.Nacionalidad


--Cargar Datos Tabla Region (Departamentos) 
DELETE BDIV.Region
 dbcc checkident ('BDIV.Region', reseed, 0)
 SELECT * FROM BDIV.Region
 SELECT * FROM Turismo_JLLB.JLLB.Region

 INSERT INTO BDIV.Region
 SELECT 
 nomregion, 
 codigoubigeo, 
 idpais, 
 fecha_registro
 from Turismo_JLLB.jllb.Region

 --Cargar Datos Tabla SubRegion (Provincias) 
 DELETE BDIV.Subregion
  dbcc checkident ('BDIV.SubRegion', reseed, 0)
 SELECT * FROM BDIV.Subregion
 SELECT * FROM Turismo_JLLB.JLLB.subRegion

 INSERT INTO BDIV.Subregion
 SELECT 
 nomsubregion, 
 codigo_ubigeo, 
 idregion, 
 fecha_registro
 from Turismo_JLLB.jllb.subRegion 

 --Cargar Datos Tabla Ciudad (Distritos) 
 DELETE BDIV.Ciudad
 dbcc checkident ('BDIV.Ciudad', reseed, 0)

 SELECT * FROM BDIV.Ciudad
 SELECT * FROM Turismo_JLLB.JLLB.Ciudad

 INSERT INTO BDIV.Ciudad
 SELECT 
 nomciudad, 
 codigo_ubigeo, 
 idsubregion, 
 fecha_registro
 from Turismo_JLLB.jllb.Ciudad
 
 --Cargar Datos Tabla BDIV.Direccion (Distritos) 
DELETE FROM BDIV.Direccion;
DBCC CHECKIDENT ('BDIV.Direccion', RESEED, 0);

-- 2. Asegurar rangos numéricos sin desbordes
ALTER TABLE BDIV.Direccion ALTER COLUMN latitud DECIMAL(12,8) NULL;
ALTER TABLE BDIV.Direccion ALTER COLUMN longitud DECIMAL(11,8) NULL;
ALTER TABLE BDIV.Direccion ALTER COLUMN altitud DECIMAL(10,2) NULL;
GO

-- 3. Insertar solo las filas de Turismo_JLLB.JLLB.Direccion (sin duplicar ni fallar en CHARINDEX/CAST)
INSERT INTO BDIV.Direccion (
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
    ISNULL(c_dest.idciudad, d.idciudad) AS idciudad,
    CASE
        WHEN CHARINDEX(' ', LTRIM(RTRIM(ISNULL(d.calle, '')))) > 1
            THEN LEFT(LTRIM(RTRIM(d.calle)), CHARINDEX(' ', LTRIM(RTRIM(d.calle))) - 1)
        ELSE 'Calle'
    END AS tipo_calle,
    CASE
        WHEN CHARINDEX(' ', LTRIM(RTRIM(ISNULL(d.calle, '')))) > 1
            THEN LTRIM(SUBSTRING(
                LTRIM(RTRIM(d.calle)),
                CHARINDEX(' ', LTRIM(RTRIM(d.calle))) + 1,
                LEN(LTRIM(RTRIM(d.calle)))
            ))
        ELSE ISNULL(NULLIF(LTRIM(RTRIM(d.calle)), ''), 'Sin nombre')
    END AS calle,
    d.numero,
    d.referencia,
    d.codigo_postal,
    TRY_CAST(d.latitud AS DECIMAL(12,8)) AS latitud,
    TRY_CAST(d.longitud AS DECIMAL(11,8)) AS longitud,
    TRY_CAST(d.altitud AS DECIMAL(10,2)) AS altitud,
    GETDATE() AS fecha_registro
FROM Turismo_JLLB.JLLB.Direccion AS d
LEFT JOIN Turismo_JLLB.JLLB.Ciudad AS c_orig
    ON c_orig.idciudad = d.idciudad
LEFT JOIN (
    SELECT nomciudad, MIN(idciudad) AS idciudad
    FROM BDIV.Ciudad
    GROUP BY nomciudad
) AS c_dest
    ON c_dest.nomciudad = c_orig.nomciudad;
GO

-- 4. Verificar conteo final
SELECT COUNT(*) AS total_bdiv_direccion FROM BDIV.Direccion;
SELECT * FROM BDIV.Direccion;
GO

-- 3. Comprobación
SELECT * FROM BDIV.Direccion;
GO
SELECT * FROM TURISMOPERU_JLLB.JLLB.direccion



SELECT
    s.name AS Esquema,
    t.name AS Tabla,
    USER_NAME(t.principal_id) AS Usuario,
    SUM(p.rows) AS TotalRegistros
FROM sys.tables AS t
INNER JOIN sys.schemas AS s
    ON t.schema_id = s.schema_id
INNER JOIN sys.partitions AS p
    ON t.object_id = p.object_id
WHERE p.index_id IN (0, 1)
GROUP BY
    s.name,
    t.name,
    t.principal_id
ORDER BY
    s.name,
    t.name;
GO

--Tabla Cargo RRHH 
DELETE FROM RRHH.Cargo;
DBCC CHECKIDENT (N'RRHH.Cargo', RESEED, 0);

SELECT * FROM RRHH.Cargo
SELECT * FROM Turismo_JLLB.RRHH.Cargo


INSERT INTO RRHH.Cargo
SELECT  
nomcargo, 
descripcion ,
salario_base ,
GETDATE() as fecha_registro
from Turismo_JLLB.RRHH.Cargo

--Tabla Tipo Documento 
DELETE FROM RRHH.TipoDocumento;
DBCC CHECKIDENT (N'RRHH.TipoDocumento', RESEED, 0);

 SELECT * FROM RRHH.TipoDocumento
 SELECT * FROM Turismo_JLLB.RRHH.TipoDocumento

 INSERT INTO RRHH.TipoDocumento
 SELECT 
 
 nombredoc , 
 abreviatura ,
 GETDATE() AS fecha_registro
 From Turismo_JLLB.RRHH.TipoDocumento


 -- Tabla Medio Pago 
 DELETE FROM Ventas.Medio_Pago;
DBCC CHECKIDENT (N'Ventas.Medio_Pago', RESEED, 0);

SELECT * FROM Ventas.Medio_Pago;
SELECT * FROM Turismo_JLLB.Ventas.Medio_Pago;

INSERT INTO Ventas.Medio_Pago (
    nombre_medio,
    tipo,
    comision_porcentaje,
    fecha_registro
)
SELECT
    mp.nombre_medio,
    mp.tipo,
    ISNULL(mp.comision_porcentaje, 0.00),
    'Activo', -- o mp.estado_medio si existe en Turismo_JLLB.Ventas.Medio_Pago
    GETDATE()
FROM Turismo_JLLB.Ventas.Medio_Pago AS mp;
GO

SELECT * FROM Ventas.Medio_Pago;
GO

 --Tabla Tipo Habitacion 
  DELETE FROM Hospedaje.Tipo_habitacion;
DBCC CHECKIDENT (N'Hospedaje.Tipo_habitacion', RESEED, 0);

 SELECT * FROM Hospedaje.Tipo_habitacion
 SELECT * FROM Turismo_JLLB.Hospedaje.Tipo_Habitacion

 INSERT INTO Hospedaje.Tipo_habitacion
 SELECT 
 nombrehabitacion , 
 capacidad_persona, 
 descripcion, 
 GETDATE() as fecha_registro
 From Turismo_JLLB.Hospedaje.Tipo_Habitacion

 --Tabla Tipo Transporte
 DELETE FROM Transporte.Tipo_transporte;
DBCC CHECKIDENT (N'Transporte.Tipo_transporte', RESEED, 0);


 SELECT * FROM Transporte.Tipo_transporte
 SELECT * FROM Turismo_JLLB.Transporte.Tipo_Transporte

 INSERT INTO Transporte.Tipo_transporte
 SELECT 
 
 nombre, 
 descripcion, 
 GETDATE() AS fecha_registro

 From Turismo_JLLB.Transporte.Tipo_Transporte
 
 --Tabla Categoria Proveedor
  DELETE FROM Compras.Categoria_Proveedor;
DBCC CHECKIDENT (N'Compras.Categoria_Proveedor', RESEED, 0);

 SELECT * FROM Compras.Categoria_Proveedor
 SELECT * FROM Turismo_JLLB.Compras.Categoria_Proveedor

 INSERT INTO Compras.Categoria_Proveedor
 SELECT 
 nomcat_proveedor, 
 descripcion, 
 GETDATE() AS fecha_registro

 From Turismo_JLLB.Compras.Categoria_Proveedor

 --Tabla Estado Reserva 
   DELETE FROM Ventas.Estado_Reserva;
DBCC CHECKIDENT (N'Ventas.Estado_Reserva', RESEED, 0);

 SELECT * FROM  Ventas.Estado_Reserva
 SELECT * FROM Turismo_JLLB.Ventas.Estado_Reserva

 INSERT INTO Ventas.Estado_Reserva
 SELECT 
 nombre, 
 descripcion, GETDATE() AS 
 fecha_registro

 From Turismo_JLLB.Ventas.Estado_Reserva

 -- Tabla Lugar Turistico

 SELECT * FROM Lugar.Lugar_turistico
 SELECT * FROM Turismo_JLLB.Lugar.Lugar_turistico

 INSERT INTO  Lugar.Lugar_turistico
 SELECT 
 nombre, descripcion, precio_entrada, horario_apertura, horario_cierre, califacion, estado, GETDATE() AS fecha_registro

 From Turismo_JLLB.Lugar.Lugar_turistico

 --Consult
 IF COL_LENGTH('Lugar.Paquete', 'descripcion') IS NULL
BEGIN
    ALTER TABLE Lugar.Paquete
    ADD descripcion VARCHAR(MAX) NULL;
END
GO

-- Ajustar CHK_estado_paquete si necesitas permitir 'Inactivo'
IF OBJECT_ID('Lugar.CHK_estado_paquete', 'C') IS NOT NULL
BEGIN
    ALTER TABLE Lugar.Paquete DROP CONSTRAINT CHK_estado_paquete;
END
GO

ALTER TABLE Lugar.Paquete
ADD CONSTRAINT CHK_estado_paquete
    CHECK (estado_paquete IN ('Activo', 'Inactivo', 'Promocion'));
GO


--REcuperaciòn 2 

INSERT INTO Lugar.Tipo_Paquete (nombre, descripcion, fecha_registro)
SELECT
    orig.nombre,
    orig.descripcion,
    GETDATE()
FROM Turismo_JLLB.Lugar.Tipo_Paquete AS orig
WHERE NOT EXISTS (
    SELECT 1
    FROM Lugar.Tipo_Paquete AS dest
    WHERE dest.nombre = orig.nombre
);
GO

 --Tabla Lugar.Paquete
DELETE FROM Lugar.Paquete
DBCC CHECKIDENT (N'Lugar.Paquete', RESEED, 0);
 SELECT * FROM Lugar.Paquete
 SELECT * FROM Turismo_JLLB.Lugar.Paquete
INSERT INTO Lugar.Paquete
SELECT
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
    inc_guia,
    estado_paquete,
    fecha_registro,
    descripcion
    From Turismo_JLLB.Lugar.Paquete


 --Tabla Paquete Lugar
 DELETE FROM Lugar.Paquete_Lugar;


SELECT * FROM Lugar.Paquete_Lugar;
SELECT * FROM Turismo_JLLB.Lugar.Paquete_Lugar;
INSERT INTO Lugar.Paquete_Lugar
SELECT 
idpaquete, 
idlugarturistico, 
orden_visita, 
tiempo_visita_horas, 
GETDATE() AS fecha_registro
FROM Turismo_JLLB.Lugar.Paquete_Lugar


 --Tabla Direccion Lugar 

DELETE FROM Lugar.Direccion_LugarTuristico;

  SELECT * FROM Lugar.Direccion_LugarTuristico
 SELECT * FROM Turismo_JLLB. Lugar.Direccion_LugarTuristico

 INSERT INTO Lugar.Direccion_LugarTuristico
 SELECT 
 iddireccion,
 tipo_direccion, 
 Referencia, 
 es_Principal AS es_principal,
 GETDATE() AS fecha_registro
 FROM Turismo_JLLB. Lugar.Direccion_LugarTuristico

-- Tabla RRHH Persona 

DELETE FROM RRHH.Persona
DBCC CHECKIDENT (N'RRHH.Persona', RESEED, 0);
 SELECT * FROM RRHH.Persona
 SELECT * FROM Turismo_JLLB.RRHH.Persona 

 INSERT INTO RRHH.Persona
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
 FROM  Turismo_JLLB.RRHH.Persona 

 --Tabla Hospedaje Alojamiento
 SELECT * From Hospedaje.Alojamiento
 Select * From Turismo_JLLB.Hospedaje.Alojamiento

 INSERT INTO Hospedaje.Alojamiento
 SELECT 
 idtipoalojamiento,
 nombre, 
 telefono, 
 correo, 
 Categoria_Estrellas, 
 GETDATE() AS fecha_registro
 From Turismo_JLLB.Hospedaje.Alojamiento

  --Tabla Dirección Proveedor
  DELETE FROM Compras.Direccion_Proveedor
DBCC CHECKIDENT (N'Compras.Direccion_Proveedor', RESEED, 0);

 SELECT * From Compras.Direccion_Proveedor
 Select * From Turismo_JLLB.Compras.Direccion_Proveedor

 INSERT INTO Compras.Direccion_Proveedor
 SELECT 
 iddireccion, 
 tipo_direccion, 
 es_principal, 
 estado_proveedor,
 GETDATE() AS fecha_registro
 From Turismo_JLLB.Compras.Direccion_Proveedor

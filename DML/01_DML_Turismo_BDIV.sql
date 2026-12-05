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
 
-- 1. Limpiar BDIV.Direccion y reiniciar identidad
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
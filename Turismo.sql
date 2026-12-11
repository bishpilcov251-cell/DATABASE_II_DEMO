/*
Base Datos para sector Turismo
------------------------------
Incluye Reservas, Clientes, Empleados, Transporte, Hospedaje
Lugares Turisticos, Proveedores etc.
*/

-- USA BASE MODELO
USE master;
GO

-- Validar existencia base de datos y cerrar conexiones activas si existe
IF DB_ID(N'Turismo_BDIV') IS NOT NULL
BEGIN
    ALTER DATABASE Turismo_BDIV SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE Turismo_BDIV;
    PRINT 'Base de datos Turismo_BDIV Eliminada';
END
GO

-- Crear la base de datos
CREATE DATABASE Turismo_BDIV;
PRINT 'Se ha creado la base de datos Turismo_BDIV';
GO

-- Usar la base de datos creada
USE Turismo_BDIV;
PRINT 'Usando Turismo_BDIV';
GO

-- Crear esquemas
IF SCHEMA_ID(N'RRHH') IS NULL
BEGIN
    EXEC (N'CREATE SCHEMA RRHH AUTHORIZATION dbo;');
    PRINT 'Esquema RRHH Creado';
END
ELSE
BEGIN
    PRINT 'Esquema RRHH existe';
END;
GO

IF SCHEMA_ID(N'Compras') IS NULL
BEGIN
    EXEC (N'CREATE SCHEMA Compras AUTHORIZATION dbo;');
    PRINT 'Esquema Compras Creado';
END
ELSE
BEGIN
    PRINT 'Esquema Compras existe';
END;
GO

IF SCHEMA_ID(N'Ventas') IS NULL
BEGIN
    EXEC (N'CREATE SCHEMA Ventas AUTHORIZATION dbo;');
    PRINT 'Esquema Ventas Creado';
END
ELSE
BEGIN
    PRINT 'Esquema Ventas existe';
END;
GO

IF SCHEMA_ID(N'UNC') IS NULL
BEGIN
    EXEC (N'CREATE SCHEMA UNC AUTHORIZATION dbo;');
    PRINT 'Esquema UNC Creado';
END
ELSE
BEGIN
    PRINT 'Esquema UNC existe';
END;
GO

IF SCHEMA_ID(N'BDIV') IS NULL
BEGIN
    EXEC (N'CREATE SCHEMA BDIV AUTHORIZATION dbo;');
    PRINT 'Esquema BDIV Creado';
END
ELSE
BEGIN
    PRINT 'Esquema BDIV existe';
END;
GO

IF SCHEMA_ID(N'Hospedaje') IS NULL
BEGIN
    EXEC (N'CREATE SCHEMA Hospedaje AUTHORIZATION dbo;');
    PRINT 'Esquema Hospedaje creado';
END
ELSE
BEGIN
    PRINT 'Esquema Hospedaje existe';
END;
GO

IF SCHEMA_ID(N'Lugar') IS NULL
BEGIN
    EXEC (N'CREATE SCHEMA Lugar AUTHORIZATION dbo;');
    PRINT 'Esquema Lugar creado';
END
ELSE
BEGIN
    PRINT 'Esquema Lugar existe';
END;
GO

IF SCHEMA_ID(N'Transporte') IS NULL
BEGIN
    EXEC (N'CREATE SCHEMA Transporte AUTHORIZATION dbo;');
    PRINT 'Esquema Transporte creado';
END
ELSE
BEGIN
    PRINT 'Esquema Transporte existe';
END;
GO

/*
Creacion de Tablas
-- Validar Existencia
-- Crear la Tabla
*/

-- Crear Tabla Pais
IF OBJECT_ID(N'BDIV.Pais', 'U') IS NOT NULL
BEGIN
    DROP TABLE BDIV.Pais;
    PRINT 'La tabla BDIV.Pais Eliminada';
END
GO

CREATE TABLE BDIV.Pais (
    idpais int PRIMARY KEY IDENTITY(1,1),
    nombrepais varchar(40) NOT NULL,
    codigoiso varchar(3) NOT NULL,
    fecha_registro datetime DEFAULT GETDATE(),
    CONSTRAINT UQ_nombrepais UNIQUE (nombrepais),
    CONSTRAINT UQ_codigoiso UNIQUE (codigoiso)
);
PRINT 'La tabla BDIV.Pais creada';
GO

-- Crear tabla nacionalidad
IF OBJECT_ID(N'BDIV.Nacionalidad', 'U') IS NOT NULL
BEGIN
    DROP TABLE BDIV.Nacionalidad;
    PRINT 'La tabla BDIV.Nacionalidad Eliminada';
END
GO

CREATE TABLE BDIV.Nacionalidad (
    idnacionalidad int IDENTITY(1,1),
    nomnacionalidad varchar(80) NOT NULL,
    idpais int NOT NULL,
    fecha_registro datetime DEFAULT GETDATE(),
    CONSTRAINT PK_nacionalidad PRIMARY KEY (idnacionalidad),
    CONSTRAINT UQ_nacionalidad UNIQUE (nomnacionalidad),
    CONSTRAINT FK_pais_nacionalidad FOREIGN KEY (idpais) REFERENCES BDIV.Pais (idpais)
);
PRINT 'Tabla Nacionalidad Creada';
GO

-- Crear tabla region (Departamento)
IF OBJECT_ID(N'BDIV.Region', 'U') IS NOT NULL
BEGIN
    DROP TABLE BDIV.Region;
    PRINT 'La tabla BDIV.Region Eliminada';
END
GO

CREATE TABLE BDIV.Region (
    idregion int IDENTITY(1,1),
    nomregion varchar(80) NOT NULL,
    codigoubigeo varchar(3) NOT NULL,
    idpais int NOT NULL,
    fecha_registro datetime DEFAULT GETDATE(),
    CONSTRAINT PK_region PRIMARY KEY (idregion),
    CONSTRAINT UQ_nomregion UNIQUE (nomregion),
    CONSTRAINT FK_region_pais FOREIGN KEY (idpais) REFERENCES BDIV.Pais (idpais)
);
PRINT 'Tabla Region Creada';
GO

-- Crear tabla subregion (Provincia)
IF OBJECT_ID(N'BDIV.SubRegion', 'U') IS NOT NULL
BEGIN
    DROP TABLE BDIV.SubRegion;
    PRINT 'La tabla BDIV.SubRegion Eliminada';
END
GO

CREATE TABLE BDIV.Subregion (
    idsubregion int IDENTITY(1,1),
    nomsubregion nvarchar(100) NOT NULL,
    codigo_ubigeo varchar(4) NOT NULL,
    idregion int NOT NULL,
    fecha_registro datetime DEFAULT GETDATE(),
    CONSTRAINT PK_subregion PRIMARY KEY (idsubregion),
    CONSTRAINT FK_subregion_region FOREIGN KEY (idregion) REFERENCES BDIV.Region (idregion)
);
PRINT 'Tabla Subregion creada';
GO

-- Crear tabla ciudad o distrito
IF OBJECT_ID(N'BDIV.Ciudad', 'U') IS NOT NULL
BEGIN
    DROP TABLE BDIV.Ciudad;
    PRINT 'La tabla BDIV.Ciudad Eliminada';
END
GO

CREATE TABLE BDIV.Ciudad (
    idciudad int IDENTITY(1,1),
    nomciudad varchar(80) NOT NULL,
    codigo_ubigeo varchar(6),
    idsubregion int NOT NULL,
    fecha_registro datetime DEFAULT GETDATE(),
    CONSTRAINT PK_ciudad PRIMARY KEY (idciudad),
    CONSTRAINT FK_ciudad_subregion FOREIGN KEY (idsubregion) REFERENCES BDIV.Subregion (idsubregion)
);
PRINT 'Tabla Ciudad creada';
GO

-- Crear tabla Tipo_documento
IF OBJECT_ID(N'RRHH.TipoDocumento', 'U') IS NOT NULL
BEGIN
    DROP TABLE RRHH.TipoDocumento;
    PRINT 'La tabla RRHH.TipoDocumento Eliminada';
END
GO

CREATE TABLE RRHH.TipoDocumento (
    idtipodocumento int IDENTITY(1,1),
    nombredoc varchar(50) NOT NULL,
    abreviatura char(10) NOT NULL,
    fecha_registro datetime DEFAULT GETDATE(),
    CONSTRAINT PK_tipodocumento PRIMARY KEY (idtipodocumento),
    CONSTRAINT UQ_nombredoc UNIQUE (nombredoc),
    CONSTRAINT UQ_abreviatura UNIQUE (abreviatura)
);
PRINT 'Tabla TipoDocumento Creado';
GO

-- Crear tabla Persona
IF OBJECT_ID(N'RRHH.Persona', 'U') IS NOT NULL
BEGIN
    DROP TABLE RRHH.Persona;
    PRINT 'La tabla RRHH.Persona Eliminada';
END
GO

CREATE TABLE RRHH.Persona (
    idpersona int IDENTITY(1,1),
    tipo_persona char(1) NOT NULL
        CONSTRAINT CHK_tipo_persona CHECK (tipo_persona IN ('N', 'J')),
    nombres varchar(100),
    apaterno varchar(100),
    amaterno varchar(100),
    razon_social varchar(200) NOT NULL,
    nombre_comercial varchar(200),
    idtipodocumento int NOT NULL,
    numero_documento varchar(20) NOT NULL,
    telefono varchar(20),
        CONSTRAINT CHK_numero_telefono CHECK (
            telefono IS NULL OR (
                LEN(LTRIM(RTRIM(telefono))) BETWEEN 12 AND 20
                AND telefono NOT LIKE '%[^0-9+()]%'
            )
        ),
    email varchar(150),
    idnacionalidad int NOT NULL,
    estado varchar(20) DEFAULT 'Activo',
    fecha_registro datetime DEFAULT GETDATE(),
        CONSTRAINT CHK_estado CHECK (estado IN ('Activo', 'Inactivo')),
    CONSTRAINT PK_persona PRIMARY KEY (idpersona),
    CONSTRAINT UQ_persona_documento UNIQUE (idtipodocumento, numero_documento),
    CONSTRAINT FK_Persona_tipodocumento FOREIGN KEY (idtipodocumento) REFERENCES RRHH.TipoDocumento (idtipodocumento),
    CONSTRAINT FK_persona_nacionalidad FOREIGN KEY (idnacionalidad) REFERENCES BDIV.Nacionalidad (idnacionalidad)
);
PRINT 'Tabla Persona Creada';
GO

-- Crear tabla Cargo
IF OBJECT_ID(N'RRHH.Cargo', 'U') IS NOT NULL
BEGIN
    DROP TABLE RRHH.Cargo;
    PRINT 'La tabla RRHH.Cargo Eliminada';
END
GO

CREATE TABLE RRHH.Cargo (
    idcargo int IDENTITY(1,1),
    nomcargo varchar(50) NOT NULL,
    descripcion varchar(max),
    salario_base decimal(10,2) NOT NULL,
    fecha_registro datetime DEFAULT GETDATE(),
    CONSTRAINT PK_cargo PRIMARY KEY (idcargo)
);
PRINT 'Tabla Cargo Creada';
GO

-- Crear tabla Direccion
IF OBJECT_ID(N'BDIV.Direccion', 'U') IS NOT NULL
BEGIN
    DROP TABLE BDIV.Direccion;
    PRINT 'La tabla BDIV.Direccion Eliminada';
END
GO

CREATE TABLE BDIV.Direccion (
    iddireccion int IDENTITY(1,1),
    idciudad int NOT NULL,
    tipo_calle nvarchar(50) NOT NULL,
    calle nvarchar(200) NOT NULL,
    numero nvarchar(10) DEFAULT 'S/N',
    referencia nvarchar(max),
    codigo_postal nvarchar(10) NOT NULL,
        CONSTRAINT CHK_zip CHECK (LEN(codigo_postal) BETWEEN 5 AND 10),
    latitud decimal(10,8) NULL,
    longitud decimal(10,8) NULL,
    altitud decimal(10,8) NULL,
    fecha_registro datetime DEFAULT GETDATE(),
    CONSTRAINT PK_direccion PRIMARY KEY (iddireccion),
    CONSTRAINT FK_direccion_ciudad FOREIGN KEY (idciudad) REFERENCES BDIV.Ciudad (idciudad)
);
PRINT 'Tabla Direccion Creada';
GO

-- Crear tabla Cliente
IF OBJECT_ID(N'Ventas.Cliente', 'U') IS NOT NULL
BEGIN
    DROP TABLE Ventas.Cliente;
    PRINT 'La tabla Ventas.Cliente Eliminada';
END
GO

CREATE TABLE Ventas.Cliente (
    idpersona int NOT NULL,
    CONSTRAINT PK_Cliente PRIMARY KEY (idpersona),
    fecha_nacimiento date NOT NULL,
    genero varchar(20),
    preferencias_viaje varchar(150) NULL,
    contacto_emergencia varchar(150) NULL,
    telefono_emergencia varchar(20) NULL,
    observaciones varchar(max) NULL,
    puntos_fidelidad int NOT NULL DEFAULT 0,
    nivel_cliente varchar(20) NOT NULL DEFAULT 'Basico',
    fecha_registro datetime DEFAULT GETDATE(),
    CONSTRAINT FK_cliente_persona FOREIGN KEY (idpersona) REFERENCES RRHH.Persona (idpersona)
);
PRINT 'Tabla Cliente creada';
GO

-- Crear tabla Empleado
IF OBJECT_ID(N'RRHH.Empleado', 'U') IS NOT NULL
BEGIN
    DROP TABLE RRHH.Empleado;
    PRINT 'La tabla RRHH.Empleado Eliminada';
END
GO

CREATE TABLE RRHH.Empleado (
    idpersona int NOT NULL,
    CONSTRAINT PK_empleado PRIMARY KEY (idpersona),
    idcargo int NOT NULL,
        CONSTRAINT FK_cargo_empleado FOREIGN KEY (idcargo) REFERENCES RRHH.Cargo (idcargo),
    cod_empleado varchar(15) NULL,
    fecha_ingreso date NOT NULL,
    fecha_cese date NULL,
    tipo_contrato varchar(30) NULL,
    estado_laboral varchar(20) NOT NULL DEFAULT 'Activo',
        CONSTRAINT CHK_Estado_laboral CHECK (estado_laboral IN ('Activo', 'Inactivo', 'Suspendido')),
    jornada_laboral varchar(30) NULL,
    regimen_laboral varchar(30) NULL,
    id_supervisor int NULL,
    contacto_emergencia varchar(150) NULL,
    telefono_emergencia varchar(20) NULL,
    observaciones varchar(max) NULL,
    fecha_registro datetime DEFAULT GETDATE(),
    CONSTRAINT FK_empleado_persona FOREIGN KEY (idpersona) REFERENCES RRHH.Persona (idpersona),
    CONSTRAINT FK_empleado_supervisor FOREIGN KEY (id_supervisor) REFERENCES RRHH.Persona (idpersona)
);
PRINT 'Tabla Empleado Creada';
GO

-- Crear tabla Direccion_cliente
IF OBJECT_ID(N'Ventas.Direccion_Cliente', 'U') IS NOT NULL
BEGIN
    DROP TABLE Ventas.Direccion_Cliente;
    PRINT 'La tabla Ventas.Direccion_Cliente Eliminada';
END
GO

CREATE TABLE Ventas.Direccion_Cliente (
    idpersona int NOT NULL,
    iddireccion int NOT NULL,
    tipo_direccion varchar(20) NOT NULL,
        CONSTRAINT CHK_tipo_direccion CHECK (tipo_direccion IN ('Casa', 'Trabajo', 'Facturacion', 'Entrega')),
    es_principal bit NOT NULL DEFAULT 0,
    estado_direccion varchar(20) NOT NULL DEFAULT 'Activo',
    fecha_registro datetime DEFAULT GETDATE(),
        CONSTRAINT CHK_Estado_Direccion_Cliente CHECK (estado_direccion IN ('Activo', 'Inactivo', 'Suspendido')),
    CONSTRAINT PK_direccion_cliente PRIMARY KEY (idpersona, iddireccion),
    CONSTRAINT FK_direccion_cliente_persona FOREIGN KEY (idpersona) REFERENCES RRHH.Persona (idpersona),
    CONSTRAINT FK_direccion_cliente FOREIGN KEY (iddireccion) REFERENCES BDIV.Direccion (iddireccion)
);
PRINT 'Tabla Direccion Cliente Creada';
GO

-- Crear tabla Direccion_Empleado
IF OBJECT_ID(N'RRHH.Direccion_Empleado', 'U') IS NOT NULL
BEGIN
    DROP TABLE RRHH.Direccion_Empleado;
    PRINT 'La tabla RRHH.Direccion_Empleado Eliminada';
END
GO

CREATE TABLE RRHH.Direccion_Empleado (
    idpersona int NOT NULL,
    iddireccion int NOT NULL,
    tipo_direccion varchar(20) NOT NULL,
        CONSTRAINT CHK_tipo_direccion_empleado CHECK (tipo_direccion IN ('Casa', 'Trabajo')),
    es_principal bit NOT NULL DEFAULT 0,
    estado_direccion varchar(20) NOT NULL DEFAULT 'Activo',
    fecha_registro datetime DEFAULT GETDATE(),
        CONSTRAINT CHK_Estado_Direccion_Empleado CHECK (estado_direccion IN ('Activo', 'Inactivo', 'Suspendido')),
    CONSTRAINT PK_direccion_empleado PRIMARY KEY (idpersona, iddireccion),
    CONSTRAINT FK_direccion_empleado_persona FOREIGN KEY (idpersona) REFERENCES RRHH.Persona (idpersona),
    CONSTRAINT FK_direccion_empleado FOREIGN KEY (iddireccion) REFERENCES BDIV.Direccion (iddireccion)
);
PRINT 'Tabla Direccion Empleado Creada';
GO

-- Crear tabla Categoria_Proveedor
IF OBJECT_ID(N'Compras.Categoria_Proveedor', 'U') IS NOT NULL
BEGIN
    DROP TABLE Compras.Categoria_Proveedor;
    PRINT 'La tabla Compras.Categoria_Proveedor Eliminada';
END
GO

CREATE TABLE Compras.Categoria_Proveedor (
    idcat_proveedor int IDENTITY(1,1),
    nomcat_proveedor varchar(60) NOT NULL,
    descripcion varchar(max),
    fecha_registro datetime DEFAULT GETDATE(),
    CONSTRAINT PK_cat_proveedor PRIMARY KEY (idcat_proveedor),
    CONSTRAINT UQ_nombre_cat_proveedor UNIQUE (nomcat_proveedor)
);
PRINT 'Tabla Categoria Proveedor Creada';
GO

-- Crear tabla Proveedor
IF OBJECT_ID(N'Compras.Proveedor', 'U') IS NOT NULL
BEGIN
    DROP TABLE Compras.Proveedor;
    PRINT 'La tabla Compras.Proveedor Eliminada';
END
GO

CREATE TABLE Compras.Proveedor (
    idpersona int NOT NULL,
    cod_proveedor varchar(15) NULL,
    fecha_inicio_relacion date NOT NULL,
    fecha_fin_relacion date NULL,
    sitio_web nvarchar(250) NULL,
    requiere_contrato bit NOT NULL DEFAULT 0,
    estado_proveedor varchar(20) NOT NULL DEFAULT 'Activo',
    observaciones nvarchar(max) NULL,
    idcat_proveedor int NOT NULL,
    fecha_registro datetime DEFAULT GETDATE(),
    CONSTRAINT PK_proveedor PRIMARY KEY (idpersona),
    CONSTRAINT CHK_Estado_Proveedor CHECK (estado_proveedor IN ('Activo', 'Inactivo', 'Suspendido')),
    CONSTRAINT FK_proveedor_persona FOREIGN KEY (idpersona) REFERENCES RRHH.Persona (idpersona),
    CONSTRAINT FK_cate_proveedor FOREIGN KEY (idcat_proveedor) REFERENCES Compras.Categoria_Proveedor (idcat_proveedor)
);
PRINT 'Tabla Proveedor Creada';
GO

-- Crear tabla Direccion_Proveedor
IF OBJECT_ID(N'Compras.Direccion_Proveedor', 'U') IS NOT NULL
BEGIN
    DROP TABLE Compras.Direccion_Proveedor;
    PRINT 'La tabla Compras.Direccion_Proveedor Eliminada';
END
GO

CREATE TABLE Compras.Direccion_Proveedor (
    idpersona int  NOT NULL,
    iddireccion int NOT NULL,
    tipo_direccion varchar(20) NOT NULL,
        CONSTRAINT CHK_tipo_direccion_proveedor CHECK (tipo_direccion IN ('Fiscal', 'Envio', 'Fisica', 'Atencion', 'Pago', 'Sucursal', 'Almacen', 'Operativa')),
    es_principal bit NOT NULL DEFAULT 0,
    estado_proveedor varchar(20) NOT NULL DEFAULT 'Activo',
    fecha_registro datetime DEFAULT GETDATE(),
        CONSTRAINT CHK_Estado_Direccion_Proveedor CHECK (estado_proveedor IN ('Activo', 'Inactivo', 'Suspendido')),
    CONSTRAINT PK_direccion_proveedor PRIMARY KEY (idpersona, iddireccion),
    CONSTRAINT FK_direccion_proveedor_persona FOREIGN KEY (idpersona) REFERENCES RRHH.Persona (idpersona),
    CONSTRAINT FK_direccion_proveedor_dir FOREIGN KEY (iddireccion) REFERENCES BDIV.Direccion (iddireccion)
);
PRINT 'Tabla Direccion Proveedor Creada';
GO

-- Crear tabla Tipo_Alojamiento
IF OBJECT_ID(N'Hospedaje.Tipo_Alojamiento', 'U') IS NOT NULL
BEGIN
    DROP TABLE Hospedaje.Tipo_Alojamiento;
    PRINT 'La tabla Hospedaje.Tipo_Alojamiento Eliminada';
END
GO

CREATE TABLE Hospedaje.Tipo_Alojamiento (
    idtipoalojamiento int IDENTITY(1,1),
    nombre_tipo varchar(50) NOT NULL,
    descripcion nvarchar(max) NULL,
    fecha_registro datetime DEFAULT GETDATE(),
    icono_url varchar(255) NULL,
    CONSTRAINT PK_tipo_alojamiento PRIMARY KEY (idtipoalojamiento),
    CONSTRAINT UQ_nombre_tipo_aloj UNIQUE (nombre_tipo)
);
PRINT 'Tabla Tipo_Alojamiento creada';
GO

-- Crear tabla Alojamiento
IF OBJECT_ID(N'Hospedaje.Alojamiento', 'U') IS NOT NULL
BEGIN
    DROP TABLE Hospedaje.Alojamiento;
    PRINT 'La tabla Hospedaje.Alojamiento Eliminada';
END
GO

CREATE TABLE Hospedaje.Alojamiento (
    idalojamiento int IDENTITY(1,1) not null,
    CONSTRAINT PK_alojamiento PRIMARY KEY (idalojamiento),
    idtipoalojamiento int NOT NULL,
        CONSTRAINT FK_alojamiento FOREIGN KEY (idtipoalojamiento) REFERENCES Hospedaje.Tipo_Alojamiento (idtipoalojamiento),
    nombre varchar(100) NOT NULL,
    telefono varchar(20),
    correo varchar(100),
    categoria_Estrellas tinyint,
    fecha_registro datetime DEFAULT GETDATE(),
        CONSTRAINT CHK_categoria_estrellas CHECK (categoria_Estrellas BETWEEN 1 AND 5)
);
PRINT 'Tabla Alojamiento creada';
GO

-- Crear tabla Direccion_Alojamiento
IF OBJECT_ID(N'Hospedaje.Direccion_Alojamiento', 'U') IS NOT NULL
BEGIN
    DROP TABLE Hospedaje.Direccion_Alojamiento;
    PRINT 'La tabla Hospedaje.Direccion_Alojamiento Eliminada';
END
GO

CREATE TABLE Hospedaje.Direccion_Alojamiento (
    idalojamiento int NOT NULL,
    iddireccion int NOT NULL,
    tipo_direccion varchar(20) NOT NULL DEFAULT 'Fisica',
    referencia varchar(max),
    es_principal bit DEFAULT 0,
    fecha_registro datetime DEFAULT GETDATE(),
    CONSTRAINT PK_dire_alojamiento PRIMARY KEY (idalojamiento, iddireccion),
    CONSTRAINT FK_id_alojamiento FOREIGN KEY (idalojamiento) REFERENCES Hospedaje.Alojamiento (idalojamiento),
    CONSTRAINT FK_id_direccion FOREIGN KEY (iddireccion) REFERENCES BDIV.Direccion (iddireccion)
);
PRINT 'Tabla Direccion_Alojamiento creada';
GO

-- Crear tabla Proveedor_Alojamiento
IF OBJECT_ID(N'Hospedaje.Proveedor_Alojamiento', 'U') IS NOT NULL
BEGIN
    DROP TABLE Hospedaje.Proveedor_Alojamiento;
    PRINT 'La tabla Hospedaje.Proveedor_Alojamiento Eliminada';
END
GO

CREATE TABLE Hospedaje.Proveedor_Alojamiento (
    idproveedoralojamiento int NOT NULL IDENTITY(1,1),
    idpersona int NOT NULL,
    idalojamiento int NOT NULL,
    CONSTRAINT PK_ProveedorAlojamiento PRIMARY KEY (idproveedoralojamiento),
    CONSTRAINT FK_idpersona_provee_alojamiento FOREIGN KEY (idpersona) REFERENCES RRHH.Persona (idpersona),
    CONSTRAINT FK_idealojamiento_provee_alojamiento FOREIGN KEY (idalojamiento) REFERENCES Hospedaje.Alojamiento (idalojamiento)
);
PRINT 'Tabla Proveedor_Alojamiento creada';
GO

-- Crear tabla Tipo_habitacion
IF OBJECT_ID(N'Hospedaje.Tipo_habitacion', 'U') IS NOT NULL
BEGIN
    DROP TABLE Hospedaje.Tipo_habitacion;
    PRINT 'La tabla Hospedaje.Tipo_habitacion Eliminada';
END
GO

CREATE TABLE Hospedaje.Tipo_habitacion (
    idtipohabitacion int NOT NULL IDENTITY(1,1),
    nombrehabitacion varchar(50) NOT NULL,
    CONSTRAINT PK_idtipohabitacion PRIMARY KEY (idtipohabitacion),
    CONSTRAINT UQ_nombrehabitacion UNIQUE (nombrehabitacion),
    capacidad_persona int NOT NULL,
    descripcion varchar(max),
    fecha_registro datetime DEFAULT GETDATE()
);
PRINT 'Tabla Tipo_habitacion creada';
GO
--
-- Crear tabla Habitacion
IF OBJECT_ID(N'Hospedaje.Habitacion', 'U') IS NOT NULL
BEGIN
    DROP TABLE Hospedaje.Habitacion;
    PRINT 'La tabla Hospedaje.Habitacion Eliminada';
END
GO

CREATE TABLE Hospedaje.Habitacion (
    idhabitacion int IDENTITY(1,1),
    idpersona int NOT NULL,
    idalojamiento int NOT NULL,
    numero_habitacion varchar(10) NOT NULL,
    idtipohabitacion int NOT NULL,
    precio_noche decimal(10,2) NOT NULL,
    estado varchar(20) DEFAULT 'Disponible',
        CONSTRAINT CHK_estado_habitacion CHECK (estado IN ('Disponible', 'Ocupado', 'Mantenimiento', 'Fuera de servicio')),
    descripcion varchar(max),
    fecha_registro datetime DEFAULT GETDATE(),
    CONSTRAINT PK_habitacion PRIMARY KEY (idhabitacion),
    CONSTRAINT UQ_habitacion UNIQUE (idpersona, numero_habitacion, idalojamiento),
    CONSTRAINT FK_id_persona_habitacion FOREIGN KEY (idpersona) REFERENCES RRHH.Persona (idpersona),
    CONSTRAINT FK_id_alojamiento_habitacion FOREIGN KEY (idalojamiento) REFERENCES Hospedaje.Alojamiento (idalojamiento),
    CONSTRAINT FK_id_tipo_habitacion FOREIGN KEY (idtipohabitacion) REFERENCES Hospedaje.Tipo_habitacion (idtipohabitacion)
);
PRINT 'Tabla Habitacion creada';
GO

-- Crear tabla Lugar_turistico
IF OBJECT_ID(N'Lugar.Lugar_turistico', 'U') IS NOT NULL
BEGIN
    DROP TABLE Lugar.Lugar_turistico;
    PRINT 'La tabla Lugar.Lugar_turistico Eliminada';
END
GO

CREATE TABLE Lugar.Lugar_turistico (
    idlugarturistico int IDENTITY(1,1),
    nombre varchar(200) NOT NULL,
    descripcion varchar(max) NULL,
    precio_entrada decimal(10,2) DEFAULT 0.00,
    horario_apertura time NOT NULL,
    horario_cierre time NOT NULL,
    calificacion decimal(3,2) DEFAULT 0.00,
    estado varchar(20) DEFAULT 'Activo',
    fecha_registro datetime DEFAULT GETDATE(),
    CONSTRAINT PK_lugar_turistico PRIMARY KEY (idlugarturistico),
    CONSTRAINT CHK_estado_lugar CHECK (estado IN ('Activo', 'Inactivo', 'TemporalmenteCerrado'))
);
PRINT 'Tabla Lugar_turistico creado';
GO

-- Crear tabla Lugar.Direccion_LugarTuristico
IF OBJECT_ID(N'Lugar.Direccion_LugarTuristico', 'U') IS NOT NULL
BEGIN
    DROP TABLE Lugar.Direccion_LugarTuristico;
    PRINT 'La tabla Lugar.Direccion_LugarTuristico Eliminada';
END
GO

CREATE TABLE Lugar.Direccion_LugarTuristico (
    idlugarturistico int NOT NULL,
    iddireccion int NOT NULL,
    tipo_direccion varchar(20) NOT NULL DEFAULT 'fisica',
    Referencia varchar(max),
    es_Principal bit DEFAULT 0,
    fecha_registro datetime DEFAULT GETDATE(),
    CONSTRAINT PK_dire_lugarturistico PRIMARY KEY (idlugarturistico, iddireccion),
    CONSTRAINT FK_id_lugar_turistico FOREIGN KEY (idlugarturistico) REFERENCES Lugar.Lugar_turistico (idlugarturistico),
    CONSTRAINT FK_id_direccion_lugar_t FOREIGN KEY (iddireccion) REFERENCES BDIV.Direccion (iddireccion)
);
PRINT 'Tabla Lugar.Direccion_LugarTuristico creada';
GO

-- Crear tabla Tipo_transporte
IF OBJECT_ID(N'Transporte.Tipo_transporte', 'U') IS NOT NULL
BEGIN
    DROP TABLE Transporte.Tipo_transporte;
    PRINT 'La tabla Transporte.Tipo_transporte Eliminada';
END
GO

CREATE TABLE Transporte.Tipo_transporte (
    idtipotransporte int IDENTITY(1,1),
    nombre varchar(50) NOT NULL,
    descripcion varchar(max),
    CONSTRAINT PK_Tipo_Transporte PRIMARY KEY (idtipotransporte),
    CONSTRAINT UQ_NOmbre_Transporte UNIQUE (nombre), 
     fecha_registro datetime DEFAULT GETDATE()
    
);
PRINT 'Tabla Tipo_transporte creado';
GO

-- Crear tabla Vehiculo
IF OBJECT_ID(N'Transporte.Vehiculo', 'U') IS NOT NULL
BEGIN
    DROP TABLE Transporte.Vehiculo;
    PRINT 'La tabla Transporte.Vehiculo Eliminada';
END
GO

CREATE TABLE Transporte.Vehiculo (
    idvehiculo int IDENTITY(1,1),
    CONSTRAINT PK_vehiculo PRIMARY KEY (idvehiculo),
    idproveedor int NOT NULL,
        CONSTRAINT FK_vehiculo_proveedor FOREIGN KEY (idproveedor) REFERENCES Compras.Proveedor (idpersona),
        idtipotransporte INT NOT NULL, 
        CONSTRAINT FK_TRANSPORTE_TIPO
        FOREIGN KEY (idtipotransporte) references 
        Transporte.Tipo_Transporte(idtipotransporte), 
    placa varchar(10) NOT NULL,
        CONSTRAINT UQ_placa UNIQUE (placa),
    marca varchar(50),
    modelo varchar(50),
    capacidad_pasajeros int NOT NULL,
    anio_fabricacion int NOT NULL
        CONSTRAINT CHK_anio_fabricacion CHECK (anio_fabricacion BETWEEN 2000 AND 2100),
    precio_km decimal(10,2),
    precio_hora decimal(10,2),
    precio_dia decimal(10,2),
    estado_vehiculo varchar(20) DEFAULT 'Disponible',
    fecha_registro datetime DEFAULT GETDATE(),
        CONSTRAINT CHK_estado_vehiculo CHECK (estado_vehiculo IN ('Disponible', 'En servicio', 'En Mantenimiento', 'Fuera Servicio'))
);
PRINT 'Tabla Vehiculo creado';
GO

-- Crear tabla Tipo_paquete
IF OBJECT_ID('Lugar.Tipo_Paquete', 'U') IS NOT NULL
BEGIN
    DROP TABLE Lugar.Tipo_Paquete;
    PRINT 'La tabla Tipo_Paquete Eliminada';
END
GO

CREATE TABLE Lugar.Tipo_Paquete (
    idtipopaquete int NOT NULL IDENTITY(1,1),
    CONSTRAINT PK_Tipo_Paquete PRIMARY KEY (idtipopaquete),
    nombre varchar(50) NOT NULL,
    CONSTRAINT UQ_nombre_tipo_paquete UNIQUE (nombre),
    descripcion varchar(max),
    fecha_registro datetime DEFAULT GETDATE()
); 
PRINT 'Tabla Tipo_Paquete Creada';
GO

-- Crear tabla Paquete
IF OBJECT_ID('Lugar.Paquete', 'U') IS NOT NULL
BEGIN
    DROP TABLE Lugar.Paquete;
    PRINT 'La tabla Lugar.Paquete Eliminada';
END
GO

CREATE TABLE Lugar.Paquete (
    idpaquete int IDENTITY(1,1),
    CONSTRAINT PK_paquete PRIMARY KEY (idpaquete),
    nombre_paquete varchar(200) NOT NULL,
    idtipopaquete int NOT NULL,
    CONSTRAINT FK_idtipopaquete FOREIGN KEY (idtipopaquete) REFERENCES Lugar.Tipo_Paquete (idtipopaquete),
    duracion_dias int NOT NULL,
    duracion_noches int NOT NULL,
    precio_base decimal(10,2) NOT NULL,
    precio_persona_adicional decimal(10,2) DEFAULT 0.00,
    capacidad_min int DEFAULT 1,
    capacidad_max int DEFAULT 10,
    inc_hospedaje bit DEFAULT 0,
    inc_transporte bit DEFAULT 0,
    inc_alimentacion bit DEFAULT 0,
    inc_guia bit DEFAULT 0,
    estado_paquete varchar(20) DEFAULT 'Activo',
    fecha_registro datetime DEFAULT GETDATE(),
    descripcion varchar(max) null, 
    CONSTRAINT CHK_estado_paquete CHECK (estado_paquete IN ('Activo', 'Inactivo', 'Promocion'))
);
PRINT 'Tabla Paquete Creada';   
GO

-- Crear tabla Medio_Pago
IF OBJECT_ID('Ventas.Medio_Pago', 'U') IS NOT NULL
BEGIN
    DROP TABLE Ventas.Medio_Pago;
    PRINT 'La tabla Medio_Pago Eliminada';
END
GO

CREATE TABLE Ventas.Medio_Pago (
    idmediopago int IDENTITY(1,1),
    CONSTRAINT PK_medio_pago PRIMARY KEY (idmediopago),
    nombre_medio varchar(50) NOT NULL,
    CONSTRAINT UQ_medio_pago UNIQUE (nombre_medio),
    tipo varchar(30) NOT NULL
        CONSTRAINT CHK_tipo_medio CHECK (tipo IN ('Efectivo', 'Tarjeta', 'Transferencia', 'Billetera Digital')),
    comision_porcentaje decimal(10,2) DEFAULT 0.00,
    estado_medio varchar (20) DEFAULT 'Activo', 
    fecha_registro datetime DEFAULT GETDATE()
); 
PRINT 'LA TABLA MEDIO_PAGO CREADA'; 
GO

-- Crear Tabla Estado_Reserva
IF OBJECT_ID('Ventas.Estado_Reserva', 'U') IS NOT NULL
BEGIN
    DROP TABLE Ventas.Estado_Reserva;
    PRINT 'La tabla Ventas.Estado_Reserva Eliminada';
END
GO 

CREATE TABLE Ventas.Estado_Reserva (
    idestadoreserva INT IDENTITY(1,1), 
    CONSTRAINT PK_ESTADO_RESERVA PRIMARY KEY (IDESTADORESERVA),
    nombre VARCHAR(30) NOT NULL, 
    descripcion VARCHAR(MAX) NULL, 
    fecha_registro datetime DEFAULT GETDATE()
); 
PRINT 'Tabla Estado_Reserva creada'; 
GO 

-- Crear Tabla Ventas.Reserva 
IF OBJECT_ID('Ventas.Reserva', 'U') IS NOT NULL
BEGIN
    DROP TABLE Ventas.Reserva;
    PRINT 'La tabla Ventas.Reserva Eliminada';
END
GO 

CREATE TABLE Ventas.Reserva ( 
    IDRESERVA INT IDENTITY(1,1), 
    CONSTRAINT PK_RESERVA PRIMARY KEY (IDRESERVA), 
    CODIGO_RESERVA VARCHAR(20) NOT NULL, 
    CONSTRAINT UQ_CODIGO_RESERVA UNIQUE (CODIGO_RESERVA),
    IDCLIENTE INT NOT NULL, 
    IDPAQUETE INT NOT NULL, 
    IDEMPLEADO INT NOT NULL,
    IDALOJAMIENTO INT NULL, 
    IDHABITACION INT NULL,
    FECHA_RESERVA DATETIME DEFAULT GETDATE(), 
    FECHA_INICIO DATE NOT NULL,
    FECHA_TERMINO DATE NOT NULL, 
    NUMERO_PERSONA INT NOT NULL, 
    PRECIO_TOTAL DECIMAL(10,2) NOT NULL, 
    IDESTADORESERVA INT NOT NULL, 
    OBSERVACIONES VARCHAR(500) NULL, 
    FECHA_REGISTRO DATETIME DEFAULT GETDATE(),
    CONSTRAINT FK_CLIENTE_RESERVA FOREIGN KEY (IDCLIENTE) REFERENCES Ventas.Cliente(idpersona), 
    CONSTRAINT FK_PAQUETE_EN_RESERVA FOREIGN KEY (IDPAQUETE) REFERENCES Lugar.Paquete(IDPAQUETE), 
    CONSTRAINT FK_EMPLEADO_RESERVA FOREIGN KEY (IDEMPLEADO) REFERENCES RRHH.Empleado(idpersona), 
    CONSTRAINT FK_ALOJAMIENTO_RESERVA FOREIGN KEY (IDALOJAMIENTO) REFERENCES Hospedaje.Alojamiento(IDALOJAMIENTO), 
    CONSTRAINT FK_HABITACION_RESERVA FOREIGN KEY (IDHABITACION) REFERENCES Hospedaje.Habitacion(IDHABITACION), 
    CONSTRAINT FK_ESTADO_RESERVA FOREIGN KEY (IDESTADORESERVA) REFERENCES Ventas.Estado_Reserva(IDESTADORESERVA)
); 
PRINT 'LA TABLA Ventas.Reserva CREADA'; 
GO 

-- Crear Tabla Ventas.Pago 
IF OBJECT_ID('Ventas.Pago', 'U') IS NOT NULL
BEGIN
    DROP TABLE Ventas.Pago;
    PRINT 'La tabla Ventas.Pago Eliminada';
END
GO 
 
CREATE TABLE Ventas.Pago ( 
    IDPAGO INT IDENTITY(1,1), 
    CONSTRAINT PK_PAGO PRIMARY KEY (IDPAGO), 
    IDRESERVA INT NOT NULL, 
    CONSTRAINT FK_RESERVA_PAGO FOREIGN KEY (IDRESERVA) REFERENCES Ventas.Reserva(IDRESERVA), 
    IDMEDIOPAGO INT NOT NULL, 
    CONSTRAINT FK_MEDIO_PAGO FOREIGN KEY (IDMEDIOPAGO) REFERENCES Ventas.Medio_Pago(IDMEDIOPAGO), 
    MONTO DECIMAL(10,2) NOT NULL, 
    FECHA_PAGO DATETIME DEFAULT GETDATE(), 
    NUM_OPERACION VARCHAR(50) NOT NULL, 
    COMPROBANTE VARCHAR(100), 
    ESTADO_PAGO VARCHAR(15) DEFAULT 'PENDIENTE', 
    FECHA_REGISTRO DATETIME DEFAULT GETDATE(), 
    CONSTRAINT CHK_ESTADO_PAGO CHECK (ESTADO_PAGO IN ('PENDIENTE', 'CONFIRMADO', 'RECHAZADO', 'ANULADO'))
); 
PRINT 'TABLA PAGO CREADA'; 
GO

-- Crear Tabla Lugar.Paquete_Lugar
IF OBJECT_ID('Lugar.Paquete_Lugar', 'U') IS NOT NULL
BEGIN
    DROP TABLE Lugar.Paquete_Lugar;
    PRINT 'La Tabla Lugar.Paquete_Lugar eliminada';
END
GO

CREATE TABLE Lugar.Paquete_Lugar (
    idpaquete INT  NOT NULL,
    idlugarturistico INT NOT NULL,
    orden_visita INT NOT NULL DEFAULT 1,
    tiempo_visita_horas DECIMAL(5,2) NULL,
    fecha_registro DATETIME NOT NULL DEFAULT GETDATE(),
    CONSTRAINT PK_PAQUETE_LUGAR PRIMARY KEY (idpaquete, idlugarturistico),
    CONSTRAINT FK_PAQLUGAR_PAQUETE FOREIGN KEY (idpaquete) REFERENCES Lugar.Paquete(idpaquete),
    CONSTRAINT FK_PAQLUGAR_LUGAR FOREIGN KEY (idlugarturistico) REFERENCES Lugar.Lugar_turistico(idlugarturistico)
);
PRINT 'TABLA PAQUETE_LUGAR CREADA';
GO
 --Crear tabla Reserva_Habitacion
if OBJECT_ID('Hospedaje.Reserva_Habitacion', 'U') is not null
begin
	Drop Table Hospedaje.Reserva_Habitacion;
	print 'La tabla Hospedaje.Reserva_Habitacion Eliminada'; 
end
go

CREATE TABLE Hospedaje.Reserva_Habitacion(
	idreserva int not null,
	idhabitacion int not null,
	constraint PK_reserva_habitacion primary key (idreserva, idhabitacion),
	constraint FK_reserva_habitacion
	foreign key (idreserva) references Ventas.Reserva(idreserva) ON DELETE CASCADE,
	constraint FK_idhab_reservahabitacion
	foreign key (idhabitacion) references Hospedaje.Habitacion(idhabitacion) ON DELETE CASCADE,
	fecha_checkIN date not null,
	fecha_checkOUT date not null,
	precio_noche decimal (10,2) not null,
	fecha_registro datetime default getdate()
);
print 'Tabla Reserva Habitacion creada';
go

--Crear tabla Paquete_hospedaje
if OBJECT_ID('Lugar.Paquete_Hospedaje', 'U') is not null
begin
	Drop Table Lugar.Paquete_Hospedaje;
	print 'La tabla Lugar.Paquete_Hospedaje Eliminada'; 
end
go

create table Lugar.Paquete_Hospedaje (
	idpaquete int not null,
	idproveedor int not null,
	constraint pk_paquete_hospedaje primary key (idpaquete, idproveedor),
	constraint FK_paquete_paqhospedaje
	foreign key (idpaquete) references Lugar.Paquete(idpaquete) ON DELETE CASCADE,
	constraint FK_proveedor_paqhospedaje
	foreign key (idproveedor) references Compras.Proveedor(idpersona) ON DELETE CASCADE,
	noches int not null,
	precio_noche decimal (10,2) not null,
	fecha_registro datetime default getdate()
);
print 'Tabla Paquete Hospedaje Creado';
go

--Crear tabla Reserva_Transporte
if OBJECT_ID('Transporte.Reserva_Transporte', 'U') is not null
begin
	Drop Table Transporte.Reserva_Transporte;
	print 'La tabla Reserva_Transporte Eliminada'; 
end
go

CREATE TABLE Transporte.Reserva_Transporte (
	idreserva int not null,
	idvehiculo int not null,
	fecha_servicio date not null,
	hora_inicio time not null,
	hora_fin time not null,
	punto_recojo varchar(200) not null,
	punto_destino varchar(200) not null,
	precio decimal (10,2) not null,
	constraint PK_reserva_transporte
	PRIMARY KEY (idreserva, idvehiculo, fecha_servicio),
	constraint FK_reserva_transporte
	foreign key (idreserva) references Ventas.Reserva (idreserva)  ON DELETE CASCADE,
	constraint FK_vehiculo_reserva_transporte
	foreign key (idvehiculo) references Transporte.Vehiculo (idvehiculo) ON DELETE CASCADE
);
print 'Tabla Reserva Transporte Creada';
go



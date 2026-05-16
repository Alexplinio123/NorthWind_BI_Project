USE master;
GO

IF DB_ID('DW_NorthWind_Practica') IS NOT NULL
BEGIN
    ALTER DATABASE DW_NorthWind_Practica SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE DW_NorthWind_Practica;
END
GO

CREATE DATABASE DW_NorthWind_Practica;
GO

USE DW_NorthWind_Practica;
GO

CREATE TABLE dbo.DimFecha (
    FechaKey INT NOT NULL PRIMARY KEY,
    Fecha DATE NOT NULL,
    Anio INT NOT NULL,
    Mes INT NOT NULL,
    NombreMes NVARCHAR(20) NOT NULL,
    Trimestre INT NOT NULL,
    Dia INT NOT NULL,
    DiaSemana INT NOT NULL,
    NombreDiaSemana NVARCHAR(20) NOT NULL
);
GO

CREATE TABLE dbo.DimCliente (
    ClienteKey INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    CustomerID NCHAR(5) NOT NULL,
    NombreEmpresa NVARCHAR(40) NOT NULL,
    NombreContacto NVARCHAR(30) NULL,
    CargoContacto NVARCHAR(30) NULL,
    Ciudad NVARCHAR(15) NULL,
    Region NVARCHAR(15) NULL,
    Pais NVARCHAR(15) NULL,
    CodigoPostal NVARCHAR(10) NULL
);
GO

CREATE TABLE dbo.DimProducto (
    ProductoKey INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    ProductID INT NOT NULL,
    NombreProducto NVARCHAR(40) NOT NULL,
    Categoria NVARCHAR(15) NULL,
    Proveedor NVARCHAR(40) NULL,
    CantidadPorUnidad NVARCHAR(20) NULL,
    PrecioUnitario MONEY NULL,
    Descontinuado BIT NOT NULL
);
GO

CREATE TABLE dbo.DimEmpleado (
    EmpleadoKey INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    EmployeeID INT NOT NULL,
    NombreEmpleado NVARCHAR(60) NOT NULL,
    Cargo NVARCHAR(30) NULL,
    Ciudad NVARCHAR(15) NULL,
    Region NVARCHAR(15) NULL,
    Pais NVARCHAR(15) NULL,
    FechaContratacion DATE NULL
);
GO

CREATE TABLE dbo.DimTransportista (
    TransportistaKey INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    ShipperID INT NOT NULL,
    NombreTransportista NVARCHAR(40) NOT NULL,
    Telefono NVARCHAR(24) NULL
);
GO

CREATE TABLE dbo.FactVentas (
    VentaKey BIGINT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    FechaKey INT NOT NULL,
    ClienteKey INT NOT NULL,
    ProductoKey INT NOT NULL,
    EmpleadoKey INT NOT NULL,
    TransportistaKey INT NULL,
    OrderID INT NOT NULL,
    ProductID INT NOT NULL,
    Cantidad SMALLINT NOT NULL,
    PrecioUnitario MONEY NOT NULL,
    Descuento REAL NOT NULL,
    Flete MONEY NULL,
    ImporteBruto AS (Cantidad * PrecioUnitario) PERSISTED,
    ImporteDescuento AS (Cantidad * PrecioUnitario * Descuento) PERSISTED,
    ImporteNeto AS (Cantidad * PrecioUnitario * (1 - Descuento)) PERSISTED,

    CONSTRAINT FK_FactVentas_DimFecha
        FOREIGN KEY (FechaKey) REFERENCES dbo.DimFecha(FechaKey),

    CONSTRAINT FK_FactVentas_DimCliente
        FOREIGN KEY (ClienteKey) REFERENCES dbo.DimCliente(ClienteKey),

    CONSTRAINT FK_FactVentas_DimProducto
        FOREIGN KEY (ProductoKey) REFERENCES dbo.DimProducto(ProductoKey),

    CONSTRAINT FK_FactVentas_DimEmpleado
        FOREIGN KEY (EmpleadoKey) REFERENCES dbo.DimEmpleado(EmpleadoKey),

    CONSTRAINT FK_FactVentas_DimTransportista
        FOREIGN KEY (TransportistaKey) REFERENCES dbo.DimTransportista(TransportistaKey)
);
GO
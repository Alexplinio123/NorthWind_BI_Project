USE DW_NorthWind_Practica;
GO

INSERT INTO dbo.DimCliente (
    CustomerID,
    NombreEmpresa,
    NombreContacto,
    CargoContacto,
    Ciudad,
    Region,
    Pais,
    CodigoPostal
)
SELECT
    CustomerID,
    CompanyName,
    ContactName,
    ContactTitle,
    City,
    Region,
    Country,
    PostalCode
FROM NorthWind_Practica.dbo.Customers;
GO

INSERT INTO dbo.DimProducto (
    ProductID,
    NombreProducto,
    Categoria,
    Proveedor,
    CantidadPorUnidad,
    PrecioUnitario,
    Descontinuado
)
SELECT
    p.ProductID,
    p.ProductName,
    c.CategoryName,
    s.CompanyName,
    p.QuantityPerUnit,
    p.UnitPrice,
    p.Discontinued
FROM NorthWind_Practica.dbo.Products p
LEFT JOIN NorthWind_Practica.dbo.Categories c
    ON p.CategoryID = c.CategoryID
LEFT JOIN NorthWind_Practica.dbo.Suppliers s
    ON p.SupplierID = s.SupplierID;
GO

INSERT INTO dbo.DimEmpleado (
    EmployeeID,
    NombreEmpleado,
    Cargo,
    Ciudad,
    Region,
    Pais,
    FechaContratacion
)
SELECT
    EmployeeID,
    FirstName + ' ' + LastName AS NombreEmpleado,
    Title,
    City,
    Region,
    Country,
    CAST(HireDate AS DATE)
FROM NorthWind_Practica.dbo.Employees;
GO

INSERT INTO dbo.DimTransportista (
    ShipperID,
    NombreTransportista,
    Telefono
)
SELECT
    ShipperID,
    CompanyName,
    Phone
FROM NorthWind_Practica.dbo.Shippers;
GO

INSERT INTO dbo.DimFecha (
    FechaKey,
    Fecha,
    Anio,
    Mes,
    NombreMes,
    Trimestre,
    Dia,
    DiaSemana,
    NombreDiaSemana
)
SELECT DISTINCT
    CONVERT(INT, CONVERT(CHAR(8), CAST(OrderDate AS DATE), 112)) AS FechaKey,
    CAST(OrderDate AS DATE) AS Fecha,
    YEAR(OrderDate) AS Anio,
    MONTH(OrderDate) AS Mes,
    DATENAME(MONTH, OrderDate) AS NombreMes,
    DATEPART(QUARTER, OrderDate) AS Trimestre,
    DAY(OrderDate) AS Dia,
    DATEPART(WEEKDAY, OrderDate) AS DiaSemana,
    DATENAME(WEEKDAY, OrderDate) AS NombreDiaSemana
FROM NorthWind_Practica.dbo.Orders
WHERE OrderDate IS NOT NULL;
GO
USE DW_NorthWind_Practica;
GO

INSERT INTO dbo.FactVentas (
    FechaKey,
    ClienteKey,
    ProductoKey,
    EmpleadoKey,
    TransportistaKey,
    OrderID,
    ProductID,
    Cantidad,
    PrecioUnitario,
    Descuento,
    Flete
)
SELECT
    CONVERT(INT, CONVERT(CHAR(8), CAST(o.OrderDate AS DATE), 112)) AS FechaKey,
    dc.ClienteKey,
    dp.ProductoKey,
    de.EmpleadoKey,
    dt.TransportistaKey,
    o.OrderID,
    od.ProductID,
    od.Quantity,
    od.UnitPrice,
    od.Discount,
    o.Freight
FROM NorthWind_Practica.dbo.Orders o
INNER JOIN NorthWind_Practica.dbo.OrderDetails od
    ON o.OrderID = od.OrderID
INNER JOIN dbo.DimCliente dc
    ON o.CustomerID COLLATE DATABASE_DEFAULT = dc.CustomerID COLLATE DATABASE_DEFAULT
INNER JOIN dbo.DimProducto dp
    ON od.ProductID = dp.ProductID
INNER JOIN dbo.DimEmpleado de
    ON o.EmployeeID = de.EmployeeID
LEFT JOIN dbo.DimTransportista dt
    ON o.ShipVia = dt.ShipperID
WHERE o.OrderDate IS NOT NULL;
GO
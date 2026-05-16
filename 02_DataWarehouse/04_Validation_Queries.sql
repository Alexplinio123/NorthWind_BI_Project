USE DW_NorthWind_Practica;
GO

SELECT COUNT(*) AS TotalClientes FROM dbo.DimCliente;
SELECT COUNT(*) AS TotalProductos FROM dbo.DimProducto;
SELECT COUNT(*) AS TotalEmpleados FROM dbo.DimEmpleado;
SELECT COUNT(*) AS TotalTransportistas FROM dbo.DimTransportista;
SELECT COUNT(*) AS TotalFechas FROM dbo.DimFecha;
SELECT COUNT(*) AS TotalVentas FROM dbo.FactVentas;
GO

SELECT TOP 20
    f.VentaKey,
    df.Fecha,
    dc.NombreEmpresa AS Cliente,
    dp.NombreProducto AS Producto,
    dp.Categoria,
    de.NombreEmpleado AS Empleado,
    dt.NombreTransportista AS Transportista,
    f.Cantidad,
    f.PrecioUnitario,
    f.Descuento,
    f.ImporteBruto,
    f.ImporteDescuento,
    f.ImporteNeto
FROM dbo.FactVentas f
INNER JOIN dbo.DimFecha df
    ON f.FechaKey = df.FechaKey
INNER JOIN dbo.DimCliente dc
    ON f.ClienteKey = dc.ClienteKey
INNER JOIN dbo.DimProducto dp
    ON f.ProductoKey = dp.ProductoKey
INNER JOIN dbo.DimEmpleado de
    ON f.EmpleadoKey = de.EmpleadoKey
LEFT JOIN dbo.DimTransportista dt
    ON f.TransportistaKey = dt.TransportistaKey;
GO
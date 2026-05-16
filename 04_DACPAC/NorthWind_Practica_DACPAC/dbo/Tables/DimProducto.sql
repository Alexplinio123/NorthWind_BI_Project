CREATE TABLE [dbo].[DimProducto] (
    [ProductoKey]       INT           IDENTITY (1, 1) NOT NULL,
    [ProductID]         INT           NOT NULL,
    [NombreProducto]    NVARCHAR (40) NOT NULL,
    [Categoria]         NVARCHAR (15) NULL,
    [Proveedor]         NVARCHAR (40) NULL,
    [CantidadPorUnidad] NVARCHAR (20) NULL,
    [PrecioUnitario]    MONEY         NULL,
    [Descontinuado]     BIT           NOT NULL,
    PRIMARY KEY CLUSTERED ([ProductoKey] ASC)
);


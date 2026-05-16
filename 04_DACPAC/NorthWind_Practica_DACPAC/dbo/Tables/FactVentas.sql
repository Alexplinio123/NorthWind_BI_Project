CREATE TABLE [dbo].[FactVentas] (
    [VentaKey]         BIGINT   IDENTITY (1, 1) NOT NULL,
    [FechaKey]         INT      NOT NULL,
    [ClienteKey]       INT      NOT NULL,
    [ProductoKey]      INT      NOT NULL,
    [EmpleadoKey]      INT      NOT NULL,
    [TransportistaKey] INT      NULL,
    [OrderID]          INT      NOT NULL,
    [ProductID]        INT      NOT NULL,
    [Cantidad]         SMALLINT NOT NULL,
    [PrecioUnitario]   MONEY    NOT NULL,
    [Descuento]        REAL     NOT NULL,
    [Flete]            MONEY    NULL,
    [ImporteBruto]     AS       ([Cantidad]*[PrecioUnitario]) PERSISTED,
    [ImporteDescuento] AS       (([Cantidad]*[PrecioUnitario])*[Descuento]) PERSISTED,
    [ImporteNeto]      AS       (([Cantidad]*[PrecioUnitario])*((1)-[Descuento])) PERSISTED,
    PRIMARY KEY CLUSTERED ([VentaKey] ASC),
    CONSTRAINT [FK_FactVentas_DimCliente] FOREIGN KEY ([ClienteKey]) REFERENCES [dbo].[DimCliente] ([ClienteKey]),
    CONSTRAINT [FK_FactVentas_DimEmpleado] FOREIGN KEY ([EmpleadoKey]) REFERENCES [dbo].[DimEmpleado] ([EmpleadoKey]),
    CONSTRAINT [FK_FactVentas_DimFecha] FOREIGN KEY ([FechaKey]) REFERENCES [dbo].[DimFecha] ([FechaKey]),
    CONSTRAINT [FK_FactVentas_DimProducto] FOREIGN KEY ([ProductoKey]) REFERENCES [dbo].[DimProducto] ([ProductoKey]),
    CONSTRAINT [FK_FactVentas_DimTransportista] FOREIGN KEY ([TransportistaKey]) REFERENCES [dbo].[DimTransportista] ([TransportistaKey])
);


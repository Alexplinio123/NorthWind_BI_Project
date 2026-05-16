CREATE TABLE [dbo].[DimCliente] (
    [ClienteKey]     INT           IDENTITY (1, 1) NOT NULL,
    [CustomerID]     NCHAR (5)     NOT NULL,
    [NombreEmpresa]  NVARCHAR (40) NOT NULL,
    [NombreContacto] NVARCHAR (30) NULL,
    [CargoContacto]  NVARCHAR (30) NULL,
    [Ciudad]         NVARCHAR (15) NULL,
    [Region]         NVARCHAR (15) NULL,
    [Pais]           NVARCHAR (15) NULL,
    [CodigoPostal]   NVARCHAR (10) NULL,
    PRIMARY KEY CLUSTERED ([ClienteKey] ASC)
);


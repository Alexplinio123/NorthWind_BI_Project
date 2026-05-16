CREATE TABLE [dbo].[DimTransportista] (
    [TransportistaKey]    INT           IDENTITY (1, 1) NOT NULL,
    [ShipperID]           INT           NOT NULL,
    [NombreTransportista] NVARCHAR (40) NOT NULL,
    [Telefono]            NVARCHAR (24) NULL,
    PRIMARY KEY CLUSTERED ([TransportistaKey] ASC)
);


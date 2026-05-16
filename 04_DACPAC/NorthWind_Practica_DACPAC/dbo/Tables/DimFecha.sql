CREATE TABLE [dbo].[DimFecha] (
    [FechaKey]        INT           NOT NULL,
    [Fecha]           DATE          NOT NULL,
    [Anio]            INT           NOT NULL,
    [Mes]             INT           NOT NULL,
    [NombreMes]       NVARCHAR (20) NOT NULL,
    [Trimestre]       INT           NOT NULL,
    [Dia]             INT           NOT NULL,
    [DiaSemana]       INT           NOT NULL,
    [NombreDiaSemana] NVARCHAR (20) NOT NULL,
    PRIMARY KEY CLUSTERED ([FechaKey] ASC)
);


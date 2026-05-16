CREATE TABLE [dbo].[DimEmpleado] (
    [EmpleadoKey]       INT           IDENTITY (1, 1) NOT NULL,
    [EmployeeID]        INT           NOT NULL,
    [NombreEmpleado]    NVARCHAR (60) NOT NULL,
    [Cargo]             NVARCHAR (30) NULL,
    [Ciudad]            NVARCHAR (15) NULL,
    [Region]            NVARCHAR (15) NULL,
    [Pais]              NVARCHAR (15) NULL,
    [FechaContratacion] DATE          NULL,
    PRIMARY KEY CLUSTERED ([EmpleadoKey] ASC)
);


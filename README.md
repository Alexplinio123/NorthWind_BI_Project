# NorthWind SQL Server OLTP - Data Warehouse

Este proyecto implementa una solución de inteligencia de datos basada en SQL Server utilizando la base transaccional NorthWind como origen OLTP y un Data Warehouse diseñado para el análisis de ventas.

## Estructura del proyecto

- `01_OLTP`: scripts y recursos de la base de datos transaccional.
- `02_DataWarehouse`: scripts de creación del Data Warehouse, tablas, dimensiones, hechos, staging y control ETL.
- `03_Diagrams`: diagramas del modelo OLTP y del modelo estrella del Data Warehouse.
- `04_DACPAC`: proyecto DACPAC para despliegue de base de datos.
- `05_SSIS`: proyecto SSIS con paquetes de carga completa e incremental.

## Base OLTP

La base `NorthWind_practica` representa el sistema transaccional de origen. Contiene tablas operativas como clientes, productos, empleados, pedidos, detalle de pedidos y transportistas.

## Data Warehouse

La base `DW_NorthWind_Practica` fue diseñada bajo un modelo estrella para análisis de ventas. Incluye:

- `DimCliente`
- `DimProducto`
- `DimEmpleado`
- `DimTransportista`
- `DimFecha`
- `FactVentas`

## Proceso ETL con SSIS

El proyecto incluye un proceso ETL desarrollado en SQL Server Integration Services.

### Carga completa

El paquete `Package.dtsx` realiza la carga completa del Data Warehouse. Primero limpia las tablas del DW y luego carga dimensiones y hechos en el orden correcto.

### Carga incremental con RowVersion

También se implementó una estrategia incremental basada en `rowversion`. Este enfoque permite detectar registros nuevos o modificados en el OLTP y cargarlos al Data Warehouse sin recargar toda la información.

Paquetes incrementales incluidos:

- `Incremental_DimCliente`
- `Incremental_DimProducto`
- `Incremental_DimEmployee`
- `Incremental_DimShipper`
- `Incremental_FactSales`
- `Master_Incremental_Load`

## Tablas de control y staging

Se creó la tabla `ETL_Control` para almacenar la última versión procesada por cada flujo ETL.

También se crearon tablas staging:

- `stg_DimCliente`
- `stg_DimProducto`
- `stg_DimEmpleado`
- `stg_DimTransportista`
- `stg_FactVentas`

El flujo incremental funciona de la siguiente manera:

1. Obtiene la versión máxima actual de la tabla origen.
2. Limpia la tabla staging.
3. Carga solo registros nuevos o modificados.
4. Sincroniza los datos con la dimensión o tabla de hechos mediante `MERGE`.
5. Actualiza la tabla `ETL_Control`.

## Validaciones

Se validaron los conteos finales del Data Warehouse:

- Clientes: 92
- Productos: 77
- Empleados: 9
- Transportistas: 3
- Fechas: 480
- Ventas: 2155

El total de clientes es 92 debido a la inserción de un cliente de prueba para demostrar la carga incremental.

## Requerimientos de análisis

El Data Warehouse permite responder requerimientos como:

- Rendimiento de ventas.
- Productos con mayor demanda.
- Desempeño de empleados.
- Preferencias de clientes.

## Herramientas utilizadas

- SQL Server
- SQL Server Management Studio
- SQL Server Integration Services
- Visual Studio / SQL Server Data Tools
- GitHub
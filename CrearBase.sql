IF DB_ID('TechnologyPlusDB') IS NULL CREATE DATABASE TechnologyPlusDB;
GO
USE TechnologyPlusDB;
GO
IF OBJECT_ID(N'dbo.Sucursal', N'U') IS NULL
CREATE TABLE dbo.Sucursal (SucursalID int PRIMARY KEY, Nombre nvarchar(80) NOT NULL);
IF OBJECT_ID(N'dbo.Cliente', N'U') IS NULL
CREATE TABLE dbo.Cliente (ClienteID int PRIMARY KEY, Nombre nvarchar(80) NOT NULL, Segmento nvarchar(30) NOT NULL);
IF OBJECT_ID(N'dbo.Empleado', N'U') IS NULL
CREATE TABLE dbo.Empleado (EmpleadoID int PRIMARY KEY, Nombre nvarchar(80) NOT NULL, SucursalID int NOT NULL REFERENCES Sucursal(SucursalID));
IF OBJECT_ID(N'dbo.Categoria', N'U') IS NULL
CREATE TABLE dbo.Categoria (CategoriaID int PRIMARY KEY, Nombre nvarchar(80) NOT NULL);
IF OBJECT_ID(N'dbo.Producto', N'U') IS NULL
CREATE TABLE dbo.Producto (ProductoID int PRIMARY KEY, Nombre nvarchar(80) NOT NULL, CategoriaID int NOT NULL REFERENCES Categoria(CategoriaID), Precio decimal(12,2) CHECK(Precio>0), Costo decimal(12,2) NOT NULL, CHECK(Costo>0 AND Costo<=Precio));
IF OBJECT_ID(N'dbo.Venta', N'U') IS NULL
CREATE TABLE dbo.Venta (VentaID int PRIMARY KEY, Fecha date NOT NULL, ClienteID int NOT NULL REFERENCES Cliente(ClienteID), EmpleadoID int NOT NULL REFERENCES Empleado(EmpleadoID), SucursalID int NOT NULL REFERENCES Sucursal(SucursalID), FechaPrometida date NOT NULL, FechaEntrega date NOT NULL, CHECK(FechaEntrega>=Fecha AND FechaPrometida>=Fecha));
IF OBJECT_ID(N'dbo.DetalleVenta', N'U') IS NULL
CREATE TABLE dbo.DetalleVenta (DetalleID int PRIMARY KEY, VentaID int NOT NULL REFERENCES Venta(VentaID), ProductoID int NOT NULL REFERENCES Producto(ProductoID), Cantidad int CHECK(Cantidad>0), Precio decimal(12,2) NOT NULL CHECK(Precio>0), Costo decimal(12,2) NOT NULL CHECK(Costo>0), Devuelto int NOT NULL, CHECK(Devuelto>=0 AND Devuelto<=Cantidad));
IF OBJECT_ID(N'dbo.Encuesta', N'U') IS NULL
CREATE TABLE dbo.Encuesta (VentaID int PRIMARY KEY REFERENCES Venta(VentaID), Puntuacion int NOT NULL CHECK(Puntuacion BETWEEN 1 AND 5));
IF OBJECT_ID(N'dbo.Capacitacion', N'U') IS NULL
CREATE TABLE dbo.Capacitacion (CapacitacionID int PRIMARY KEY, EmpleadoID int NOT NULL REFERENCES Empleado(EmpleadoID), Fecha date NOT NULL, Horas int NOT NULL CHECK(Horas>0));

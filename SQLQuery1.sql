create database TIENDA_ZAPATOS_PISADAS
use TIENDA_ZAPATOS_PISADAS
use master
drop database TIENDAS_ZAPATOS_PISADAS
-- Tabla Cliente
CREATE TABLE Cliente (
    id_cliente INT PRIMARY KEY,
    paterno VARCHAR(25) NOT NULL,
    materno VARCHAR(25) NOT NULL,
    nombre VARCHAR(50) NOT NULL,
    telefono VARCHAR(20)
);
-- Tipo empleado
CREATE TABLE Tipo_Empleado (
    id_tipo_empleado INT  PRIMARY KEY,
    descripcion VARCHAR(100),
    nombre VARCHAR(50) NOT NULL,
    salario DECIMAL(10,2)
);

CREATE TABLE Empleado (
    id_empleado INT PRIMARY KEY,
    fecha_contratacion DATE NOT NULL,
    nombre VARCHAR(50) NOT NULL,
    materno VARCHAR(25),
    paterno VARCHAR(25),
    turno VARCHAR(20),
    id_tipo_empleado INT NOT NULL,
    FOREIGN KEY (id_tipo_empleado) REFERENCES Tipo_Empleado(id_tipo_empleado)
);

CREATE TABLE Venta (
    id_venta INT PRIMARY KEY,
    fecha_venta DATE,
    total_venta DECIMAL(10,2) NOT NULL,
    id_cliente INT NOT NULL,
    id_empleado INT NOT NULL,
    FOREIGN KEY (id_cliente) REFERENCES Cliente(id_cliente),
    FOREIGN KEY (id_empleado) REFERENCES Empleado(id_empleado)
);

-- Tabla Ubicacion
CREATE TABLE Ubicacion (
    id_ubicacion INT  PRIMARY KEY,
    direccion VARCHAR(150) NOT NULL,
	Latitud varchar(50),
	longitud varchar(50)
);
-- Tabla Repartidor
CREATE TABLE Repartidor (
    id_repartidor INT  PRIMARY KEY,
    paterno VARCHAR(25) NOT NULL,
    materno VARCHAR(25) NOT NULL,
    nombre VARCHAR(50) NOT NULL,
    telefono VARCHAR(20)
);

CREATE TABLE Vehiculo (
    id_vehiculo INT PRIMARY KEY,
    caracteristicas TEXT,
    placa VARCHAR(20) UNIQUE NOT NULL,
    tipo VARCHAR(30) NOT NULL,
    id_repartidor INT,
    FOREIGN KEY (id_repartidor) REFERENCES Repartidor(id_repartidor)
);

CREATE TABLE Pedido (
    id_pedido INT PRIMARY KEY,
    estado BIT,
    fecha_entrega DATE,
    fecha_pedido DATE,
    monto_total DECIMAL(10,2),
    id_cliente INT NOT NULL,
    id_repartidor INT,
    id_ubicacion INT,
    FOREIGN KEY (id_cliente) REFERENCES Cliente(id_cliente),
    FOREIGN KEY (id_repartidor) REFERENCES Repartidor(id_repartidor),
    FOREIGN KEY (id_ubicacion) REFERENCES Ubicacion(id_ubicacion)
);
-- Tabla Proveedor
CREATE TABLE Proveedor (
    id_proveedor INT PRIMARY KEY,
    direccion VARCHAR(150),
    email VARCHAR(100),
    nombre VARCHAR(100) NOT NULL,
    telefono VARCHAR(20)
);

CREATE TABLE Compra (
    id_compra INT PRIMARY KEY,
    fecha_compra DATE,
    total_compra DECIMAL(10,2) NOT NULL,
    id_proveedor INT NOT NULL,
    id_empleado INT NOT NULL,
    FOREIGN KEY (id_proveedor) REFERENCES Proveedor(id_proveedor),
    FOREIGN KEY (id_empleado) REFERENCES Empleado(id_empleado)
);


CREATE TABLE Categoria (
    id_categoria INT PRIMARY KEY,
    descripcion VARCHAR(100) NOT NULL,
    nombre VARCHAR(50) NOT NULL
);

-- Tabla Modelo
CREATE TABLE Modelo (
    id_modelo INT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL
);
-- Tabla Marca
CREATE TABLE Marca (
    id_marca INT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL
);

-- Tabla MarcaModelo (tabla intermedia)
CREATE TABLE MarcaModelo (
    id_marca INT NOT NULL,
    id_modelo INT NOT NULL,
    PRIMARY KEY (id_marca, id_modelo),
    FOREIGN KEY (id_marca) REFERENCES Marca(id_marca),
    FOREIGN KEY (id_modelo) REFERENCES Modelo(id_modelo)
);
-- Tabla Producto (CORREGIDA)
delete from calzado
select * from Cliente
drop table Calzado
CREATE TABLE Calzado (
    id_calzado INT PRIMARY KEY,
	nombre varchar(100) NOT NULL,
    color VARCHAR(30) NOT NULL,
    talla VARCHAR(10) NOT NULL,
    id_categoria INT NOT NULL,
    id_marca INT NOT NULL,
    id_modelo INT NOT NULL,
    precio DECIMAL (10,2) NOT NULL,
    FOREIGN KEY (id_categoria) REFERENCES Categoria(id_categoria),
    FOREIGN KEY (id_marca, id_modelo) REFERENCES MarcaModelo(id_marca, id_modelo)
);
-- Tabla Precio
CREATE TABLE Precio (
    id_precio INT PRIMARY KEY,
    fecha DATE NOT NULL,
    precio DECIMAL(10,2) NOT NULL,
    id_calzado INT NOT NULL,
    FOREIGN KEY (id_calzado) REFERENCES Calzado(id_calzado)
);

-- Tabla Almacen
CREATE TABLE Almacen (
    id_almacen INT PRIMARY KEY,
    capacidad INT NOT NULL,
    ubicacion VARCHAR(100) NOT NULL,
    sucursal VARCHAR(50),
);

-- Tabla Producto_Almacen (Relación muchos a muchos)
CREATE TABLE Producto_Almacen (
    id_calzado INT NOT NULL,
    id_almacen INT NOT NULL,
    stock INT,
    PRIMARY KEY (id_calzado, id_almacen),
    FOREIGN KEY (id_calzado) REFERENCES Calzado(id_calzado),
    FOREIGN KEY (id_almacen) REFERENCES Almacen(id_almacen)
);

CREATE TABLE Detalle_De_Compra (
    cantidad INT NOT NULL,
    monto_de_compra DECIMAL(10,2) NOT NULL,
    id_compra INT NOT NULL,
    id_calzado INT NOT NULL,
    id_almacen INT NOT NULL,
	PRIMARY KEY (id_compra,id_calzado,id_almacen),
    FOREIGN KEY (id_compra) REFERENCES Compra(id_compra),
    FOREIGN KEY (id_calzado, id_almacen) REFERENCES Producto_Almacen(id_calzado, id_almacen)
);

CREATE TABLE Detalle_De_Pedido (
    cantidad INT NOT NULL,
    monto_de_pedido DECIMAL(5,2) NOT NULL,
    id_pedido INT NOT NULL,
    id_calzado INT NOT NULL,
    id_almacen INT NOT NULL,
    PRIMARY KEY (id_pedido, id_calzado, id_almacen),
    FOREIGN KEY (id_pedido) REFERENCES Pedido(id_pedido),
    FOREIGN KEY (id_calzado, id_almacen) REFERENCES Producto_Almacen(id_calzado, id_almacen)
);

CREATE TABLE Detalle_De_Venta (
    cantidad INT NOT NULL,
    Monto_de_Venta DECIMAL(5,2) NOT NULL,
    id_venta INT NOT NULL,
    id_calzado INT NOT NULL,
    id_almacen INT NOT NULL,
    PRIMARY KEY (id_venta, id_calzado, id_almacen),
    FOREIGN KEY (id_venta) REFERENCES Venta(id_venta),
    FOREIGN KEY (id_calzado, id_almacen) REFERENCES Producto_Almacen(id_calzado, id_almacen)
);
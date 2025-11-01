-- Crear base de datos si no existe
CREATE DATABASE IF NOT EXISTS restaurante;
USE restaurante;
-- Tabla de usuarios
CREATE TABLE Usuarios (
    IdUsuario INT AUTO_INCREMENT PRIMARY KEY,
    Nombre VARCHAR(100),
    Correo VARCHAR(255),
    Contrasena VARCHAR(255),
    Rol VARCHAR(50) -- administrador, cliente, mesero, etc.
);
select * from Usuarios;
-- Insertar usuarios
INSERT INTO Usuarios (Nombre, Correo, Contrasena, Rol) VALUES
('admin', 'admin@restaurante.com', '000', 'administrador'),
('empleadoX', 'empleado@restaurante.com', '000', 'empleado');

-- Tabla de platos
CREATE TABLE Platos (
    IdPlato INT AUTO_INCREMENT PRIMARY KEY,
    Nombre VARCHAR(100),
    Descripcion TEXT,
    Precio DECIMAL(10,2),
    Imagen VARCHAR(255)
);

select * from Platos;

-- Insertar platos
INSERT INTO Platos (Nombre, Descripcion, Precio, Imagen) VALUES
('Lomo Saltado', 'Carne salteada con papas y arroz.', 25.00, 'lomo.jpg'),
('Ceviche', 'Pescado marinado con limón y cebolla.', 22.00, 'ceviche.jpg'),
('Aji de Gallina', 'Pollo deshilachado con salsa de ají amarillo.', 20.00, 'aji.jpg'),
('Pollo a la Brasa', 'Clásico pollo sazonado, cocido al carbón, acompañado de papas fritas.', 28.00, 'pollo_brasa.jpg'),
('Tacu Tacu con Lomo', 'Mezcla de arroz y frejoles fritos, servido con lomo saltado.', 30.00, 'tacu_lomo.jpg'),
('Anticuchos', 'Brochetas de corazón de res marinadas y asadas, con papa y ají.', 18.00, 'anticuchos.jpg'),
('Causa Limeña', 'Capas de puré de papa amarilla con pollo y palta.', 16.00, 'causa.jpg'),
('Rocoto Relleno', 'Ají rocoto relleno de carne y especias, acompañado de pastel de papa.', 24.00, 'rocoto.jpg'),
('Arroz con Mariscos', 'Arroz sazonado con mariscos al estilo criollo.', 26.00, 'arroz_mariscos.jpg');

-- Tabla de pedidos
CREATE TABLE Pedidos (
    IdPedido INT AUTO_INCREMENT PRIMARY KEY,
    IdUsuario INT,
    Fecha DATETIME DEFAULT CURRENT_TIMESTAMP,
    Estado VARCHAR(50),
    FOREIGN KEY (IdUsuario) REFERENCES Usuarios(IdUsuario)
);


-- Detalle del pedido
CREATE TABLE DetallePedido (
    IdDetalle INT AUTO_INCREMENT PRIMARY KEY,
    IdPedido INT,
    IdPlato INT,
    Cantidad INT,
    PrecioUnitario DECIMAL(10,2),
    FOREIGN KEY (IdPedido) REFERENCES Pedidos(IdPedido) ON DELETE CASCADE,
    FOREIGN KEY (IdPlato) REFERENCES Platos(IdPlato)
);


DELETE FROM Pedidos WHERE IdPedido = 1;


-- Tabla de reservas
CREATE TABLE Reservas (
    IdReserva INT AUTO_INCREMENT PRIMARY KEY,
    IdUsuario INT,
    FechaReserva DATETIME,
    CantidadPersonas INT,
    Comentario VARCHAR(255),
    FOREIGN KEY (IdUsuario) REFERENCES Usuarios(IdUsuario)
);
select * from Reservas;

-- Crear base de datos
CREATE DATABASE IF NOT EXISTS nova_market;
USE nova_market;

-- Tabla de usuarios
CREATE TABLE usuarios (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    telefono VARCHAR(20),
    direccion TEXT,
    ciudad VARCHAR(100),
    municipio VARCHAR(100),
    codigo_postal VARCHAR(10),
    tipo ENUM('cliente', 'vendedor', 'admin') DEFAULT 'cliente',
    fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    activo BOOLEAN DEFAULT TRUE
);

-- Tabla de productos
CREATE TABLE productos (
    id INT PRIMARY KEY AUTO_INCREMENT,
    vendedor_id INT,
    nombre VARCHAR(100) NOT NULL,
    descripcion TEXT,
    precio DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL,
    categoria ENUM('electronica', 'ropa', 'hogar', 'deportes', 'libros', 'juguetes', 'otros') NOT NULL,
    subcategoria VARCHAR(100),
    imagen VARCHAR(255),
    oferta BOOLEAN DEFAULT FALSE,
    descuento DECIMAL(5,2) DEFAULT 0,
    marca VARCHAR(50),
    modelo VARCHAR(50),
    especificaciones TEXT,
    activo BOOLEAN DEFAULT TRUE,
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (vendedor_id) REFERENCES usuarios(id)
);

-- Tabla de favoritos
CREATE TABLE favoritos (
    id INT PRIMARY KEY AUTO_INCREMENT,
    usuario_id INT,
    producto_id INT,
    fecha_agregado TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id),
    FOREIGN KEY (producto_id) REFERENCES productos(id),
    UNIQUE KEY unique_favorito (usuario_id, producto_id)
);

-- Tabla de pedidos
CREATE TABLE pedidos (
    id INT PRIMARY KEY AUTO_INCREMENT,
    usuario_id INT,
    numero_pedido VARCHAR(20) UNIQUE NOT NULL,
    total DECIMAL(10,2) NOT NULL,
    estado ENUM('pendiente', 'confirmado', 'preparando', 'enviado', 'entregado', 'cancelado') DEFAULT 'pendiente',
    guia_envio VARCHAR(100),
    empresa_envio VARCHAR(100),
    fecha_estimada_entrega DATE,
    fecha_pedido TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    fecha_envio TIMESTAMP NULL,
    fecha_entrega TIMESTAMP NULL,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id)
);

-- Tabla de detalles de pedido
CREATE TABLE detalle_pedido (
    id INT PRIMARY KEY AUTO_INCREMENT,
    pedido_id INT,
    producto_id INT,
    cantidad INT NOT NULL,
    precio_unitario DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (pedido_id) REFERENCES pedidos(id),
    FOREIGN KEY (producto_id) REFERENCES productos(id)
);

-- Tabla de direcciones de envío
CREATE TABLE direcciones_envio (
    id INT PRIMARY KEY AUTO_INCREMENT,
    usuario_id INT,
    nombre_completo VARCHAR(200) NOT NULL,
    telefono VARCHAR(20) NOT NULL,
    direccion TEXT NOT NULL,
    ciudad VARCHAR(100) NOT NULL,
    municipio VARCHAR(100) NOT NULL,
    codigo_postal VARCHAR(10) NOT NULL,
    referencias TEXT,
    principal BOOLEAN DEFAULT FALSE,
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id)
);

-- Tabla de mensajes/notificaciones
CREATE TABLE mensajes (
    id INT PRIMARY KEY AUTO_INCREMENT,
    usuario_id INT,
    titulo VARCHAR(200) NOT NULL,
    mensaje TEXT NOT NULL,
    tipo ENUM('pedido', 'promocion', 'sistema', 'general') DEFAULT 'general',
    leido BOOLEAN DEFAULT FALSE,
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id)
);

-- Tabla de métodos de pago
CREATE TABLE metodos_pago (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(50) NOT NULL,
    descripcion TEXT,
    activo BOOLEAN DEFAULT TRUE
);

-- Insertar datos iniciales
INSERT INTO usuarios (nombre, apellido, email, password, tipo) VALUES 
('Admin', 'Nova', 'admin@novamarket.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'admin'),
('Vendedor', 'Demo', 'vendedor@novamarket.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'vendedor');

INSERT INTO metodos_pago (nombre, descripcion) VALUES
('Tarjeta de Crédito', 'Pago con tarjeta de crédito'),
('PayPal', 'Pago a través de PayPal'),
('Transferencia Bancaria', 'Transferencia bancaria'),
('Efectivo', 'Pago en efectivo contra entrega');

-- Insertar productos de tecnología
INSERT INTO productos (vendedor_id, nombre, descripcion, precio, stock, categoria, subcategoria, imagen, oferta, descuento, marca, modelo, especificaciones) VALUES
(2, 'iPhone 15 Pro Max', 'iPhone 15 Pro Max con chip A17 Pro y cámara de 48MP', 1299.99, 25, 'electronica', 'smartphones', 'https://images.unsplash.com/photo-1592750475338-74b7b21085ab?w=400', true, 10, 'Apple', 'iPhone 15 Pro Max', 'Pantalla 6.7", 256GB, Titanio'),
(2, 'Samsung Galaxy S24 Ultra', 'Teléfono Android flagship con S-Pen integrado', 1199.99, 30, 'electronica', 'smartphones', 'https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?w=400', false, 0, 'Samsung', 'Galaxy S24 Ultra', 'Pantalla 6.8", 512GB, S-Pen'),
(2, 'MacBook Pro 16" M3', 'Laptop profesional con chip M3 Pro para creativos', 2499.99, 15, 'electronica', 'laptops', 'https://images.unsplash.com/photo-1541807084-5c52b6b3adef?w=400', false, 0, 'Apple', 'MacBook Pro 16"', 'Chip M3 Pro, 18GB RAM, 1TB SSD'),
(2, 'Dell XPS 15', 'Laptop premium para trabajo y gaming', 1799.99, 20, 'electronica', 'laptops', 'https://images.unsplash.com/photo-1496181133206-80ce9b88a853?w=400', true, 15, 'Dell', 'XPS 15', 'Intel i9, RTX 4060, 32GB RAM'),
(2, 'iPad Air 5ta Gen', 'Tablet versátil con chip M1', 749.99, 40, 'electronica', 'tablets', 'https://images.unsplash.com/photo-1544244015-0df4b3ffc6b0?w=400', true, 12, 'Apple', 'iPad Air', 'Chip M1, 64GB, Compatible Apple Pencil'),
(2, 'Samsung Galaxy Tab S9', 'Tablet Android premium para productividad', 899.99, 25, 'electronica', 'tablets', 'https://images.unsplash.com/photo-1561154464-82e9adf32764?w=400', false, 0, 'Samsung', 'Galaxy Tab S9', 'SNAPDRAGON 8 GEN 2, 256GB'),
(2, 'PlayStation 5', 'Consola de última generación con 4K 120fps', 499.99, 35, 'electronica', 'consolas', 'https://images.unsplash.com/photo-1606813907291-d86efa9b94db?w=400', false, 0, 'Sony', 'PlayStation 5', '825GB SSD, Ray Tracing, 4K'),
(2, 'Xbox Series X', 'Consola más poderosa de Microsoft', 479.99, 30, 'electronica', 'consolas', 'https://images.unsplash.com/photo-1621259182978-fbf93132d53d?w=400', true, 8, 'Microsoft', 'Xbox Series X', '1TB SSD, 4K 120fps, Game Pass'),
(2, 'Nintendo Switch OLED', 'Consola híbrida para gaming en cualquier lugar', 349.99, 50, 'electronica', 'consolas', 'https://images.unsplash.com/photo-1556009114-f68c14d8ed48?w=400', false, 0, 'Nintendo', 'Switch OLED', 'Pantalla OLED 7", 64GB'),
(2, 'Apple Watch Series 9', 'Smartwatch avanzado con monitor de salud', 399.99, 60, 'electronica', 'wearables', 'https://images.unsplash.com/photo-1579586337278-3f4364269b5a?w=400', true, 5, 'Apple', 'Watch Series 9', 'GPS, 45mm, Aluminio'),
(2, 'Samsung Galaxy Watch 6', 'Smartwatch Android con ECG y presión arterial', 329.99, 45, 'electronica', 'wearables', 'https://images.unsplash.com/photo-1551816230-ef5deaed4a26?w=400', false, 0, 'Samsung', 'Galaxy Watch 6', '44mm, LTE, Health Monitoring'),
(2, 'AirPods Pro 2da Gen', 'Audífonos inalámbricos con cancelación activa', 249.99, 80, 'electronica', 'audio', 'https://images.unsplash.com/photo-1600294037681-c80b4cb5b434?w=400', true, 10, 'Apple', 'AirPods Pro', 'Cancelación Activa, Estuche MagSafe'),
(2, 'Sony WH-1000XM5', 'Audífonos over-ear con mejor cancelación de ruido', 399.99, 25, 'electronica', 'audio', 'https://images.unsplash.com/photo-1583394838336-acd977736f90?w=400', false, 0, 'Sony', 'WH-1000XM5', '30h batería, 8 mics, HD Noise Canceling'),
(2, 'Bose QuietComfort Ultra', 'Audífonos premium con sonido envolvente', 429.99, 20, 'electronica', 'audio', 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=400', true, 7, 'Bose', 'QuietComfort Ultra', 'Immersion Audio, 24h batería'),
(2, 'Canon EOS R5', 'Cámara mirrorless profesional 45MP', 3899.99, 10, 'electronica', 'camaras', 'https://images.unsplash.com/photo-1502920917128-1aa500764cbd?w=400', false, 0, 'Canon', 'EOS R5', '45MP, 8K Video, IBIS'),
(2, 'Sony A7 IV', 'Cámara full-frame para fotógrafos y videógrafos', 2499.99, 15, 'electronica', 'camaras', 'https://images.unsplash.com/photo-1516035069371-29a1b244cc32?w=400', true, 12, 'Sony', 'A7 IV', '33MP, 4K 60p, Real-time Tracking'),
(2, 'DJI Mavic 3 Pro', 'Dron profesional con triple cámara Hasselblad', 2199.99, 8, 'electronica', 'drones', 'https://images.unsplash.com/photo-1473968512647-3e447244af8f?w=400', false, 0, 'DJI', 'Mavic 3 Pro', '4/3 CMOS, 43min vuelo, Omnidirectional Sensing'),
(2, 'Apple Mac Studio', 'Computadora de escritorio para creativos profesionales', 1999.99, 12, 'electronica', 'computadoras', 'https://images.unsplash.com/photo-1593640408182-31c70c8268f5?w=400', true, 8, 'Apple', 'Mac Studio', 'Chip M2 Max, 32GB, 512GB SSD'),
(2, 'Monitor Samsung Odyssey G9', 'Monitor curvo super ultra-wide 49"', 1299.99, 18, 'electronica', 'monitores', 'https://images.unsplash.com/photo-1527443224154-c4a3942d3acf?w=400', false, 0, 'Samsung', 'Odyssey G9', '49" 5120x1440, 240Hz, QLED'),
(2, 'Teclado Mecánico Logitech', 'Teclado gaming mecánico RGB', 149.99, 100, 'electronica', 'accesorios', 'https://images.unsplash.com/photo-1541140532154-b024d705b90a?w=400', true, 20, 'Logitech', 'G Pro X', 'Switches GX Blue, RGB LIGHTSYNC');
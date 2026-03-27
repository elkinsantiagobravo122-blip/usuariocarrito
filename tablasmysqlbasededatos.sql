-- 1. Crear la base de datos (puedes cambiar el nombre si quieres)
CREATE DATABASE proyecto_web;

-- 2. Seleccionar la base de datos para usarla
USE proyecto_web;

-- 3. Crear la tabla de Usuarios
CREATE TABLE usuarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    correo VARCHAR(100) UNIQUE NOT NULL,
    contrasena VARCHAR(100) NOT NULL
);

-- 4. Crear la tabla de Carrito (relacionada con el usuario)
CREATE TABLE carrito (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT,
    total DECIMAL(10,2) DEFAULT 0.00,
    estado VARCHAR(20) DEFAULT 'ACTIVO',
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id)
);
-- Crear base de datos si no existe
CREATE DATABASE IF NOT EXISTS laravel_vue_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- Crear usuario si no existe
CREATE USER IF NOT EXISTS 'laravel_user'@'%' IDENTIFIED BY 'laravel_password';

-- Otorgar permisos
GRANT ALL PRIVILEGES ON laravel_vue_db.* TO 'laravel_user'@'%';

-- Aplicar cambios
FLUSH PRIVILEGES;

# Laravel Vue Starter - Configuración Docker

Este proyecto está configurado para ejecutarse con Docker usando las mejores prácticas.

## 🚀 Inicio Rápido

### Opción 1: Script Automático (Recomendado)
```bash
./docker-start.sh
```

### Opción 2: Comandos Manuales
```bash
# 1. Crear archivo .env
cp .env.example .env

# 2. Construir y levantar contenedores
docker-compose up --build -d

# 3. Generar clave de aplicación
docker-compose exec app php artisan key:generate

# 4. Ejecutar migraciones
docker-compose exec app php artisan migrate

# 5. Ejecutar seeders
docker-compose exec app php artisan db:seed

# 6. Instalar dependencias de Node.js
docker-compose exec node npm install

# 7. Compilar assets
docker-compose exec node npm run build
```

## 🐳 Servicios Incluidos

- **app**: Aplicación Laravel con PHP 8.2-FPM
- **nginx**: Servidor web Nginx
- **mysql**: Base de datos MySQL 8.0
- **redis**: Cache y sesiones Redis
- **node**: Compilación de assets Vue.js
- **phpmyadmin**: Interfaz web para administrar MySQL

## 🌐 Puertos

- **Aplicación**: http://localhost:8000
- **phpMyAdmin**: http://localhost:8080
- **MySQL**: localhost:3306
- **Redis**: localhost:6379

## 📋 Comandos Útiles

### Gestión de Contenedores
```bash
# Ver logs en tiempo real
docker-compose logs -f

# Ver logs de un servicio específico
docker-compose logs -f app

# Detener todos los contenedores
docker-compose down

# Detener y eliminar volúmenes
docker-compose down -v

# Reconstruir contenedores
docker-compose up --build
```

### Comandos de Laravel
```bash
# Acceder al contenedor de la aplicación
docker-compose exec app bash

# Ejecutar comandos de Artisan
docker-compose exec app php artisan migrate
docker-compose exec app php artisan tinker
docker-compose exec app php artisan queue:work

# Ver logs de Laravel
docker-compose exec app tail -f storage/logs/laravel.log
```

### Comandos de Node.js
```bash
# Acceder al contenedor de Node.js
docker-compose exec node sh

# Instalar dependencias
docker-compose exec node npm install

# Compilar para desarrollo
docker-compose exec node npm run watch

# Compilar para producción
docker-compose exec node npm run build
```

## 🔧 Configuración

### Variables de Entorno
El archivo `.env` se genera automáticamente con la configuración correcta para Docker.

### Base de Datos
- **Host**: mysql
- **Puerto**: 3306
- **Base de datos**: laravel_vue_db
- **Usuario**: laravel_user
- **Contraseña**: laravel_password

### phpMyAdmin
- **URL**: http://localhost:8080
- **Usuario**: laravel_user
- **Contraseña**: laravel_password
- **Usuario root**: root
- **Contraseña root**: root_password

### Redis
- **Host**: redis
- **Puerto**: 6379

## 🛠️ Desarrollo

### Hot Reload para Vue.js
Para desarrollo con hot reload, ejecuta:
```bash
docker-compose exec node npm run watch
```

### Debugging
Para habilitar el debugging de Laravel, asegúrate de que `APP_DEBUG=true` en tu archivo `.env`.

## 📁 Estructura de Archivos Docker

```
docker/
├── nginx/
│   └── conf.d/
│       └── app.conf          # Configuración de Nginx
├── php/
│   └── local.ini             # Configuración de PHP
└── mysql/
    └── init/
        └── 01-init.sql       # Script de inicialización de MySQL
```

## 🚨 Solución de Problemas

### Puerto 8000 ya en uso
```bash
# Cambiar puerto en docker-compose.yml
ports:
  - "8001:80"  # Cambiar 8000 por 8001
```

### Puerto 8080 (phpMyAdmin) ya en uso
```bash
# Cambiar puerto de phpMyAdmin en docker-compose.yml
ports:
  - "8081:80"  # Cambiar 8080 por 8081
```

### Error de permisos en storage
```bash
docker-compose exec app chmod -R 755 storage
docker-compose exec app chmod -R 755 bootstrap/cache
```

### Error "Argh! Network Error" en login
```bash
# Verificar que APP_URL esté configurada correctamente
docker-compose exec app cat .env | grep APP_URL

# Si no es http://localhost:8000, corregir:
docker-compose exec app sed -i 's|APP_URL=http://localhost|APP_URL=http://localhost:8000|' .env

# Limpiar caché y reiniciar
docker-compose exec app php artisan config:clear
docker-compose restart app
```

### Reconstruir completamente
```bash
docker-compose down -v
docker system prune -f
docker-compose up --build
```

## 🔐 Autenticación

### Credenciales de prueba
- **Email**: luke@jedi.com
- **Contraseña**: 123123

### Endpoints de autenticación
- **Login**: `POST /login`
- **Logout**: `POST /logout`
- **Registro**: `POST /register`

### Ejemplo de uso con cURL
```bash
# Login
curl -X POST http://localhost:8000/login \
  -H "Content-Type: application/json" \
  -H "X-Requested-With: XMLHttpRequest" \
  -d '{"email": "luke@jedi.com", "password": "123123"}'

# Logout (requiere autenticación)
curl -X POST http://localhost:8000/logout \
  -H "Content-Type: application/json" \
  -H "X-Requested-With: XMLHttpRequest" \
  -b cookies.txt
```

## 📚 Recursos Adicionales

- [Documentación de Docker Compose](https://docs.docker.com/compose/)
- [Laravel Docker Best Practices](https://laravel.com/docs/10.x/sail)
- [Vue.js con Docker](https://vuejs.org/guide/scaling-up/deployment.html)

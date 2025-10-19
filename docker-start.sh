#!/bin/bash

# Script para iniciar el proyecto Laravel Vue Starter con Docker

echo "🚀 Iniciando Laravel Vue Starter con Docker..."

# Verificar si Docker está ejecutándose
if ! docker info > /dev/null 2>&1; then
    echo "❌ Docker no está ejecutándose. Por favor, inicia Docker Desktop."
    exit 1
fi

# Crear archivo .env si no existe
if [ ! -f .env ]; then
    echo "📝 Creando archivo .env..."
    cat > .env << EOF
APP_NAME="Laravel Vue Starter"
APP_ENV=local
APP_KEY=
APP_DEBUG=true
APP_URL=http://localhost:8000

LOG_CHANNEL=stack
LOG_DEPRECATIONS_CHANNEL=null
LOG_LEVEL=debug

DB_CONNECTION=mysql
DB_HOST=mysql
DB_PORT=3306
DB_DATABASE=laravel_vue_db
DB_USERNAME=laravel_user
DB_PASSWORD=laravel_password

BROADCAST_DRIVER=log
CACHE_DRIVER=redis
FILESYSTEM_DISK=local
QUEUE_CONNECTION=redis
SESSION_DRIVER=redis
SESSION_LIFETIME=120

MEMCACHED_HOST=127.0.0.1

REDIS_HOST=redis
REDIS_PASSWORD=null
REDIS_PORT=6379

MAIL_MAILER=smtp
MAIL_HOST=mailpit
MAIL_PORT=1025
MAIL_USERNAME=null
MAIL_PASSWORD=null
MAIL_ENCRYPTION=null
MAIL_FROM_ADDRESS="hello@example.com"
MAIL_FROM_NAME="\${APP_NAME}"

AWS_ACCESS_KEY_ID=
AWS_SECRET_ACCESS_KEY=
AWS_DEFAULT_REGION=us-east-1
AWS_BUCKET=
AWS_USE_PATH_STYLE_ENDPOINT=false

PUSHER_APP_ID=
PUSHER_APP_KEY=
PUSHER_APP_SECRET=
PUSHER_HOST=
PUSHER_PORT=443
PUSHER_SCHEME=https
PUSHER_APP_CLUSTER=mt1

VITE_APP_NAME="\${APP_NAME}"
VITE_PUSHER_APP_KEY="\${PUSHER_APP_KEY}"
VITE_PUSHER_HOST="\${PUSHER_HOST}"
VITE_PUSHER_PORT="\${PUSHER_PORT}"
VITE_PUSHER_SCHEME="\${PUSHER_SCHEME}"
VITE_PUSHER_APP_CLUSTER="\${PUSHER_APP_CLUSTER}"

# Sanctum
SANCTUM_STATEFUL_DOMAINS=localhost:8000
SESSION_DOMAIN=localhost
EOF
fi

# Construir y levantar los contenedores
echo "🔨 Construyendo contenedores..."
docker-compose build

echo "🚀 Levantando contenedores..."
docker-compose up -d

# Esperar a que MySQL esté listo
echo "⏳ Esperando a que MySQL esté listo..."
sleep 10

# Ejecutar comandos de Laravel dentro del contenedor
echo "🔑 Generando clave de aplicación..."
docker-compose exec app php artisan key:generate

echo "🗄️ Ejecutando migraciones..."
docker-compose exec app php artisan migrate

echo "🌱 Ejecutando seeders..."
docker-compose exec app php artisan db:seed

echo "📦 Instalando dependencias de Node.js..."
docker-compose exec node npm install

echo "🎨 Compilando assets..."
docker-compose exec node npm run build

echo "✅ ¡Proyecto iniciado exitosamente!"
echo ""
echo "🌐 Aplicación disponible en: http://localhost:8000"
echo "🗄️ phpMyAdmin disponible en: http://localhost:8080"
echo "🗄️ MySQL disponible en: localhost:3306"
echo "🔴 Redis disponible en: localhost:6379"
echo ""
echo "📋 Comandos útiles:"
echo "  - Ver logs: docker-compose logs -f"
echo "  - Detener: docker-compose down"
echo "  - Reconstruir: docker-compose up --build"
echo "  - Acceder al contenedor: docker-compose exec app bash"

#!/bin/bash

APP_CONTAINER="laravel_app_with_postgres"
NODE_CONTAINER="node_app_with_postgres"
PROJECT_ROOT="src"
VITE_CONFIG="$PROJECT_ROOT/vite.config.js"
ENV_LARAVEL="$PROJECT_ROOT/.env"

# --- ADDITIONAL: Load variables from root .env ---
# Go up 2 levels from sh/dev/ to project root
ROOT_ENV=".env"

if [ -f "$ROOT_ENV" ]; then
    echo "📖 Reading configuration from root .env..."
    # Extract values by key, remove whitespace and carriage returns (Windows compatibility)
    _DB_CONNECTION=$(grep "^DB_CONNECTION=" "$ROOT_ENV" | cut -d'=' -f2- | tr -d '\r')
    _DB_HOST=$(grep "^DB_HOST=" "$ROOT_ENV" | cut -d'=' -f2- | tr -d '\r')
    _DB_PORT=$(grep "^DB_PORT=" "$ROOT_ENV" | cut -d'=' -f2- | tr -d '\r')
    _DB_DATABASE=$(grep "^POSTGRES_DB=" "$ROOT_ENV" | cut -d'=' -f2- | tr -d '\r') # Map POSTGRES_DB to DB_DATABASE
    _DB_USERNAME=$(grep "^POSTGRES_USER=" "$ROOT_ENV" | cut -d'=' -f2- | tr -d '\r') # Map DB_USER to DB_USERNAME
    _DB_PASSWORD=$(grep "^POSTGRES_PASSWORD=" "$ROOT_ENV" | cut -d'=' -f2- | tr -d '\r')
else
    echo "❌ Error: Root .env file not found at $ROOT_ENV"
    exit 1
fi
# ------------------------------------------------

echo "🚀 Starting Breeze + Vue 3 + Tailwind v4 Installation..."

# ... (Artisan checks remain the same) ...

# 2. Update Laravel .env using values from root .env
echo "📝 Configuring Laravel .env with values from root..."
if [ -f "$ENV_LARAVEL" ]; then
    update_env() {
        grep -q "^$1=" $ENV_LARAVEL && sed -i "s|^$1=.*|$1=$2|" $ENV_LARAVEL || echo "$1=$2" >> $ENV_LARAVEL
    }

    # Use variables extracted above
    update_env "DB_CONNECTION" "$_DB_CONNECTION"
    update_env "DB_HOST" "$_DB_HOST"
    update_env "DB_PORT" "$_DB_PORT"
    update_env "DB_DATABASE" "$_DB_DATABASE"
    update_env "DB_USERNAME" "$_DB_USERNAME"
    update_env "DB_PASSWORD" "$_DB_PASSWORD"
    
    docker exec $APP_CONTAINER php artisan config:clear
fi

# ... (Remaining Breeze, Vite, etc. installation steps) ...

# 3. Install Breeze
echo "📦 Installing Laravel Breeze..."
docker exec $APP_CONTAINER composer require laravel/breeze --dev
docker exec $APP_CONTAINER php artisan breeze:install vue --no-interaction

# 4. Install frontend dependencies
echo "📦 Installing Tailwind v4 + Vite plugin..."
docker exec $NODE_CONTAINER npm install \
    tailwindcss@latest \
    @tailwindcss/vite@latest \
    @vitejs/plugin-vue@latest \
    --save-dev --force

# 5. Overwrite vite.config.js
echo "📝 Writing vite.config.js..."
cat <<EOF > $VITE_CONFIG
import { defineConfig } from 'vite';
import laravel from 'laravel-vite-plugin';
import vue from '@vitejs/plugin-vue';
import tailwindcss from '@tailwindcss/vite';

export default defineConfig({
    server: {
        host: '0.0.0.0',
        hmr: {
            host: 'localhost',
        },
    },
    plugins: [
        laravel({
            input: 'resources/js/app.js',
            refresh: true,
        }),
        vue({
            template: {
                transformAssetUrls: {
                    base: null,
                    includeAbsolute: false,
                },
            },
        }),
        tailwindcss(),
    ],
});
EOF

# 6. Cleanup unused configuration files
rm -f $PROJECT_ROOT/postcss.config.js
rm -f $PROJECT_ROOT/tailwind.config.js
echo '@import "tailwindcss";' > $PROJECT_ROOT/resources/css/app.css

# 7. Finalization (IMPORTANT: clear config again before migrate)
echo "🏗️ Building assets & running migrations..."
docker exec $APP_CONTAINER php artisan config:clear
docker exec $NODE_CONTAINER npm run build
docker exec $APP_CONTAINER php artisan migrate

echo "✅ SETUP COMPLETED!"
echo "🔄 IMPORTANT: Please refresh your browser."
echo "⚠️ If you do not refresh, the application may throw frontend errors."

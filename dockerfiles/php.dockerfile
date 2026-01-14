FROM php:8.4-fpm

# Set working directory
WORKDIR /var/www/html

# Ambil UID & GID dari build args
ARG UID=1000
ARG GID=1000

# Install system dependencies (Hapus 'shadow' dari sini)
RUN apt-get update && apt-get install -y \
    curl libfreetype6-dev libjpeg62-turbo-dev libpng-dev libxml2-dev \
    libzip-dev libicu-dev libpq-dev unzip zip make \
    && docker-php-ext-configure gd --with-freetype --with-jpeg \
    && docker-php-ext-install -j$(nproc) gd pdo_pgsql pgsql intl zip bcmath opcache \
    && pecl install redis && docker-php-ext-enable redis \
    && apt-get clean && rm -rf /var/lib/apt/lists/*

# Install Composer
COPY --from=composer:2.8 /usr/bin/composer /usr/bin/composer

# Sync user www-data dengan host user
# Kita gunakan command 'id' untuk cek apakah user sudah benar, 
# dan '|| true' agar build tidak berhenti jika user/group sudah sesuai.
RUN if [ $(getent group ${GID}) ]; then \
        groupmod -g $((GID+1000)) $(getent group ${GID} | cut -d: -f1); \
    fi && \
    groupmod -g ${GID} www-data && \
    usermod -u ${UID} -g www-data www-data && \
    chown -R www-data:www-data /var/www/html

USER www-data

EXPOSE 9000
CMD ["php-fpm"]
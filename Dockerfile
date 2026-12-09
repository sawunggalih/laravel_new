FROM php:8.5-fpm
RUN apt-get update && apt-get install -y --no-install-recommends git unzip libzip-dev libicu-dev libonig-dev libpq-dev libpng-dev libjpeg62-turbo-dev libfreetype6-dev libxml2-dev && docker-php-ext-configure gd --with-freetype --with-jpeg && docker-php-ext-install pdo_mysql bcmath intl zip gd opcache pcntl && pecl install redis && docker-php-ext-enable redis && rm -rf /var/lib/apt/lists/*
COPY --from=composer:2 /usr/bin/composer /usr/bin/composer
WORKDIR /var/www/html
COPY docker/php/custom.ini /usr/local/etc/php/conf.d/custom.ini
CMD ["php-fpm"]

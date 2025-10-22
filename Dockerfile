# Imagen base de WordPress
FROM wordpress:6.6-apache

# Instalar extensiones necesarias y herramientas
RUN apt-get update && apt-get install -y \
    libpng-dev libjpeg-dev libfreetype6-dev libzip-dev zip unzip && \
    docker-php-ext-install pdo pdo_mysql gd zip

# Copiar los archivos de tu proyecto si tienes contenido local
COPY . /var/www/html

# Configurar permisos
RUN chown -R www-data:www-data /var/www/html && chmod -R 755 /var/www/html

# Exponer el puerto
EXPOSE 80

# Comando de inicio
CMD ["apache2-foreground"]

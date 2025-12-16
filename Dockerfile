FROM wordpress:php8.1-apache

# Install extra PHP extensions if needed
RUN docker-php-ext-install mysqli

# Expose Apache port
EXPOSE 80

# Copy local wp-content if needed
COPY wp-content /var/www/html/wp-content

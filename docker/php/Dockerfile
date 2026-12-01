FROM php:8.6-alpine

LABEL maintainer="Ryan Durham <ryan@stagerightlabs.com>"

# Set up a www-data user with UID 1000 and GID 1000
ARG NAME=www-data
ENV NAME ${NAME}
RUN deluser www-data && \
    adduser -s /bin/sh -D -u 1000 -g '' ${NAME} ${NAME} && \
    chown -R ${NAME}:${NAME} /home/${NAME}

# Install Alpine packages
RUN apk add --no-cache --virtual build-deps autoconf g++ libtool make linux-headers && \
    apk add --no-cache git icu-data-full icu-dev libzip-dev oniguruma-dev postgresql-dev

# Install PHP Extensions
RUN docker-php-ext-install intl mbstring pdo pdo_pgsql pgsql zip

# Increase the default memory limit
RUN echo 'memory_limit = 1096M' >> /usr/local/etc/php/conf.d/docker-php-memlimit.ini;

# Install Composer
RUN curl -sS https://getcomposer.org/installer | php -- --install-dir=/usr/local/bin --filename=composer

# Add Composer to the PATH
ENV PATH="$PATH:/usr/local/bin:/home/${NAME}/.composer/vendor/bin"

# Ensure ~/.composer belongs to user
RUN mkdir /home/${NAME}/.composer && chown -R ${NAME}:${NAME} /home/${NAME}

# Install XDebug extension for code coverage support, using PIE (PECL's successor)
# 3.6.0alpha1 is the first Xdebug release that supports PHP 8.6
COPY --from=ghcr.io/php/pie:bin /pie /usr/local/bin/pie
RUN pie install xdebug/xdebug:3.6.0alpha1
COPY xdebug.ini /usr/local/etc/php/conf.d

# Clean up apk dependencies
RUN apk del build-deps

# Copy utility scripts into the container
COPY watch.php /usr/local/bin/
COPY start.sh /usr/local/bin/

# Set the active user
USER ${NAME}

# Set the active directory
WORKDIR /var/www

# Serve the web application through the PHP dev server
CMD ["/usr/local/bin/start.sh"]

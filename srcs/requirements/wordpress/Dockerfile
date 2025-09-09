FROM debian:12

RUN apt-get update && apt-get install -y \
    rsync \
    ca-certificates curl gnupg2 lsb-release apt-transport-https unzip mariadb-client && \
    curl -fsSL https://packages.sury.org/php/apt.gpg | gpg --dearmor -o /etc/apt/trusted.gpg.d/php.gpg && \
    echo "deb https://packages.sury.org/php/ $(lsb_release -sc) main" > /etc/apt/sources.list.d/php.list && \
    apt-get update

RUN apt-get install -y --no-install-recommends \
    php8.2 php8.2-fpm php8.2-mysql php8.2-curl php8.2-zip php8.2-mbstring php8.2-gd php8.2-xml

RUN ln -s /usr/sbin/php-fpm8.2 /usr/local/bin/php-fpm

RUN curl -O https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar && \
    chmod +x wp-cli.phar && mv wp-cli.phar /usr/local/bin/wp

RUN groupadd -g 1000 wordpressuser && \
    useradd -u 1000 -g wordpressuser -m -s /bin/bash wordpressuser

ENV WORDPRESS_VERSION=6.5.4
RUN mkdir -p /usr/src/wordpress && \
    curl -o /tmp/wordpress.tar.gz https://wordpress.org/wordpress-${WORDPRESS_VERSION}.tar.gz && \
    tar -xzf /tmp/wordpress.tar.gz -C /usr/src/wordpress --strip-components=1 && \
    rm /tmp/wordpress.tar.gz

RUN mkdir -p /var/www/html && \
    chown -R wordpressuser:wordpressuser /var/www/html

RUN sed -i 's|^error_log = .*|error_log = /proc/self/fd/2|' /etc/php/8.2/fpm/php-fpm.conf

RUN mkdir -p /run/php && \
    chown -R www-data:www-data /run/php

RUN echo "listen = 9000" >> /etc/php/8.2/fpm/pool.d/www.conf

COPY tools/entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

WORKDIR /var/www/html

ENTRYPOINT ["/entrypoint.sh"]
CMD ["php-fpm", "-F"]

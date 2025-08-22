FROM debian:12

RUN apt-get update && apt-get upgrade -y && \
    apt-get install -y nginx openssl

COPY conf/nginx.conf /etc/nginx/nginx.conf
COPY tools/setup.sh /setup.sh
RUN chmod +x /setup.sh
WORKDIR /var/www/html
RUN chown -R www-data:www-data /var/www/html

ENTRYPOINT  ["/setup.sh"]

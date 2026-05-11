FROM debian:bookworm

RUN apt-get update && \
    apt-get install -y nginx openssl wget && \
    rm -rf /var/lib/apt/lists/*

RUN mkdir -p /etc/ssl/certs /etc/ssl/private && \
    openssl req -x509 -nodes -newkey rsa:2048 -keyout /etc/ssl/private/nginx-selfsigned.key -out /etc/ssl/certs/nginx-selfsigned.crt -days 365 -subj "/C=US/ST=State/L=City/O=Company/CN=localhost"

EXPOSE 442
EXPOSE 443

COPY ./conf/nginx.conf /etc/nginx/nginx.conf

RUN mkdir /var/www/adminer
RUN mkdir /var/www/resume

COPY ./static_site/resume.html /var/www/resume/resume.html
RUN chmod 755 /var/www/resume
RUN chmod 644 /var/www/resume/resume.html

CMD ["nginx", "-g", "daemon off;"]
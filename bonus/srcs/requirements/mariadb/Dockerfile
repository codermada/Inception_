FROM debian:bookworm

RUN apt-get update && apt-get install -y mariadb-server mariadb-client net-tools && rm -rf /var/lib/apt/lists/*

EXPOSE 3306

RUN sed -i 's/^bind-address\s*=\s*127.0.0.1/bind-address = 0.0.0.0/' /etc/mysql/mariadb.conf.d/50-server.cnf && \
    sed -i 's/^#bind-address\s*=\s*0.0.0.0/bind-address = 0.0.0.0/' /etc/mysql/mariadb.conf.d/50-server.cnf

COPY ./tools/script.sh /script.sh

ENTRYPOINT ["./script.sh"]
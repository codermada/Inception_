FROM debian:bookworm

RUN apt update && \
    apt install -y vsftpd && \
    apt clean && \
    rm -rf /var/lib/apt/lists/*

ARG FTP_PASSWORD

RUN useradd -m ftpuser && \
    echo "ftpuser:${FTP_PASSWORD}" | chpasswd

RUN mkdir -p /home/ftpuser/ftp && \
    chown nobody:nogroup /home/ftpuser/ftp && \
    chmod a-w /home/ftpuser/ftp && \
    mkdir -p /home/ftpuser/ftp/files && \
    chown ftpuser:ftpuser /home/ftpuser/ftp/files

COPY ./conf/vsftpd.conf /etc/vsftpd.conf

EXPOSE 21
EXPOSE 21100-21110

CMD ["/usr/sbin/vsftpd", "/etc/vsftpd.conf"]

FROM alpine:3
LABEL maintainer="Kyle Lucy <kmlucy@gmail.com>"

RUN apk add --no-cache openssh-server openssh-keygen \
    && adduser -h /home/bastion -s /sbin/nologin -D bastion \
    && sed -i -e "s/^bastion:!:/bastion:*:/" /etc/shadow \
    && mkdir -p /home/bastion/.ssh /run/sshd \
    && chmod 700 /home/bastion/.ssh \
    && chown -R bastion:bastion /home/bastion

COPY sshd_config /etc/ssh/sshd_config
COPY entrypoint.sh /entrypoint.sh
RUN chmod 644 /etc/ssh/sshd_config \
    && chmod 755 /entrypoint.sh

EXPOSE 22

ENTRYPOINT ["/entrypoint.sh"]

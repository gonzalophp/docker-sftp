FROM debian:13-slim

RUN apt-get update && apt-get install -q -y ssh supervisor openssl nano less vim procps

RUN echo "[supervisord]" \
    "\nnodaemon=true" > /etc/supervisor/conf.d/supervisord.conf

RUN echo "[program:sshd]" \
    "\ncommand=/usr/sbin/service ssh start" \
    "\nautostart=true" \
    "\nautorestart=true" > /etc/supervisor/conf.d/sshd.conf

RUN echo '#!/bin/bash\
\nset -e \
\nuseradd -m -p $(echo $SFTP_PASSWORD | openssl passwd -1 -stdin) -s /bin/bash $SFTP_USER \
\nchown $SFTP_USER /home/sftpuser \
\nexec /usr/bin/supervisord \
\nexec "$@"\
\n'>/usr/bin/entry.sh

RUN chmod +x /usr/bin/entry.sh

ENTRYPOINT ["/usr/bin/entry.sh"]
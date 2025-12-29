FROM linuxserver/ffmpeg:latest

USER root

# instala ssh
RUN apt-get update \
 && apt-get install -y openssh-server \
 && mkdir -p /var/run/sshd

# cria usuário com senha
RUN useradd -m -s /bin/bash ffmpeg \
 && echo "ffmpeg:ffmpeg123" | chpasswd

# habilita login por senha
RUN sed -i 's/#PasswordAuthentication yes/PasswordAuthentication yes/' /etc/ssh/sshd_config \
 && sed -i 's/#PermitRootLogin prohibit-password/PermitRootLogin no/' /etc/ssh/sshd_config

# 🔥 IMPORTANTE: sobrescreve o ENTRYPOINT da imagem base
ENTRYPOINT ["/usr/sbin/sshd"]

CMD ["-D"]

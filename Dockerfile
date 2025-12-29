FROM linuxserver/ffmpeg:latest

USER root

RUN apt-get update \
 && apt-get install -y openssh-server \
 && mkdir -p /var/run/sshd

RUN useradd -m -s /bin/bash ffmpeg \
 && echo "ffmpeg:ffmpeg123" | chpasswd

RUN sed -i 's/#PasswordAuthentication yes/PasswordAuthentication yes/' /etc/ssh/sshd_config \
 && sed -i 's/#PermitRootLogin prohibit-password/PermitRootLogin no/' /etc/ssh/sshd_config

ENTRYPOINT ["/usr/sbin/sshd"]

CMD ["-D"]

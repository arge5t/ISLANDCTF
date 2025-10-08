FROM ubuntu:22.04

RUN apt-get update && \
    apt-get install -y openssh-server sudo && \
    rm -rf /var/lib/apt/lists/*

RUN mkdir -p /var/run/sshd && \
    echo 'PermitRootLogin no' >> /etc/ssh/sshd_config && \
    echo 'PasswordAuthentication yes' >> /etc/ssh/sshd_config && \
    echo 'AllowUsers explorer' >> /etc/ssh/sshd_config

RUN useradd -m -s /bin/bash explorer && \
    echo "explorer:3b9Sevrc" | chpasswd

COPY setup.sh /setup.sh
RUN chmod +x /setup.sh

CMD ["/bin/bash", "-c", "/setup.sh && /usr/sbin/sshd -D"]

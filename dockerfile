FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive

# Install required packages + SSH
RUN apt update && \
    apt install -y sudo ca-certificates curl docker-cli openssh-server && \
    mkdir /var/run/sshd && \
    apt clean

ARG USERNAME=devuser
ARG PASSWORD=devpass

# Create user
RUN useradd -m -s /bin/bash ${USERNAME} && \
    echo "${USERNAME}:${PASSWORD}" | chpasswd && \
    usermod -aG sudo ${USERNAME}

# Enable password authentication
RUN sed -i 's/#PasswordAuthentication yes/PasswordAuthentication yes/' /etc/ssh/sshd_config && \
    sed -i 's/PasswordAuthentication no/PasswordAuthentication yes/' /etc/ssh/sshd_config && \
    sed -i 's/#PermitRootLogin prohibit-password/PermitRootLogin no/' /etc/ssh/sshd_config

# Expose SSH port
EXPOSE 22

# Start SSH daemon
CMD ["/usr/sbin/sshd", "-D"]
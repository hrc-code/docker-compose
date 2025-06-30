FROM docker.1ms.run/library/ubuntu:22.04

# 使用阿里云的 Ubuntu 镜像源（使用HTTP而不是HTTPS以避免证书问题）
RUN sed -i 's|http://archive.ubuntu.com/ubuntu/|http://mirrors.aliyun.com/ubuntu/|g' /etc/apt/sources.list && \
  sed -i 's|http://security.ubuntu.com/ubuntu/|http://mirrors.aliyun.com/ubuntu/|g' /etc/apt/sources.list && \
  sed -i 's|http://ports.ubuntu.com/ubuntu-ports/|http://mirrors.aliyun.com/ubuntu-ports/|g' /etc/apt/sources.list

# 安装常用工具
RUN apt-get update && \
  apt-get install -y \
  git \
  curl \
  wget \
  make
#!/bin/bash

# 检查是否已安装 Caddy
if command -v caddy &>/dev/null; then
  echo "Caddy 已经安装。版本信息："
  caddy version
  exit 0
fi

echo "正在检测操作系统..."

# 判断系统类型并安装 Caddy
if [ -f /etc/centos-release ] || [ -f /etc/redhat-release ] || [-f /etc/alinux-release ]; then
  # CentOS/RHEL 系统
  echo "检测到 CentOS/RHEL 系统，正在使用 yum 安装 Caddy..."
  sudo yum install -y caddy

elif [ -f /etc/os-release ]; then
  # Ubuntu/Debian 系统
  . /etc/os-release
  if [ "$ID" = "ubuntu" ] || [ "$ID" = "debian" ]; then
    echo "检测到 Ubuntu/Debian 系统，正在使用 apt 安装 Caddy..."
    sudo apt install -y debian-keyring debian-archive-keyring apt-transport-https curl
    curl -1sLf 'https://dl.cloudsmith.io/public/caddy/stable/gpg.key' | sudo gpg --dearmor -o /usr/share/keyrings/caddy-stable-archive-keyring.gpg
    curl -1sLf 'https://dl.cloudsmith.io/public/caddy/stable/debian.deb.txt' | sudo tee /etc/apt/sources.list.d/caddy-stable.list
    sudo apt update
    sudo apt install caddy
  else
    echo "不支持的操作系统: $ID"
    exit 1
  fi

else
  echo "无法识别操作系统类型，请手动安装 Caddy。"
  exit 1
fi

# 验证安装
if command -v caddy &>/dev/null; then
  echo "Caddy 安装成功！"
  caddy version
else
  echo "Caddy 安装失败，请检查网络或权限设置。"
  exit 1
fi

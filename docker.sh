### 多平台 amd64 构建
docker build --platform linux/amd64 -t performance_web_amd .
### 多平台 arm64 构建
docker build --platform linux/amd64 -t performance_web_arm .
### 直接拉取最新镜像
docker compose  pull
### 重新部署
ssh root@8.138.211.101  "docker compose pull && docker compose up -d "
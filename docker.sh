### 多平台 amd64 构建
docker build --platform linux/amd64 -t performance_web_amd .
### 多平台 arm64 构建
docker build --platform linux/amd64 -t performance_web_arm .
### 多平台amd64 拉取 
docker pull --platform linux/amd64 performance_web_amd
### 多平台arm64 拉取
docker pull --platform linux/amd64 performance_web_arm
### 查看容器架构
docker inspect --format='{{.Architecture}}' performance_web_amd
### 直接拉取最新镜像
docker compose  pull
### 重新部署
ssh root@8.138.211.101  "docker compose pull && docker compose up -d "
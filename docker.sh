### 多平台 amd64 构建
docker build --platform linux/amd64 -t performance_web_amd .
### 多平台 arm64 构建
docker build --platform linux/amd64 -t performance_web_arm .
### 直接拉取最新镜像
docker compose --pull always up
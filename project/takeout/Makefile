
.PHONY: deploy 
include .env


# 公共变量
SSH_CMD =echo $(SSH_HOST) && ssh -o StrictHostKeyChecking=no -i ${SSH_KEY} $(SSH_HOST)
PROJECT_NAME = $(notdir $(CURDIR))
HOME_DIR =~/$(PROJECT_NAME)


run:
	@echo "当前镜像:" 
	@echo $(IMAGE_NAME)
	@  docker compose -f deploy/docker-compose.yml  --env-file .env  up


pre: docker-env
	@echo "no need to run this command again"

docker-env:
	@echo "开始检测docker环境"
	@$(SSH_CMD) "command -v docker >/dev/null 2>&1 || { echo 'Docker not found, installing...'; if [ -f /etc/alinux-release ]; then curl -fsSL http://shell.huthrc.top/docker-centos.sh | bash ; else curl -fsSL https://get.docker.com | bash -s docker --mirror Aliyun; fi; }"
	@$(SSH_CMD) "sudo systemctl start docker"
	@$(SSH_CMD) "sudo systemctl enable docker"
	@$(SSH_CMD) "docker -v"
	@echo "docker installed"

## 部署相关
deploy: 
	@scp  -i ${SSH_KEY}  -r . $(SSH_HOST):$(HOME_DIR)
	@$(SSH_CMD) "cd $(HOME_DIR)/deploy &&  docker compose pull && docker compose up -d"
	make ps
	make log




# 容器相关

log:
	$(SSH_CMD) "cd $(HOME_DIR)/deploy && docker compose logs -f"

ps:
	$(SSH_CMD) "cd $(HOME_DIR)/deploy && docker compose ps"

ps-a:
	$(SSH_CMD) "docker ps "


## SSH 相关
ssh:
	@$(SSH_CMD) 

sh:
	@$(SSH_CMD) $(cmd)



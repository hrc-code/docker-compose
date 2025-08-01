# 运行一个临时的 alpine 容器，将主机的 /tmp/rocketmq-conf 目录挂载到容器的 /tmp/conf
# 同时将命名卷 broker-conf 挂载到容器的 /data
# rocketmq 配置修改
docker run --rm \
  -v /home/hrc/code/docker-compose/rocketmq/:/tmp/conf/:ro \
  -v rocketmq_broker-conf:/data \
  alpine:latest \
  cp /tmp/conf/broker.conf /data/broker.conf 
### 介绍
alibaba 出品的分布式系统的流量控制组件
### 运行 （默认不支持规则持久化）
docker run -d --name sentinel-dashboard \
  -p 8858:8858 \
  bladex/sentinel-dashboard:1.8.6
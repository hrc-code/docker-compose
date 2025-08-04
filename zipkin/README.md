### 介绍
Zipkin 是一个分布式追踪系统，主要用于收集和查找分布式服务架构中的延迟问题。它可以帮助你理解请求在各个服务间的流动情况，并找出性能瓶颈。
### 运行
docker run -d -p 9411:9411 --name zipkin openzipkin/zipkin
### 介绍 (内存大户)
Jira 是由澳大利亚软件公司 Atlassian 开发的一款项目管理和问题跟踪工具，广泛应用于软件开发、IT 服务管理、敏捷开发（如 Scrum 和 Kanban）以及各类团队协作场景中。
### 安装
docker run -d \
  --name jira \
  -p 8080:8080 \
  -v jira_data:/var/atlassian/application-data/jira \
  --restart unless-stopped \
  cptactionhank/atlassian-jira-software:9.10.1

限制资源运行
docker run -d \
  --name jira \
  -p 8080:8080 \
  -v jira_data:/var/atlassian/application-data/jira \
  -e JVM_MINIMUM_MEMORY="512m" \
  -e JVM_MAXIMUM_MEMORY="2g" \
  --restart unless-stopped \
  cptactionhank/atlassian-jira-software:9.10.1
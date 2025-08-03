安装视频
 https://b23.tv/Zkb7F9f
### 安装
1. 下载
选择对应版本，然后复制下载地址
https://github.com/goharbor/harbor/releases
wget https://github.com/goharbor/harbor/releases/download/v2.13.2/harbor-offline-installer-v2.13.2.tgz
2. 解压
tar -zxvf harbor-offline-installer-v2.13.2.tgz
3. 修改配置文件
cp harbor.yml.tmpl harbor.yml
vim harbor.yml
访问域名
hostname:
管理员密码
harbor_admin_password:
4. 安装
./install.sh

### 注意点
每次修改配置文件后，都需要重新执行 ./install.sh
HOME="~/qqbot_webhook/"
KEY="qqbot"
HOST="tyy-haj"
ssh $HOST "cd \"\$HOME\" && docker compose pull && docker compose up -d && docker ps | grep \$KEY"
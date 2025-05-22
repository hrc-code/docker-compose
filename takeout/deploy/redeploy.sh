HOME="~/take_out/"
KEY="take"
HOST="tyy-docker"
ssh $HOST "cd \"\$HOME\" && docker compose pull && docker compose up -d && docker ps | grep \$KEY"
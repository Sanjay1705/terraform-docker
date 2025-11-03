#!/bin/bash
sudo apt-get update -y
sudo apt-get install -y docker.io git

sudo systemctl start docker
sudo systemctl enable docker

mkdir /home/ubuntu/app
echo "<h1>Hello from Docker Container built via Terraform</h1>" > /home/ubuntu/app/index.html

cat <<EOF > /home/ubuntu/app/Dockerfile
FROM nginx:latest
COPY index.html /usr/share/nginx/html/index.html
EOF

cd /home/ubuntu/app

sudo docker login -u ${docker_user} -p ${docker_pass}

IMAGE_NAME=${docker_user}/terraform-nginx:latest
sudo docker build -t $IMAGE_NAME .
sudo docker push $IMAGE_NAME

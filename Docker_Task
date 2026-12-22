Task Overview

This project demonstrates the installation of Docker on an AWS EC2 instance and the exploration of Docker images, containers, volumes, and networks.

Technologies Used

AWS EC2
Docker
Linux
Nginx
GitHub

1. Docker Installation

Docker was installed on an AWS EC2 instance and verified using the following commands:

sudo docker --version
sudo systemctl status docker
sudo docker info

2. Docker Images

Explored Docker image management commands.

sudo docker pull nginx
sudo docker pull ubuntu
sudo docker images
sudo docker image ls
sudo docker image inspect nginx

3. Docker Containers

Created and managed an Nginx container.

sudo docker run -d --name mynginx -p 8080:80 nginx
sudo docker ps
sudo docker ps -a
sudo docker stop mynginx
sudo docker start mynginx
sudo docker logs mynginx
sudo docker inspect mynginx

4. Nginx Deployment

Configured the AWS EC2 security group to allow inbound TCP traffic on port 8080 from my public IP address.

Accessed the Nginx welcome page using:

http://EC2-PUBLIC-IP:8080

5. Docker Volumes

Created a Docker volume and demonstrated persistent data storage.

sudo docker volume create myvolume
sudo docker volume ls
sudo docker volume inspect myvolume
sudo docker run --rm -v myvolume:/data ubuntu sh -c 'echo "Hello Docker Volume" > /data/file.txt'
sudo docker run --rm -v myvolume:/data ubuntu cat /data/file.txt

Expected output:

Hello Docker Volume

6. Docker Networks

Created a custom Docker bridge network and explored communication between containers.

sudo docker network ls
sudo docker network create mynetwork
sudo docker network inspect mynetwork
sudo docker run -d --name web1 --network mynetwork nginx
sudo docker run --rm --name client1 --network mynetwork busybox wget -qO- http://web1
sudo docker network connect mynetwork mynginx
sudo docker network disconnect mynetwork mynginx

7. Output Screenshots

All implementation and command execution screenshots are available in the screenshots folder.

Learning Outcomes

Installed and configured Docker on AWS EC2.
Explored Docker image management.
Created and managed Docker containers.
Deployed Nginx and accessed it through a web browser.
Understood persistent storage using Docker volumes.
Explored container communication using Docker networks.
Configured AWS security group inbound rules.

Conclusion

Successfully completed Docker installation and explored its core concepts, including images, containers, volumes, and networks, using an AWS EC2 instance.

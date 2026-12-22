# Docker Installation and Core Concepts on AWS EC2

## 1. Task Overview

This project demonstrates the installation and configuration of Docker on an AWS EC2 instance and the exploration of Docker core concepts, including images, containers, volumes, and networks.

The objective of this task is to gain practical experience with Docker and understand containerization in a cloud environment.

## 2. Technologies Used

- AWS EC2
- Amazon Linux 2023
- Docker
- Nginx
- GitHub

## 3. Docker Installation

Docker was installed on an AWS EC2 instance and verified using the following commands:

```bash
sudo docker --version
sudo systemctl status docker
sudo docker info
```

These commands verify the Docker version, service status, and system configuration.

## 4. Docker Images

Explored Docker image management by downloading, listing, and inspecting Docker images.

### Commands Executed

```bash
sudo docker pull nginx
sudo docker pull ubuntu
sudo docker images
sudo docker image ls
sudo docker image inspect nginx
```

## 5. Docker Containers

Created and managed an Nginx container using Docker container management commands.

### Commands Executed

```bash
sudo docker run -d --name mynginx -p 8080:80 nginx
sudo docker ps
sudo docker ps -a
sudo docker stop mynginx
sudo docker start mynginx
sudo docker logs mynginx
sudo docker inspect mynginx
```

These commands demonstrate container creation, execution, monitoring, and lifecycle management.

## 6. Nginx Deployment

Configured the AWS EC2 security group to allow inbound traffic from my public IP address.

### Security Group Configuration

| Parameter | Configuration |
|---|---|
| Type | Custom TCP |
| Protocol | TCP |
| Port Range | 8080 |
| Source | My IP |

### Accessing the Nginx Web Page

The Nginx welcome page was accessed through a web browser using the EC2 public IP address.

```text
http://EC2-PUBLIC-IP:8080
```

## 7. Docker Volumes

Created a Docker volume and demonstrated persistent data storage across containers.

### Create and Inspect a Volume

```bash
sudo docker volume create myvolume
sudo docker volume ls
sudo docker volume inspect myvolume
```

### Write Data to the Volume

```bash
sudo docker run --rm -v myvolume:/data ubuntu sh -c 'echo "Hello Docker Volume" > /data/file.txt'
```

### Read Data from the Volume

```bash
sudo docker run --rm -v myvolume:/data ubuntu cat /data/file.txt
```

### Expected Output

```text
Hello Docker Volume
```

This demonstrates that data stored in Docker volumes persists even after a container is removed.

## 8. Docker Networks

Created a custom Docker bridge network and explored communication between containers.

### Create and Inspect a Network

```bash
sudo docker network ls
sudo docker network create mynetwork
sudo docker network inspect mynetwork
```

### Create a Container on the Custom Network

```bash
sudo docker run -d --name web1 --network mynetwork nginx
```

### Test Container-to-Container Communication

```bash
sudo docker run --rm --name client1 --network mynetwork busybox wget -qO- http://web1
```

### Connect and Disconnect a Container

```bash
sudo docker network connect mynetwork mynginx
sudo docker network disconnect mynetwork mynginx
```

This demonstrates communication between containers using a custom Docker network.

## 9. Output Screenshots

All implementation and command execution screenshots are available in the Screenshots folder.

The screenshots document the following:

- Docker installation and verification
- Docker image management
- Docker container creation and management
- AWS EC2 security group configuration
- Nginx web page deployment
- Docker volume creation and persistent storage
- Docker network creation and container communication

## 10. Learning Outcomes

- Installed and configured Docker on AWS EC2.
- Understood Docker fundamentals and

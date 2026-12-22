# Personal Profile Website Using Docker Compose

## Task Overview
Create and deploy a personal profile website using Dockerfile and Docker Compose on an AWS EC2 instance.

## Technologies Used
- AWS EC2
- Amazon Linux 2023
- Docker
- Docker Compose
- Nginx
- HTML and CSS

## Project Files
- Dockerfile
- docker-compose.yml
- index.html
- Screenshots

## Execution Commands

```bash
sudo docker compose up -d --build
sudo docker compose ps
curl -I http://localhost
```

## Output
The personal profile website was successfully deployed on AWS EC2 using Docker Compose and accessed through SSH port forwarding at http://localhost:9090.

## Conclusion
Successfully built a custom Docker image, deployed a container using Docker Compose, and displayed a personal profile website in the browser.

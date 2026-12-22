# Docker Task 3 - Custom Nginx Image with Bind Mount

## 1. Task Overview

This project demonstrates the creation of a custom Nginx Docker image and its deployment using Docker Compose on an AWS EC2 instance.

A bind mount is configured at `/var/opt/nginx` to demonstrate real-time website updates without rebuilding the Docker image or restarting the container. The custom Docker image is also published to Docker Hub.

## 2. Technologies Used

- AWS EC2
- Amazon Linux 2023
- Docker
- Docker Compose
- Nginx
- HTML and CSS
- Docker Hub
- GitHub

## 3. Project Directory Creation

```bash
mkdir -p ~/docker-nginx-task3
cd ~/docker-nginx-task3
```

## 4. Docker Installation Verification

```bash
sudo docker --version
sudo docker compose version
sudo systemctl start docker
sudo docker ps
```

## 5. Custom Nginx Docker Image

Created a Dockerfile using the Nginx Alpine base image and copied the custom HTML website into the image.

### Dockerfile

```dockerfile
FROM nginx:alpine

LABEL description="GUVI Docker Task 3 Custom Nginx Image"

COPY index.html /usr/share/nginx/html/index.html

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
```

## 6. Bind Mount Configuration

Created the required host directory and copied the custom HTML file.

```bash
sudo mkdir -p /var/opt/nginx
sudo cp index.html /var/opt/nginx/
sudo chmod 755 /var/opt/nginx
sudo chmod 644 /var/opt/nginx/index.html
ls -l /var/opt/nginx
```

### Bind Mount Details

| Parameter | Configuration |
|---|---|
| Mount Type | Bind mount |
| Host Directory | /var/opt/nginx |
| Container Directory | /usr/share/nginx/html |
| Access Mode | Read-only |

## 7. Docker Compose Configuration

Created a Docker Compose file to build and deploy the custom Nginx image.

```yaml
services:
  nginx:
    build: .
    image: custom-nginx:latest
    container_name: custom-nginx-task3
    ports:
      - "8082:80"
    volumes:
      - /var/opt/nginx:/usr/share/nginx/html:ro
    restart: unless-stopped
```

## 8. Build and Deploy the Custom Image

```bash
sudo docker compose config
sudo docker compose up -d --build
sudo docker images
sudo docker compose ps
```

The custom Nginx container was successfully deployed using Docker Compose.

## 9. Website Verification

Verified the Nginx web server using the following commands:

```bash
curl -I http://localhost:8082
curl http://localhost:8082
```

Expected HTTP response:

```text
HTTP/1.1 200 OK
```

The website was accessed from the local browser using SSH port forwarding.

```text
http://localhost:9091
```

## 10. Bind Mount Verification

Verified the bind mount configuration using:

```bash
sudo docker inspect custom-nginx-task3 --format '{{json .Mounts}}'
```

Updated the HTML file directly in the host directory:

```bash
sudo nano /var/opt/nginx/index.html
```

The website displayed the updated message:

**Bind Mount Successfully Verified!**

The changes were reflected in the browser without rebuilding the Docker image or restarting the container.

## 11. Push Custom Image to Docker Hub

### Rebuild the Updated Image

```bash
sudo docker compose build
```

### Docker Hub Login

```bash
sudo docker login -u usha1425
```

### Tag the Custom Image

```bash
sudo docker tag custom-nginx:latest usha1425/custom-nginx:latest
```

### Push the Image

```bash
sudo docker push usha1425/custom-nginx:latest
```

### Docker Hub Repository

https://hub.docker.com/r/usha1425/custom-nginx

### Pull the Published Image

```bash
docker pull usha1425/custom-nginx:latest
```

## 12. Output Screenshots

All implementation and output screenshots are available in the Screenshots folder.

The screenshots demonstrate:

- Dockerfile creation
- Bind mount directory configuration
- Docker Compose configuration
- Custom Docker image build
- Running Nginx container
- Website verification
- Custom Nginx website output
- Bind mount inspection
- Real-time website updates
- Docker Hub repository creation
- Docker image tagging
- Successful Docker image push
- Published Docker Hub image

## 13. Learning Outcomes

- Created a custom Docker image using Dockerfile.
- Deployed an Nginx web server using Docker Compose.
- Configured a bind mount at /var/opt/nginx.
- Understood host-to-container file sharing.
- Updated website content without rebuilding the image.
- Tagged and published a custom Docker image to Docker Hub.
- Deployed and verified a containerized application on AWS EC2.
- Documented the implementation using GitHub.

## 14. Conclusion

Successfully created and deployed a custom Nginx Docker image using Docker Compose on AWS EC2, implemented bind mount functionality at /var/opt/nginx, and published the custom Docker image to Docker Hub.

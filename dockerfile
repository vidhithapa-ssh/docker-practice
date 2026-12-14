
# Use official Nginx image as the base
FROM nginx:alpine

# Copy frontend files into Nginx web directory
COPY . /usr/share/nginx/html

# Container listens on port 80
EXPOSE 80

#FROM	Specifies the base image. We're using Nginx.
#COPY	Copies our frontend files into the image.
#EXPOSE	Documents the port used by the application.

#Nginx already knows how to serve webpages from /usr/share/nginx/html.
#So we're simply copying our HTML, CSS and JavaScript files into that directory.

#What is Nginx?
#Nginx (pronounced Engine-X) is a web server.
#Its primary job is to receive HTTP requests from clients (like browsers) and serve the requested content.
#Nginx is also commonly used as: 
#   Web server->	Serves HTML, CSS, JS and other static files
#   Reverse proxy->	Receives requests and forwards them to backend servers
#   Load balancer->	Distributes requests across multiple backend servers
#   SSL/TLS termination->	Handles HTTPS connections
#Instead of installing and configuring Nginx manually on your computer, we can use an existing Nginx Docker image.

#docker build -t first-dockerapp .
# Here:
# - build = Build an image.
# - -t = Give your image a name/tag.
# - first-dockerapp = Image name.
# - . = Current directory (build context).

# ***** DOCKER on local machine*****
#docker run -d --name local-website -p 5500:80 vidhithapa/docker-practice:latest
#7c1609a2ca8c278fd61895889a5b80e519a8a9a24c5ae75a18c4513cb9d94465
#1. Creates a container from your image.
#2. Assigns it the name local-website.
#3. Docker ps - checks if the container is running.

# *****DOCKER On EC2*****
# docker --version
# docker pull vidhithapa/docker-practice:latest
# docker run -d --name my-first-website -p 80:80 vidhithapa/first-dockerapp:latest
#!/bin/bash

# Update server
sudo apt-get update

# Install nginx
sudo apt-get install nginx

# Start nginx
systemctl start nginx

# Enable nginx on reboot
systemctl enable nginx

# Create custom home page
echo "<h1>Nginx Installed Successfully from Terraform EC2</h1>" > /usr/share/nginx/html/index.html
#!/bin/bash
sudo su
apt-get update -y
apt-get install -y nginx
systemctl enable nginx
systemctl start nginx
echo "Hello from MIG VM" > /var/www/html/index.html

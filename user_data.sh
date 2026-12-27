#!/bin/bash
apt-get update -y
apt-get install -y apache2
systemctl enable apache2
systemctl start apache2
echo "<h1>One-Click Web Server Deployed via Terraform!</h1>" > /var/www/html/index.html


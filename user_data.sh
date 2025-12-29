#!/bin/bash
sudo yum update -y
sudo yum install -y httpd php php-mysqlnd wget

sudo systemctl start httpd
sudo systemctl enable httpd


cd /var/www/html
sudo wget https://wordpress.org/wordpress-latest.tar.gz
sudo tar -xzf wordpress-latest.tar.gz
sudo cp -r wordpress/* .
sudo rm -rf wordpress wordpress-latest.tar.gz

sudo chown -R apache:apache /var/www/html
sudo chmod -R 755 /var/www/html

sudo yum install -y mariadb105-server
sudo systemctl start mariadb
sudo systemctl enable mariadb

# Creating db and user
mysql -e "CREATE DATABASE wordpress;"
mysql -e "CREATE USER 'wpuser'@'localhost' IDENTIFIED BY 'wppassword';"
mysql -e "GRANT ALL PRIVILEGES ON wordpress.* TO 'wpuser'@'localhost';"
mysql -e "FLUSH PRIVILEGES;"

#creating wp-config.php
sudo cp wp-config-sample.php wp-config.php
sudo sed -i 's/database_name_here/wordpress/' wp-config.php
sudo sed -i 's/username_here/wpuser/' wp-config.php
sudo sed -i 's/password_here/wppassword/' wp-config.php


sudo systemctl restart httpd
#!/bin/bash

sudo apt update && sudo apt full-upgrade -y

sudo apt install docker.io -y

sudo apt install docker-compose -y

sudo apt install apache2-utils -y

sudo apt install ufw -y
sudo ufw enable
sudo ufw allow 80/tcp
sudo ufw allow 443/tcp
sudo ufw reload

sudo apt install firewalld -y
sudo systemctl start firewalld
sudo systemctl enable firewalld


sudo apt install netfilter-persistent -y
sudo netfilter-persistent save


sudo reboot

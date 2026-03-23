#!/bin/bash
# Ensure folder exists
sudo mkdir -p /var/www/testscalableapp
sudo mkdir -p /mnt/appdata
sudo chown -R azureuser:azureuser /var/www /mnt/appdata

# Install dependencies
sudo apt-get update -y
sudo apt-get install -y git curl

# Install Node.js 20
curl -fsSL https://deb.nodesource.com/setup_20.x | sudo -E bash -
sudo apt-get install -y nodejs

# Clone the app if not already present
if [ ! -d "/var/www/testscalableapp/.git" ]; then
  cd /var/www
  git clone https://github.com/joshuaombasa/testscalableapp.git
fi

cd /var/www/testscalableapp

# Install app dependencies
sudo npm install

# Install PM2 globally
sudo npm install -g pm2

# Start app with PM2
pm2 delete nodeapp 2>/dev/null || true
pm2 start npm --name "nodeapp" -- start
pm2 save
pm2 startup
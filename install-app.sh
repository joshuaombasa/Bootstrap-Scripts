#!/bin/bash
# Update system
sudo apt-get update -y
sudo apt-get install -y git curl

# Install Node.js 20
curl -fsSL https://deb.nodesource.com/setup_20.x | sudo -E bash -
sudo apt-get install -y nodejs

# Verify version
node -v

# Clone app
cd /var/www
sudo git clone https://github.com/joshuaombasa/testscalableapp.git
cd testscalableapp

# Install dependencies
sudo npm install

# Start app (background run)
nohup npm start &
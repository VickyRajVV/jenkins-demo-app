#!/bin/bash
APP_DIR="/var/www/jenkins-demo-app"

echo "---- Cleaning old code ----"
rm -rf $APP_DIR/*
mkdir -p $APP_DIR

echo "---- Copying new build ----"
cp -r * $APP_DIR/

cd $APP_DIR

echo "---- Restarting Node.js app ----"
# If using pm2
pm2 stop jenkins-demo-app || true
pm2 start server.js --name jenkins-demo-app

echo "---- Deployment Complete ----"

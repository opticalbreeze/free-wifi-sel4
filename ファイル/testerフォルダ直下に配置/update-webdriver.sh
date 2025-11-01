#!/bin/bash

sudo apt-get -y update
sudo apt-get -y full-upgrade
sudo apt-get -y install chromium-chromedriver
sudo apt-get -y dist-upgrade chromium-browser
which chromedriver
read -p "Enterキーを押してください"


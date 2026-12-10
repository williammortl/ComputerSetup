#!/usr/bin/bash

sudo apt update
sudo apt dist-upgrade -y
sudo apt autoremove
sudo snap refresh
npm update -g
rustup update
cd ~/Code && ./update_all_git.sh


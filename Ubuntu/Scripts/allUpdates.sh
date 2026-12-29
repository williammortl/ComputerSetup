#!/usr/bin/bash

sudo apt update
sudo apt dist-upgrade -y
sudo apt autoremove
sudo snap refresh
sudo flatpak update
cd ~/Code && ./update_all_git.sh


#!/usr/bin/bash

sudo apt update
sudo apt dist-upgrade -y
sudo apt autoremove
sudo snap refresh
rustup update
npm update -g


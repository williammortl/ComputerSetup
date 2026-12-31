#!/usr/local/bin/bash

sudo pkg update
sudo pkg upgrade
rustup update
cd ~/Code && ./update_all_git.sh


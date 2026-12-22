#!/usr/bin/bash

sudo dnf update --refresh
sudo dnf install \
    vim curl wget fastfetch \
    texlive-scheme-medium texstudio

distrobox-export --app texstudio

# don't forget slack!

distrobox-export --app slack

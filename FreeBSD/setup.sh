#!/usr/local/bin/bash

su -
sudo mkdir -p /usr/local/etc/pkg/repos
echo 'FreeBSD-ports: { url: "pkg+https://pkg.FreeBSD.org/${ABI}/latest" }' | sudo tee /usr/local/etc/pkg/repos/FreeBSD.conf
# exit su
sudo pkg update -f
sudo pkg upgrade

sudo pkg install
  R \ 
  cmake \
  curl \
  dotnet \
  gcc \
  ghc \
  git \
  glpk \
  go \
  maven \
  nasm \
  neovim \
  octave \
  openjdk25 \
  py312-scipy \
  sqlite3


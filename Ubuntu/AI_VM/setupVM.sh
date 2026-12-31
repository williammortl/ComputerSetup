#!/usr/bin/bash

# Configure Kubernetes v1.36 repository
sudo install -d -m 0755 /etc/apt/keyrings

wget -qO- https://pkgs.k8s.io/core:/stable:/v1.36/deb/Release.key \
    | sudo gpg --batch --yes --dearmor \
      -o /etc/apt/keyrings/kubernetes.gpg

echo 'deb [signed-by=/etc/apt/keyrings/kubernetes.gpg] https://pkgs.k8s.io/core:/stable:/v1.36/deb/ /' \
    | sudo tee /etc/apt/sources.list.d/kubernetes.list

# Ensure keyrings are readable by APT
sudo chmod 644 \
    /etc/apt/keyrings/kubernetes.gpg

sudo apt update && sudo apt dist-upgrade -y && sudo apt install \
    net-tools \
    fastfetch \
    git \
    vim \
    curl wget \
    neovim \
    make cmake \
    sqlite3 nasm glpk-utils \
    gcc g++ clang \
    openjdk-25-jdk maven \
    dotnet-sdk-10.0 \
    golang-go r-base octave ghc \
    python3-scipy \
    texlive texlive-latex-extra texlive-science \
    build-essential pkg-config gdb \
    python3-dev python3-pip python3-venv \
    libsqlite3-dev libglpk-dev \
    kubectl \
    yabasic basic256

curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh

curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.41.0/install.sh | bash

curl -fsSL https://antigravity.google/cli/install.sh | bash

curl -fsSL https://chatgpt.com/codex/install.sh | sh

# docker
# Add Docker's official GPG key:
sudo apt update
sudo apt install ca-certificates curl
sudo install -m 0755 -d /etc/apt/keyrings
sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
sudo chmod a+r /etc/apt/keyrings/docker.asc

# Add the repository to Apt sources:
sudo tee /etc/apt/sources.list.d/docker.sources <<EOF
Types: deb
URIs: https://download.docker.com/linux/ubuntu
Suites: $(. /etc/os-release && echo "${UBUNTU_CODENAME:-$VERSION_CODENAME}")
Components: stable
Architectures: $(dpkg --print-architecture)
Signed-By: /etc/apt/keyrings/docker.asc
EOF

sudo apt update
sudo apt install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
sudo systemctl start docker
sudo usermod -aG docker $USER # needed for kind


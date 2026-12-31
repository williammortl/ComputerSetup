#!/usr/bin/bash

gsettings set org.gnome.desktop.interface enable-hot-corners true

sudo apt update && sudo apt dist-upgrade -y && sudo apt install \
    nvme-cli \
    net-tools \
    lm-sensors \
    fastfetch \
    git \
    vim \
    curl wget \
    qemu-system-x86 \
    libvirt-daemon-system \
    libvirt-clients \
    bridge-utils \
    virtinst \
    virt-manager \
    virt-viewer
    
# virt manager
sudo systemctl enable --now libvirtd
sudo virsh net-list --all
sudo virsh -c qemu:///system net-autostart default

sudo flatpak install \
    org.mozilla.firefox \
    io.gitlab.librewolf-community \
    org.gnome.Quadrapassel \
    org.gnome.Aisleriot \
    io.github.dosbox-staging \
    io.github.stella_emu.Stella \
    com.discordapp.Discord \
    org.libreoffice.LibreOffice \
    org.mozilla.thunderbird \
    org.gimp.GIMP \
    se.sjoerd.Graphs \
    io.dbeaver.DBeaverCommunity \
    org.remmina.Remmina
    
# flatpak access control
flatpak override --user \
  --filesystem=/var/home/wmortl/VMs/DOS:rw \
  io.github.dosbox-staging
flatpak override --user --show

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

# dhcp fix
# Remove existing DHCP range
sudo virsh -c qemu:///system net-update default delete ip-dhcp-range \
  '<range start="192.168.122.2" end="192.168.122.254"/>' \
  --live --config

# Add the smaller DHCP range
sudo virsh -c qemu:///system net-update default add ip-dhcp-range \
  '<range start="192.168.122.2" end="192.168.122.99"/>' \
  --live --config

# Verify
sudo virsh -c qemu:///system net-dumpxml default

# firewall
sudo apt install ufw

# Default firewall policies
sudo ufw default deny incoming
sudo ufw default allow outgoing
sudo ufw default deny routed

# Allow libvirt DHCP
sudo ufw allow in on virbr0 to any port 67 proto udp

# Allow libvirt DNS
sudo ufw allow in on virbr0 to any port 53 proto udp
sudo ufw allow in on virbr0 to any port 53 proto tcp

# Allow virtual machines to initiate routed connections
sudo ufw route allow in on virbr0 from 192.168.122.0/24 to any

# Enable firewall logging
sudo ufw logging low

# Enable firewall persistently
sudo ufw enable

# Verify
sudo ufw status verbose

# mask sleep and hibernate
sudo systemctl mask sleep.target suspend.target hibernate.target hybrid-sleep.target

# Configure Kubernetes v1.36 repository
sudo install -d -m 0755 /etc/apt/keyrings

wget -qO- https://pkgs.k8s.io/core:/stable:/v1.36/deb/Release.key \
    | sudo gpg --batch --yes --dearmor \
      -o /etc/apt/keyrings/kubernetes.gpg

echo 'deb [signed-by=/etc/apt/keyrings/kubernetes.gpg] https://pkgs.k8s.io/core:/stable:/v1.36/deb/ /' \
    | sudo tee /etc/apt/sources.list.d/kubernetes.list

# Configure Microsoft VS Code repository
wget -qO- https://packages.microsoft.com/keys/microsoft.asc \
    | sudo gpg --batch --yes --dearmor \
      -o /usr/share/keyrings/microsoft.gpg

sudo tee /etc/apt/sources.list.d/vscode.sources > /dev/null <<EOF
Types: deb
URIs: https://packages.microsoft.com/repos/code
Suites: stable
Components: main
Architectures: amd64
Signed-By: /usr/share/keyrings/microsoft.gpg
EOF

# Ensure keyrings are readable by APT
sudo chmod 644 \
    /etc/apt/keyrings/kubernetes.gpg \
    /usr/share/keyrings/microsoft.gpg

# Update package repositories
sudo apt update

# Install development workstation packages
sudo apt install \
    git vim neovim curl wget make cmake fastfetch \
    sqlite3 nasm glpk-utils \
    gcc g++ clang \
    openjdk-25-jdk maven \
    dotnet-sdk-10.0 \
    golang-go r-base octave ghc \
    python3-scipy \
    texlive texlive-latex-extra texlive-science \
    xauth \
    build-essential pkg-config gdb \
    python3-dev python3-pip python3-venv \
    libsqlite3-dev libglpk-dev \
    ca-certificates gnupg \
    kubectl code \
    texstudio \
    yabasic basic256 \
    vlc ubuntu-restricted-extras \
    drawing


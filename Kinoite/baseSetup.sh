#!/usr/bin/bash

sudo rpm-ostree install \
    lm_sensors \
    distrobox \
    fastfetch \
    git \
    vim \
    neovim \
    qemu-kvm \
    libvirt-daemon-config-network \
    libvirt-daemon-kvm \
    virt-install \
    virt-manager \
    virt-viewer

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
    org.kde.kate \
    org.gnome.gedit \
    org.fedoraproject.MediaWriter \
    se.sjoerd.Graphs \
    io.dbeaver.DBeaverCommunity \
    io.podman_desktop.PodmanDesktop \
    org.kde.marknote \
    org.kde.drawy \
    org.gnome.Snapshot \
    org.remmina.Remmina

# Disable OpenSSH server and socket activation
for unit in sshd.service sshd.socket; do
    if systemctl cat "$unit" &>/dev/null; then
        sudo systemctl disable --now "$unit"
    fi
done

echo "===== SSH SERVER ====="
systemctl is-enabled sshd.service sshd.socket 2>&1
systemctl is-active sshd.service sshd.socket 2>&1

# virt manager
sudo systemctl enable --now virtqemud.socket virtnetworkd.socket virtstoraged.socket virtnodedevd.socket virtsecretd.socket virtnwfilterd.socket virtinterfaced.socket
sudo virsh net-start default
sudo virsh net-autostart default

# flatpak access control
flatpak override --user \
  --filesystem=/var/home/wmortl/VMs/DOS:rw \
  io.github.dosbox-staging
flatpak override --user --show


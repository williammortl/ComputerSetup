#!/usr/bin/bash

set -euo pipefail
export DEBIAN_FRONTEND=noninteractive

disable_and_mask() {
  for unit in "$@"; do
    systemctl disable --now "$unit" 2>/dev/null || true
    systemctl mask "$unit" 2>/dev/null || true
  done
}

# 1. Full OS upgrade (safe now that GPU P8 idle & ConnectX-7 power-down are active)
sudo apt update
sudo apt dist-upgrade -y

# 2. Lock strictly headless target, disable sleep/suspend, mask boot-delay wait-online
systemctl set-default multi-user.target
disable_and_mask \
  sleep.target \
  suspend.target \
  hibernate.target \
  hybrid-sleep.target \
  systemd-networkd-wait-online.service

# 3. Disable all automatic & background APT updates
disable_and_mask \
  unattended-upgrades.service \
  apt-daily.timer \
  apt-daily-upgrade.timer \
  apt-daily.service \
  apt-daily-upgrade.service

cat <<'EOF' > /etc/apt/apt.conf.d/99-disable-auto-updates
APT::Periodic::Enable "0";
APT::Periodic::Update-Package-Lists "0";
APT::Periodic::Download-Upgradeable-Packages "0";
APT::Periodic::AutocleanInterval "0";
APT::Periodic::Unattended-Upgrade "0";
EOF

# 4. Disable cloud-init, MOTD phone-home, Ubuntu Pro background timers & crash reporting
mkdir -p /etc/cloud
touch /etc/cloud/cloud-init.disabled

disable_and_mask \
  motd-news.timer \
  motd-news.service \
  ua-timer.timer \
  esm-cache.service \
  apt-news.service \
  apport.service

# 5. Check UEFI/EC/PD firmware via LVFS (does not auto-reboot)
sudo apt install -y fwupd
sudo fwupdmgr refresh --force || true
sudo fwupdmgr get-updates || true

sudo reboot

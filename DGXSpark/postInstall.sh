#!/usr/bin/bash

set -euo pipefail
export DEBIAN_FRONTEND=noninteractive

# 1. Install GB10 HWE kernel/tuning + Canonical-signed headless R580 LTS open driver
sudo apt update
sudo apt install -y \
  hwe-dgx-gb10-meta \
  nvidia-headless-no-dkms-580-open \
  nvidia-utils-580 \
  linux-modules-nvidia-580-open-nvidia
sudo reboot

# 2. Install ConnectX-7 PCIe hotplug power-down package (~15-18W idle savings)
CX7_DEB="/tmp/dgx-spark-mlnx-hotplug_26.01-1_all.deb"
wget -qO "$CX7_DEB" \
  "https://repo.download.nvidia.com/baseos/ubuntu/noble/arm64/pool/dgx/d/dgx-spark-mlnx-hotplug/dgx-spark-mlnx-hotplug_26.01-1_all.deb"
sudo dpkg -i "$CX7_DEB" || apt-get install -f -y
rm -f "$CX7_DEB"

# Confirm hotplug enablement flag exists and refresh initramfs
mkdir -p /etc/nvidia
[ -f /etc/nvidia/cx7-hotplug-enabled ] || touch /etc/nvidia/cx7-hotplug-enabled
sudo update-initramfs -u

# 3. Disable Kernel Kexec HandOver (prevents RDMA memory-pinning faults under pressure)
if ! grep -rq 'kho=off' /etc/default/grub /etc/default/grub.d/ 2>/dev/null; then
  cat <<'EOF' > /etc/default/grub.d/99-kho-off.cfg
GRUB_CMDLINE_LINUX_DEFAULT="$GRUB_CMDLINE_LINUX_DEFAULT kho=off"
EOF
fi
sudo update-grub

# 4. Reboot IMMEDIATELY to engage GPU P8 idle, ConnectX-7 power-down, and kho=off
sudo reboot


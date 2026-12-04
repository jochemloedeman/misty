#!/usr/bin/env bash
# Enables unattended upgrades for Ubuntu, Docker and Tailscale, and Tailscale auto-update.
# Idempotent. Run as root on the host.
set -euo pipefail

export DEBIAN_FRONTEND=noninteractive
apt-get update
apt-get install -y unattended-upgrades

cat > /etc/apt/apt.conf.d/20auto-upgrades <<'CONF'
APT::Periodic::Update-Package-Lists "1";
APT::Periodic::Unattended-Upgrade "1";
CONF

cat > /etc/apt/apt.conf.d/52misty-unattended-upgrades <<'CONF'
Unattended-Upgrade::Origins-Pattern {
        "origin=Docker,archive=${distro_codename}";
        "origin=Tailscale";
};
Unattended-Upgrade::Automatic-Reboot "true";
Unattended-Upgrade::Automatic-Reboot-Time "04:00";
CONF

tailscale set --auto-update

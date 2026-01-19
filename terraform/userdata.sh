#!/usr/bin/env bash
set -euo pipefail

export DEBIAN_FRONTEND=noninteractive

# ---- base ----
apt-get update -y
apt-get upgrade -y

# ---- user ----
if ! id escritorio >/dev/null 2>&1; then
  adduser --disabled-password --gecos "" escritorio
  usermod -aG sudo escritorio
fi

# ---- desktop (XFCE + lightdm) ----
apt-get install -y xfce4 xfce4-goodies lightdm dbus-x11 x11-xserver-utils

# set XFCE as default session for the user
echo "xfce4-session" > /home/escritorio/.xsession
chown escritorio:escritorio /home/escritorio/.xsession

# ensure lightdm starts
systemctl enable lightdm
systemctl restart lightdm || true

# ---- browser (Chromium) ----
apt-get install -y chromium-browser fonts-liberation

# ---- NICE DCV (Ubuntu 22.04) ----
wget -qO - https://d1uj6qtbmh3dt5.cloudfront.net/NICE-GPG-KEY \
  | gpg --dearmor > /usr/share/keyrings/nice-dcv.gpg

echo "deb [signed-by=/usr/share/keyrings/nice-dcv.gpg] https://d1uj6qtbmh3dt5.cloudfront.net/ubuntu jammy main" \
  > /etc/apt/sources.list.d/nice-dcv.list

apt-get update -y
apt-get install -y nice-dcv-server nice-dcv-web-viewer

# ---- DCV configuration ----
mkdir -p /etc/dcv
cat > /etc/dcv/dcv.conf <<'EOF'
[session-management]
create-session = true

[security]
authentication = system

[connectivity]
web-port = 8443
EOF

# allow user to create sessions
usermod -aG dcv escritorio

# enable and start DCV
systemctl enable dcvserver
systemctl restart dcvserver

# ---- permissions ----
usermod -aG video escritorio

# ---- cleanup ----
apt-get clean
rm -rf /var/lib/apt/lists/*

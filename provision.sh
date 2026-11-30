#!/bin/sh
# Set up a fresh Armbian/Debian box as a Tailscale exit node.
# Usage: sudo TS_KEY=tskey-auth-... sh provision.sh <hostname>
set -e
[ -n "$TS_KEY" ] || { echo "TS_KEY is not set"; exit 1; }
[ -n "$1" ] || { echo "usage: TS_KEY=... sh provision.sh <hostname>"; exit 1; }

apt-get update && apt-get install -y unattended-upgrades curl
curl -fsSL https://tailscale.com/install.sh | sh
printf 'net.ipv4.ip_forward=1\nnet.ipv6.conf.all.forwarding=1\n' > /etc/sysctl.d/99-tailscale.conf
sysctl --system
tailscale up --authkey="$TS_KEY" --advertise-exit-node --ssh --hostname="$1"

#!/bin/sh
# Turn a DietPi (or other Debian) box into a Tailscale exit node tagged tag:homebox.
# Run as root after DietPi's first-time setup has finished. Prints a login link to open.
# Usage: sh provision.sh <hostname>
set -e
[ -n "$1" ] || { echo "usage: sh provision.sh <hostname>"; exit 1; }

[ -x /boot/dietpi/func/change_hostname ] && /boot/dietpi/func/change_hostname "$1" || hostnamectl set-hostname "$1"
export DEBIAN_FRONTEND=noninteractive
apt-get update && apt-get install -y unattended-upgrades curl
# DietPi masks the daily apt timers, which stops security updates from installing
systemctl unmask apt-daily.timer apt-daily-upgrade.timer apt-daily.service apt-daily-upgrade.service
systemctl enable --now apt-daily.timer apt-daily-upgrade.timer
curl -fsSL https://tailscale.com/install.sh | sh
# accept_ra=2 keeps the box's IPv6 address after forwarding is turned on
printf 'net.ipv4.ip_forward=1\nnet.ipv6.conf.all.forwarding=1\nnet.ipv6.conf.all.accept_ra=2\nnet.ipv6.conf.default.accept_ra=2\nnet.ipv6.conf.eth0.accept_ra=2\n' > /etc/sysctl.d/99-tailscale.conf
sysctl --system
tailscale up --advertise-exit-node --advertise-tags=tag:homebox --hostname="$1"

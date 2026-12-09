# Home VPN Boxes

Small always-on boxes left at friends' and family's houses. Each one joins a private Tailscale network (WireGuard encryption) and acts as an exit node, so any of my devices can route traffic through that house, or move files between houses.

Goal: 3 to 5 identical boxes, about $57 each, set up by one script.

## Decisions

| Question | Decision | Why |
|---|---|---|
| VPN software | Tailscale | WireGuard encryption, works behind home routers without port forwarding, handles keys. Free plan covers 100 devices. |
| Self-hosted control server | Not now. Headscale later if wanted. | The boxes stay the same if I switch. |
| Board | Orange Pi Zero 3, 1GB | Gigabit ethernet on the board, roughly 150 to 300 Mbps over the VPN. Cheaper than any new prebuilt. |
| OS | DietPi (Debian Bookworm based) | Small, good support for the H618 chip, and it boots from a USB card reader. |
| Case | 3D printed on the A1 mini | See [Case](#case) below. |
| ESP32 | Rejected | Only a few Mbps of WireGuard, no Tailscale client, too little memory to route traffic. |
| Raspberry Pi Zero 2 W | Rejected | Needs a USB ethernet adapter (about 100 Mbps max), ends up the same price and slower. |
| Custom circuit board | Rejected | Only saves money at hundreds of units. |
| Used Dell Wyse 3040 thin client | Backup option | $25 to $40 on eBay with case and power supply. Cheaper, but bigger and no printed case. Same setup script works. |

## Parts per box

![Orange Pi Zero 3 with labeled ports](orange-pi-zero-3.jpg)

| Part | Source | Cost |
|---|---|---|
| Orange Pi Zero 3, "1GB+Power Supply" option | [Amazon listing](https://www.amazon.com/dp/B0H6HL19Q6), sold by Orange Pi. Pick the "1GB+Power Supply" size. | $46.99 |
| microSD card, 8 GB or larger, name brand | Spares at home | $0 (high-endurance 32 GB is about $10 if one is needed) |
| Short ethernet cable (1 to 3 ft) | | ~$3 |
| Printed case | A1 mini | <$1 |

Also needed once: a microSD card reader for the PC, if the PC has no slot.

Not needed: monitor, keyboard, micro-HDMI cable (setup is over SSH), fans or heatsinks (add a $2 stick-on heatsink only for a hot location).

## Case

For boards that boot from a USB card reader, print the longer case instead. See [the case comparison](../hardware/case/README.md). The rest of this section is about the original case.

Print file: [`hardware/case/orange-pi-zero-3-case.stl`](../hardware/case/orange-pi-zero-3-case.stl). All 7 parts are already laid flat and fit on the 170 x 170 mm bed of an A1 mini: the box, the lid (its side hooks lock into grooves in the walls), 4 spacers for the board's mounting posts, and a bar that sits in the vertical slot on the front.

![Case parts, exploded view](case-original-exploded.png)

Print layout:

![Case parts laid out on the print bed](case-original-print-plate.png)

## Before using spare SD cards

Test each card with H2testw (free, Windows) to catch fake capacity or bad storage. Throw out any card that reports errors. The SD card is the part most likely to fail in a box that runs 24/7.

## Tailscale account setup (once)

Done on 2026-12-09. In the access policy (Access controls > JSON editor):

1. `tagOwners` has `"tag:homebox": ["autogroup:admin"]`. Tagged devices never have their login expire, so a box won't fall off the network after 6 months.
2. The general access rule lists `autogroup:member`, `tag:ci` and `tag:github` as sources instead of `*`. My devices can reach the boxes and use them as exit nodes, but a box can't open connections to my other devices.

## Building each box

The OS is now DietPi (Bookworm, Orange Pi Zero 3 image), booting from a microSD card in a USB reader.

1. Flash DietPi onto the card. Plug the box into my own router with ethernet and power and find its IP on the router page.
2. SSH in as `root` / `dietpi`. DietPi's first-time setup runs on first login (updates, takes about 5 minutes).
3. Set a new password for `root` and `dietpi`. Write it in `logins.txt` in this repo (ignored by git) and in `C:\my_files\my_docs\vpn_device_logins.txt`.
4. Copy `provision.sh` from this repo to the box and run `sh provision.sh vpn-3`. Open the login link it prints.
5. In the Tailscale admin page, Machines > `...` > Edit exit node, tick it and save.
6. Pull the power, plug it back in, and check it comes back online in Tailscale.
7. Label the case with the hostname.

| Box | Board | Hostname |
|---|---|---|
| 1 | MAC 02:00:dc:65:9d:77 | vpn-1 |
| 2 | MAC 02:00:35:dd:cf:0f | vpn-2 |

Do not clone one finished SD card onto the others. Every copy would carry the same Tailscale identity and they would conflict. Run the script on each box.

## Dropping off a box

The person plugs in power and an ethernet cable to their router. Nothing else.

After it is installed, run `tailscale status` from any of my devices. The box should show `direct`. If it shows `relay`, traffic goes through Tailscale's relay servers and is slow: forward UDP port 41641 on that house's router to the box.

## What limits speed

1. **That house's upload speed.** Most US cable plans upload at only 20 to 50 Mbps. Check with speedtest.net before deciding where a box goes.
2. **Relayed vs direct connections** (see above).
3. **Wi-Fi.** Always use ethernet.

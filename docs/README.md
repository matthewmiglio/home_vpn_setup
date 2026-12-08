# Home VPN Boxes

Small always-on boxes left at friends' and family's houses. Each one joins a private Tailscale network (WireGuard encryption) and acts as an exit node, so any of my devices can route traffic through that house, or move files between houses.

Goal: 3 to 5 identical boxes, about $57 each, set up by one script.

## Decisions

| Question | Decision | Why |
|---|---|---|
| VPN software | Tailscale | WireGuard encryption, works behind home routers without port forwarding, handles keys. Free plan covers 100 devices. |
| Self-hosted control server | Not now. Headscale later if wanted. | The boxes stay the same if I switch. |
| Board | Orange Pi Zero 3, 1GB | Gigabit ethernet on the board, roughly 150 to 300 Mbps over the VPN. Cheaper than any new prebuilt. |
| OS | Armbian (Debian based) | Good support for the H618 chip. |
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

1. In the Tailscale admin page, add a tag `tag:homebox` to the access policy (`tagOwners`).
2. Create a **reusable, tagged** auth key with `tag:homebox`. Tagged devices never have their key expire, so a box won't fall off the network after 6 months.
3. Optional: add an `autoApprovers` rule so exit nodes from `tag:homebox` are approved automatically.

## Building each box

1. Flash Armbian (Debian, minimal/server image for Orange Pi Zero 3) onto the SD card.
2. Plug the box into my own router with ethernet and power. Find its IP on the router page and SSH in (Armbian asks for a new root password and user on first login).
3. Copy `provision.sh` from this repo to the box and run:

   ```sh
   sudo TS_KEY=tskey-auth-... sh provision.sh moms-house
   ```

4. Approve the exit node in the Tailscale admin page (unless auto-approval is set up).
5. Label the case with the hostname.

Do not clone one finished SD card onto the others. Every copy would carry the same Tailscale identity and they would conflict. Run the script on each box.

## Dropping off a box

The person plugs in power and an ethernet cable to their router. Nothing else.

After it is installed, run `tailscale status` from any of my devices. The box should show `direct`. If it shows `relay`, traffic goes through Tailscale's relay servers and is slow: forward UDP port 41641 on that house's router to the box.

## What limits speed

1. **That house's upload speed.** Most US cable plans upload at only 20 to 50 Mbps. Check with speedtest.net before deciding where a box goes.
2. **Relayed vs direct connections** (see above).
3. **Wi-Fi.** Always use ethernet.

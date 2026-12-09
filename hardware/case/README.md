# Orange Pi Zero 3 cases

**Which one to print:** if the board boots from a microSD card in a USB reader, print the USB reader case. If it boots from its own SD slot, print the original.

| | Original | USB reader case |
|---|---|---|
| Print file | `orange-pi-zero-3-case.stl` | `orange-pi-zero-3-case-usb-reader.stl` |
| Boots from | The board's own microSD slot | A microSD card in a USB reader (both current boards, because their SD slots are damaged) |
| Outside size | 63 x 54.5 x 27.6 mm | 63 x 119.5 x 35.6 mm (8 mm taller inside than the original) |
| USB reader | Sticks out of the side | Inside, in a second compartment behind a divider |
| Cables | Plug in at the outside wall | Pass through two slots in the end wall (7 mm ethernet, 5 mm power) and plug in inside |
| SD card opening | Yes | Closed |
| HDMI | Reachable from outside | Inside, slide the lid off to reach it |
| Lid | Solid | Longer, with vents over the board |
| Holding the board | Posts with 4 printed spacers | 4 M2 x 6 mm screws and nuts. 2.8 mm holes, recessed 5.4 x 2 mm underneath |
| Status light slot and bar | Yes | Removed |
| Printed parts | 7 | 2 (box and lid) |

Both fit on the A1 mini. The USB reader case had not been test printed as of 2026-12-08.

## USB reader case

![USB reader case in Blender, showing the divider and cable slots](../../docs/case-usb-reader.png)

Made for a reader with a 37.5 x 9.3 x 17.2 mm body and an 11.5 mm USB-C plug on its far end. There is 12 mm of spare length so the reader can be unplugged while the board is screwed in.

To assemble: screw the board down, plug in the reader, ethernet and power, drop the cables into the end slots, then slide the lid on from the cable end.

This is version 4 of the design. The picture above shows version 3, which was 8 mm shorter. The script that generates it is `E:\my_files\3d-prints\orange-pi-zero-case\models\build_v4.py`, and it uses the original STL in this folder as its starting point.

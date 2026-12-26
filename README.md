# 8BitDo Ultimate 2.4G (81HA): direct Bluetooth to Nintendo Switch

An unofficial patch that lets the **8BitDo Ultimate 2.4G Wireless Controller** connect straight to a Nintendo Switch over Bluetooth, **without the USB dongle**. The stock firmware does not offer this.

🇮🇹 [Istruzioni in italiano](README.it.md)

> **Experimental. Use at your own risk.** It has been tested on **one controller and one Nintendo Switch 1**. Flashing modified firmware can make a controller unusable and may void the warranty. This project is not affiliated with 8BitDo or Nintendo.

## Compatibility

| | |
|---|---|
| Controller | Ultimate 2.4G Wireless, model **81HA**, with the **X/D** slider |
| Base firmware | official **2.04** only (checked by SHA-256) |
| Console | tested on Switch 1; Switch 2 not tested |

**Do not** use it on the Ultimate Bluetooth, Ultimate 2C, Ultimate C, 3-mode or any other model: the hardware is different.

## Status

- Works: pairing, stable connection, automatic reconnection after the console sleeps, buttons (A/B and X/Y placed as they are with the dongle).
- Not verified: very long sessions, waking the console, rumble, motion controls.
- The normal dongle mode still works.

## What you need

- Python 3 (no extra packages) and the official Windows *8BitDo Firmware Updater*.
- Your own copy of the official firmware. **This repository contains no firmware**, only the changed bytes.

## Install

1. In the official updater, install the official 2.04 once. **Learn the recovery procedure below while everything is stock.**
2. The updater keeps the downloaded file in its `updateFile` folder, as a `.dat` of 356,380 bytes. Copy it somewhere safe as `official.dat`.
3. Create the patched file. The script stops if the input is not the exact expected file:

   ```
   python patch.py official.dat patched.dat
   ```
4. Close the updater. Replace the `.dat` in `updateFile` with `patched.dat`, keeping the original file name.
5. Turn the controller off (hold **Home** for about 8 seconds). Hold **only L1 + R1**, plug in the USB cable, and release after 2 seconds. It should appear as `8BitDo Boot` (`2DC8:3208`).
6. In the updater choose **Ultimate 2.4g**, then **V2.04**, and update. The updater still shows 2.04.
7. Put `official.dat` back in `updateFile` under the same name, so that a later recovery really installs the official firmware.

## Use

1. Slider on **D**: hold **Profile** for about 5 seconds until you feel **one** vibration (Bluetooth on). Two vibrations mean 2.4G.
2. Slider on **X**.
3. On the Switch open *Controllers > Change Grip/Order*, then hold **Star** for about 3 seconds.
4. Do not hold Star while playing: it drops the connection.

Back to the dongle: slider on **D**, hold **Profile** for about 5 seconds until you feel two vibrations.

## Recovery

Controller off, hold **only L1 + R1**, plug in the cable, release after 2 seconds, then install the official 2.04 with the official updater. If it is not detected, try another USB port. The patch does not touch the bootloader area of the file. Recovery was tested from a powered-off controller, not from one frozen while powered on.

## How it works

The controller uses a JieLi AC695x/BR23 chip. Its firmware already contains a dormant responder for Switch commands. See [TECHNICAL.md](TECHNICAL.md).

## Credits

- [yoyicue/chitu-pro2-cfw](https://github.com/yoyicue/chitu-pro2-cfw): its notes on short sniff intervals on the same chip family suggested the connection stability fix.
- The analysis and the patch were made with the help of Claude (Anthropic).

## License

The script and documentation are under the [MIT License](LICENSE). The official firmware belongs to 8BitDo and is not distributed here.

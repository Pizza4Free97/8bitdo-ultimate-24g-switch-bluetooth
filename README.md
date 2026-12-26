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

## Install

You need Windows, the official *8BitDo Firmware Updater* and a USB cable. **This repository contains no firmware**, only the changed bytes.

### Step 1: install the official 2.04 once

1. Turn the controller off (hold **Home** for about 8 seconds).
2. Hold **only L1 + R1**, plug in the cable, release after 2 seconds.
3. In the 8BitDo updater choose **Ultimate 2.4g**, then **V2.04**, and update.

This downloads the official file, and it is also exactly how you go back to stock later.

Then [download this project](https://github.com/Pizza4Free97/8bitdo-ultimate-24g-switch-bluetooth/archive/refs/heads/main.zip), **extract the whole ZIP**, and choose **one** of the two methods.

### Step 2: manual method (needs Python 3)

1. Close the updater. In its `updateFile` folder, copy the `.dat` file (356,380 bytes) somewhere safe as `official.dat`.
2. Create the patched file. The script stops if the input is not the exact expected file:

   ```
   python patch.py official.dat patched.dat
   ```
3. Replace the `.dat` in `updateFile` with `patched.dat`, keeping the original file name.
4. Repeat the L1 + R1 update from step 1. The updater still shows 2.04.
5. Put `official.dat` back in `updateFile` under the original name, so that a later recovery really installs the official firmware.

### Step 2, alternative: guided installer (no Python)

Double-click **`install.bat`** and follow the window. You repeat the L1 + R1 update yourself; the installer checks and backs up the official file, puts the modified one in its place, and restores the official one at the end.

It downloads nothing, needs no administrator rights and does not write to the controller itself. Windows may show a warning because the file comes from the Internet: the code is readable in [install.ps1](install.ps1). If you close the window halfway, run it again: it puts the official file back first.

The installer is newer than the patch: its file handling was tested on copies, not yet through a complete update on a controller.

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

The scripts and documentation are under the [MIT License](LICENSE). The official firmware belongs to 8BitDo and is not distributed here.

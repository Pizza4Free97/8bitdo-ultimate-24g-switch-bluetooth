# 8BitDo Ultimate 2.4G on Nintendo Switch: connect over Bluetooth without the dongle

The **8BitDo Ultimate 2.4G Wireless Controller** (model **81HA**) is sold for PC and does not pair with a Nintendo Switch over Bluetooth out of the box. This unofficial firmware patch adds that: the controller connects **directly to the Switch, with no USB dongle**, and still works on PC with its dongle.

🇮🇹 [Istruzioni in italiano](README.it.md)

**Just want it to work on the Switch and don't mind the dongle?** You may not need this patch: see [Use it on Switch with the dongle](#use-it-on-switch-with-the-dongle-no-patch-needed).

> **Experimental. Use at your own risk.** It has been tested on **one controller and one Nintendo Switch 1**. Flashing modified firmware can make a controller unusable and may void the warranty. This project is not affiliated with 8BitDo or Nintendo.

## Which controller do you have? Check the slider first

8BitDo sold two controllers that look almost the same and are often confused. **Look at the mode slider:**

| Slider positions | Your controller | Nintendo Switch with stock firmware | This patch |
|---|---|---|---|
| **X / D** | **Ultimate 2.4G** (PC version) | only with its dongle, [see below](#use-it-on-switch-with-the-dongle-no-patch-needed) | **Yes, made for this one** |
| **Bluetooth / 2.4G** | **Ultimate Bluetooth** (Switch version) | already pairs over Bluetooth | **No, do not install it** |

The confusing part: the **Ultimate Bluetooth** also has "2.4G" on its slider, because it can use a dongle too. That does not make it the "Ultimate 2.4G". On the real Ultimate 2.4G the slider says **X** and **D**, which are two PC modes (XInput and DInput), not two types of connection.

If you have the **Bluetooth / 2.4G** slider, you need no patch: set it to Bluetooth and hold the pair button for about 3 seconds, as in the [official manual](https://manual.8bitdo.com/ultimate-bluetooth-controller/ultimate-switch-bluetooth.html). The 8BitDo FAQ calls that position "S".

Sources: 8BitDo FAQ for the [Ultimate 2.4G](https://support.8bitdo.com/faq/ultimate-2-4g-controller.html) and the [Ultimate Bluetooth](https://support.8bitdo.com/faq/ultimate-bluetooth-controller.html).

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
- The dongle still works on PC after the patch.

## Use it on Switch with the dongle (no patch needed)

This is an official 8BitDo feature of the **stock firmware**, described in the [8BitDo FAQ](https://support.8bitdo.com/faq/ultimate-2-4g-controller.html):

1. On the Switch, open *System Settings > Controllers and Sensors* and turn on **Pro Controller Wired Communication**.
2. Plug the dongle into the Switch dock and turn the controller on, with the slider on **X** or **D**.
3. Hold **only L1 (LB) + Select (-)** for about 5 seconds, until a short vibration. On our controller we held it for about 10 seconds.

According to 8BitDo, motion controls, HD rumble, amiibo and waking the console do not work this way. The same combination also resets custom button mappings, and you may have to repeat it after turning the controller off.

**Already using a modded Switch?** [MissionControl](https://github.com/ndeadly/MissionControl) lists this controller among the supported ones and changes the console instead of the controller. It needs the Atmosphère custom firmware. We have not tested it. The patch in this repository is for an **unmodified** Switch.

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

## FAQ

**Does the 8BitDo Ultimate 2.4G work on Nintendo Switch?**
Yes. With the stock firmware it works through the dongle after holding L1 + Select. With this patch it also connects over Bluetooth without the dongle.

**Why does my 8BitDo Ultimate 2.4G not pair with the Switch over Bluetooth?**
The stock firmware does not identify itself as a controller the Switch accepts. The patch adds that.

**What is the difference between the Ultimate 2.4G and the Ultimate Bluetooth?**
The Ultimate 2.4G has an **X/D** slider and is the PC version. The Ultimate Bluetooth has a **Bluetooth/2.4G** slider and is the Switch version. See [the table above](#which-controller-do-you-have-check-the-slider-first).

**Can I still use it on PC?**
Yes, with the dongle: slider on **D**, hold **Profile** for about 5 seconds until you feel two vibrations.

**Can I go back to the official firmware?**
Yes, reinstall the official 2.04 as described in [Recovery](#recovery).

**Does it work with the Ultimate Bluetooth, Ultimate 2C, Ultimate C or other 8BitDo controllers?**
No. It is only for the Ultimate 2.4G, model 81HA, with the X/D slider.

**Does it work on Switch 2 or Switch Lite?**
Not tested. If you try, please [open an issue](https://github.com/Pizza4Free97/8bitdo-ultimate-24g-switch-bluetooth/issues) and say how it went.

**Can it damage my controller?**
Flashing any modified firmware carries a risk. The patch does not touch the bootloader area of the file, and recovery was tested, but nothing is guaranteed.

## Curiosity: half-finished Switch code in the official firmware

While disassembling the official files, we found that Switch support was already partly there:

- **In the controller (2.04):** there is code that answers the Switch's Pro Controller commands over Bluetooth, but it is dormant. The firmware always selects another controller type, so that code is never used.
- **What was missing:** the Pro Controller identity shown during pairing, and the part that sends buttons and sticks to the Switch over Bluetooth.
- **There is also a Switch mode over the USB cable**, which is not usable for playing. The patch reuses its space for the new code.
- **In the dongle (1.1):** the Pro Controller mode is complete. This is the official L1 + Select feature described above.

So the patch mostly wakes up and completes what was already in the chip. We do not know why the code was left there: it could be shared with other products, or an unfinished feature. These findings come from reading the code, not from 8BitDo.

## How it works

The controller uses a JieLi AC695x/BR23 chip. Its firmware already contains a dormant responder for Switch commands. See [TECHNICAL.md](TECHNICAL.md).

## Credits

- [yoyicue/chitu-pro2-cfw](https://github.com/yoyicue/chitu-pro2-cfw): its notes on short sniff intervals on the same chip family suggested the connection stability fix.
- The analysis and the patch were made with the help of Claude (Anthropic).

## License

The scripts and documentation are under the [MIT License](LICENSE). The official firmware belongs to 8BitDo and is not distributed here.

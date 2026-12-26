# Technical notes

Addresses are runtime addresses in firmware 2.04 (81HA), found by static analysis. `file offset = address - 0x1dfc000`, plus the 28-byte `.dat` header. RAM code at `0x2000000` comes from file offset `0x47c34`. In [patch_v204.json](patch_v204.json), `offset` is the decimal position in the `.dat` (header included), while `address` and `note` are for reading only and are ignored by the scripts; `address` is the first changed byte, which can fall inside an instruction. All new behaviour depends on `gamepad_type == 0` (Switch mode), except where noted.

| Address | Change |
|---|---|
| `1e3dc68` | The saved Bluetooth state is loaded at boot with the slider on X too (before: only on D). Not limited to Switch mode. |
| `1e0b340`, `1e0b34a` | Registers the Pro Controller name, HID and PnP records when Bluetooth is on and the slider is on X. |
| `1e0efdc`-`1e0f508` | The Switch-over-cable function is replaced by the new code and records. |
| `1e0e59c` | Removes the "USB connected" check from the button packet builder. |
| RAM `2001876` | Sends buttons and sticks as Bluetooth report `A1 30`, vertical stick axes inverted, A/B and X/Y swapped. |
| RAM `200107a` | Never sends the USB-only packet `00 81 02` over Bluetooth. |
| `1e0a866`, `1e0abae` | The controller no longer asks for sniff mode: the console decides. |
| `1e37a46`, `1e37a4e` | As a slave in sniff mode, keeps the early wake-up fixed at 2 slots instead of widening the receive window. |
| `1e03c1a`, `1e03cd2`, RAM `2001254` | Acknowledges subcommands `05`, `06`, `07` and unknown ones above `22`, which were left unanswered. |
| `1e0a874`, `1e0ab52` | On supervision timeout (HCI reason 8) reconnects after 200 ms. Any other disconnection powers off as before. |

Notes:

- The file has CRC-16 checks and no signature was found. The patch already includes the updated checksums.
- The first 0x4000 payload bytes (bootloader) are unchanged.
- The stability changes were introduced together, so it is not proven which one fixed the drops.

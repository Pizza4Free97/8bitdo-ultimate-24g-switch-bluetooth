#!/usr/bin/env python3
"""Applies the Switch Bluetooth patch to YOUR copy of the official 8BitDo firmware 2.04 (81HA).

Usage: python patch.py official.dat patched.dat
No firmware is included. The input file is never modified, and nothing is sent to the controller.
"""
import hashlib
import json
import sys
from pathlib import Path


def main():
    if len(sys.argv) != 3:
        sys.exit(__doc__)
    src, dst = Path(sys.argv[1]), Path(sys.argv[2])
    p = json.loads(Path(__file__).with_name("patch_v204.json").read_text(encoding="utf-8"))
    if not src.is_file():
        sys.exit(f"File not found: {src}")
    if dst.exists():
        sys.exit(f"{dst} already exists: choose another output name.")
    data = bytearray(src.read_bytes())
    digest = hashlib.sha256(data).hexdigest()
    if digest == p["sha256_patched"]:
        sys.exit("This file is already patched.")
    if digest != p["sha256_official"]:
        sys.exit("STOP: this is not the official 81HA controller firmware 2.04.\n"
                 f"expected {p['sha256_official']}\nfound    {digest}")
    for c in p["changes"]:
        new = bytes.fromhex(c["new"])
        data[c["offset"]:c["offset"] + len(new)] = new
    if len(data) != p["size"] or hashlib.sha256(data).hexdigest() != p["sha256_patched"]:
        sys.exit("STOP: the result does not match the tested file. Nothing was written.")
    dst.write_bytes(data)
    print(f"OK: {dst}\nSHA-256 {p['sha256_patched']}")


if __name__ == "__main__":
    main()

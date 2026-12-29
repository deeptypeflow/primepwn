# primepwn

## **Note:** This is an Android/Termux (`arm64`) fork of **LukeZGD/primepwn**, based on **axi0mX/ipwndfu** and the `steaks4uce`, `limera1n`, and `SHAtter` bootrom exploits.

### Changes in this fork
* Added patches for compilation and USB OTG communication in Termux (`arm64`) on rooted Android devices.
* Disabled output buffering (`stdout`/`stderr`) so logs stream in real time when wrapped by external scripts/UI.
* Changed the `PWND` string identifier to `andra1n` for use with **andra1n**.
* `static_termux_compile.sh` applies `libirecovery-refresh-context.patch` to libirecovery so `libusb_open_with_ecid()` refreshes the libusb context/device list before opening; fixes reconnect after a USB port reset when the device re-enumerates with a new `/dev/bus/usb/...` devnum on Android.

# Credits
* **LukeZGD** — original author of `primepwn`
* **axi0mX** — `ipwndfu` implementation
* **pod2g** & **geohot** — original `steaks4uce`, `SHAtter`, and `limera1n` bootrom exploits

---

C implementation of the steaks4uce, limera1n, and SHAtter bootrom exploits, ported from ipwndfu. Also supports sending images to pwned A5/A6/A12/A13 devices.

## Features

- steaks4uce - iPod touch 2nd gen
- limera1n - iPhone 3GS, iPod touch 3rd gen
- SHAtter - A4 devices (iPad 1, iPhone 4, iPod touch 4th gen)
- Image booting on pwned A5/A6/A12/A13 devices (equivalent to `ipwndfu -l` / `usbliter8ctl boot`)

## Building

`gcc primepwn.c -o primepwn -lirecovery-1.0` (or see `compile.sh`)

## Usage

#### Run exploit for the connected device

```
./primepwn
```

#### Send an image to a device in pwned DFU mode

```
./primepwn <image>
```

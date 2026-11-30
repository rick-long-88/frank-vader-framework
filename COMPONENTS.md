# Component inventory

The framework pins each upstream repository to one commit. Nothing is built,
flashed, or merged automatically. Build and flash only the component that
matches the board in front of you.

| Component | Path | Pinned commit | Build system | Status in this checkout |
| --- | --- | --- | --- | --- |
| Bruce | `components/bruce` | `2b6ba4d490bfcf94ce2574c6154537dbd5838c3d` (`1.17`) | PlatformIO | Full source tree, 1496 tracked files |
| HaleHound-CYD | `components/halehound-cyd` | `5870db62d2f58a70bb7ad195d7cf7f63ee7d8f9d` (`v4.1.6`) | Documented as PlatformIO | Documentation and release pointers only, 3 tracked files |
| TagTinker | `components/tagtinker` | `a906ed32ce025d9b350ec6e7f533d093be9be2b1` | Makefile + ufbt / ESP-IDF / Node | Source tree, 79 tracked files |
| ESP32-BlueJammer | `components/esp32-bluejammer` | `8fbdcab151f368abde999700a8940c7bf35d445e` | Prebuilt binaries | Binaries, docs, and 3D files, 42 tracked files |
| ESP32Marauder | `components/esp32marauder` | `d9197cf063cede379104ca8673c2d952d66575a3` (`nightly_d9197cf`) | PlatformIO | Source tree, 717 tracked files; config defines a native test env |
| LCD-show | `components/lcd-show` | `a36c00a55e11f0de3b4be0e66f0a2cec47076e23` | Raspberry Pi shell scripts | Display driver scripts, 235 tracked files |

## Bruce

Role: main firmware base for Frank Vader.

From `components/bruce`:

```bash
pio run
```

The Frank Vader menu sprite, Bruce Force profiles, and the
`fv_n16r8_displayg` Display-G environment are not in this pinned upstream
commit. They are in [PR #3153](https://github.com/BruceDevices/firmware/pull/3153).
Confirm the board, chip, and display before flashing any Bruce image. The
`fv_n16r8_displayg` build maps Display-G logic to 3.3 V only; never feed its
logic inputs 5 V.

## HaleHound-CYD

Role: CYD / BLE research reference.

The pinned checkout contains `README.md`, `LICENSE`, and `.github`. It does not
contain a root `platformio.ini` or build sources. The upstream README documents
a browser flasher and these PlatformIO commands:

```bash
pio run -e esp32-cyd --target upload
pio run -e esp32-e32r35t --target upload
pio run -e esp32-e32r28t --target upload
pio run -e esp32-cyd-hat --target upload
```

Do not run those commands against this submodule checkout; fetch a source-bearing
upstream ref first if a local build is needed.

## TagTinker

Role: Flipper Zero infrared ESL research companion. Requires a Flipper Zero,
not an ESP32.

From `components/tagtinker`:

```bash
make setup
make build-all
make build-fap
make build-esp
make flash-esp ESP_PORT=/dev/cu.usbserial-XXXX
make serve-web
```

`make setup` creates `.venv/` with ufbt and installs the web worker packages.
ESP32-S2 devboard builds need ESP-IDF v5.2. Test only tags you own or are
allowed to test; removing a tag's battery can permanently erase its
programming.

## ESP32-BlueJammer

Role: 2.4 GHz disruption reference. Not merged into Bruce.

This checkout contains prebuilt firmware binaries under `Firmware_Files/`, plus
hardware docs and 3D case files. There is no source build tree here. Use the
upstream web flasher or the matching binary only on hardware you own in a
controlled, authorized test setup. Jamming is illegal outside that context.

## ESP32Marauder

Role: WiFi / Bluetooth security suite reference. Not merged into Bruce.

From `components/esp32marauder`, the pinned `platformio.ini` defines a `native`
unit-test environment:

```bash
pio test -e native
```

The firmware images are distributed as upstream releases. Authorized use only:
test networks and devices you own or have written permission to test.

## LCD-show

Role: Raspberry Pi LCD driver and display configuration reference. Not an
ESP32 firmware and not part of the Bruce build.

The pinned checkout holds `*-show` scripts for many GoodTFT / LCDwiki panels,
plus `rotate.sh`, `system_config.sh`, backup/restore helpers, and bundled
Raspberry Pi framebuffer packages. It is useful as a wiring and init-order
reference for SPI LCD panels, but its scripts target Raspberry Pi OS and can
rewrite boot configuration. Do not run them on the ESP32-S3 or on the Bruce
firmware checkout.

There is no PlatformIO environment here. Any display change for Frank Vader
still belongs in the `fv_n16r8_displayg` Bruce environment and its TFT_eSPI
driver files, not in this submodule.

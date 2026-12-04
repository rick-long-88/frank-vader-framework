# Frank Vader Framework

Umbrella workspace for the firmware projects that make up the Frank Vader
toolkit. Each upstream project is tracked as a git submodule, so it keeps its
own history, license, build system, and target hardware.

This is a source framework, not a single merged firmware image. These projects
target different boards, SDKs, and radios. The framework gives them one place
to live, one place to document them, and one place to sync them.

## Components

| Path | Upstream | Role |
| --- | --- | --- |
| `components/bruce` | [BruceDevices/firmware](https://github.com/BruceDevices/firmware) | Main firmware base for the Frank Vader build |
| `components/halehound-cyd` | [JesseCHale/HaleHound-CYD](https://github.com/JesseCHale/HaleHound-CYD) | CYD / BLE research reference |
| `components/tagtinker` | [i12bp8/TagTinker](https://github.com/i12bp8/TagTinker) | Flipper Zero infrared ESL research tool |
| `components/esp32-bluejammer` | [EmenstaNougat/ESP32-BlueJammer](https://github.com/EmenstaNougat/ESP32-BlueJammer) | 2.4 GHz disruption reference |
| `components/esp32marauder` | [justcallmekoko/ESP32Marauder](https://github.com/justcallmekoko/ESP32Marauder) | WiFi / Bluetooth security suite reference |
| `components/lcd-show` | [goodtft/LCD-show](https://github.com/goodtft/LCD-show) | Raspberry Pi LCD driver / display configuration reference |

See [COMPONENTS.md](COMPONENTS.md) for pinned commits, build commands, and
component-specific safety notes.

## Safety

Only flash a device after confirming its exact board, chip, and display.
Flashing the wrong image can permanently damage the device. Authorized use
only: use this firmware on hardware and networks you own or have written
permission to test.

This framework does not merge radio disruptive or offensive capability into
the Bruce firmware. Jamming is illegal in most jurisdictions, and no component
here may be used outside an authorized, controlled test environment.

## Quick start

```bash
git clone --recurse-submodules <repo-url> frank-vader-framework
cd frank-vader-framework
./scripts/status.sh
```

If the workspace was cloned without submodules:

```bash
./scripts/bootstrap.sh
```

## Helper scripts

| Script | What it does |
| --- | --- |
| `scripts/bootstrap.sh` | Initializes and updates all submodules recursively |
| `scripts/status.sh` | Prints the framework HEAD and each submodule's commit, branch, and dirty state |
| `scripts/check-updates.sh` | Fetches the framework and every submodule, then shows pinned commits |
| `scripts/verify.py` | Checks that `manifest.json` matches the checked-out submodule commits |

## Frank Vader firmware base

The Frank Vader Bruce changes (menu sprite, Bruce Force build profiles, and
the Display-G `fv_n16r8_displayg` environment) are tracked in pull request
[#3153](https://github.com/BruceDevices/firmware/pull/3153). The
`components/bruce` submodule here is pinned to upstream `1.17`; it does not
automatically include that reviewed work.

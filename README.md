# Frank Vader Framework

Umbrella workspace for the firmware projects that make up the Frank Vader
toolkit. The component repositories are tracked as git submodules so each
project keeps its own history, license, build system, and target hardware.

This is a framework, not a single merged firmware image. The component
projects use different microcontrollers, SDKs, and build pipelines. The
framework gives them one place to live, one place to document them, and one
place to sync them.

## Safety

Only flash a device after confirming its exact board, chip, and display.
Flashing the wrong image can permanently damage the device. Authorized use
only: use this firmware on hardware and networks you own or have written
permission to test.

Component inventory and build notes are added as the repositories are
attached.

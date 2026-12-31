# Build host and workflow

## Target

- Device: Motorola Moto G62 5G (`rhodei`)
- Platform: Qualcomm SM6375 / Snapdragon 695
- ROM: Lunaris AOSP Android 16, source branch `16.2`
- Intended variant: GMS
- Maintainer label: Dileep Pal

## Host preparation

Use a supported 64-bit Linux build host with the current Android build dependencies, a recent Git, Python 3, Google's `repo` launcher, sufficient RAM, and ample free disk space. Follow the exact host requirements documented by the Lunaris source.

## Setup

The root-level `build-rom.sh` initializes and syncs the source and local device manifest. It intentionally stops before compilation while the imported device tree still depends on InfinityX-specific product configuration.

## GMS

The GMS flag must be set in the final Lunaris-compatible product configuration using the flag supported by the selected Lunaris source revision. Do not add GMS flags to a makefile that is not inherited by the actual product. The source's build documentation should be treated as authoritative.

## Current limitation

There is no verified Lunaris-compatible Rhodei lunch target yet. Do not run a guessed lunch target or assume that `lineage_rhodei-bp4a-userdebug` exists. Complete the product port and inspect `AndroidProducts.mk` first.

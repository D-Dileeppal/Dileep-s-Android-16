# Lunaris AOSP — Motorola Moto G62 5G (rhodei)

**Maintainer:** Dileep Pal  
**Target source branch:** [Lunaris AOSP `16.2`](https://github.com/Lunaris-AOSP/android/tree/16.2)  
**Intended release:** Android 16 / v3.15 (release tag not independently confirmed here)  
**Intended variant:** GMS  
**Device:** Motorola Moto G62 5G — `rhodei` / Qualcomm SM6375

## Repository branch

Use: `lunaris-rhodei-gms`

## Files

- `build-rom.sh` — source sync and compatibility preflight
- `manifests/rhodei.xml` — verified Rhodei source repository references
- `docs/BUILD.md` — host and build workflow notes
- `docs/STATUS.md` — verified source branches and current blocker
- `docs/DOLBY.md` — Dolby integration and device validation checklist

## Current status

The upstream Lunaris source repository and the selected Rhodei device repositories were found. However, the selected Rhodei device tree currently inherits InfinityX-specific product configuration (`vendor/infinity/config/common_full_phone.mk`) and exposes `infinity_rhodei`, not a confirmed Lunaris product. The setup script therefore stops before compilation instead of giving a misleading build command.

**This repository is not yet a completed ROM port, and no successful ROM ZIP has been produced.** The product makefile and device-tree integration must be adapted and tested first.

Dolby source is referenced separately. Syncing the source does not prove Dolby works; see `docs/DOLBY.md`.

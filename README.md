# Lunaris AOSP — Motorola Moto G62 5G (rhodei)

**Maintainer:** Dileep Pal  
**Target:** Android 16 / Lunaris AOSP v3.15  
**Build variant:** GMS (Google Apps)  
**Device:** Motorola Moto G62 5G — rhodei / Snapdragon 695

## Project status

This repository contains the build setup and device integration plan. A successful build is **not** guaranteed until the upstream Lunaris manifest, device tree, kernel, vendor blobs, and Dolby dependencies are verified for the exact Android 16 branch.

## Planned layout

- `build-rom.sh` — reproducible build entry point
- `manifests/rhodei.xml` — local device manifest (only verified repositories)
- `device/` — device-tree integration notes
- `vendor/` — proprietary vendor dependency notes
- `dolby/` — Dolby integration notes and source attribution
- `docs/` — setup and troubleshooting

## Important

Do not use guessed repository URLs or placeholder vendor files. Confirm the upstream manifest and compatible device repositories before syncing. Dolby integration is tracked separately and must be validated on-device; source presence alone does not prove Dolby works.

## Build host

Use a Linux x86_64 build host with the packages and disk/RAM requirements documented by the verified ROM source. Keep build output outside this repository.

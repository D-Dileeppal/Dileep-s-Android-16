# Unofficial Lunaris AOSP — Motorola Moto G62 5G (rhodei)

**Maintainer:** Dileep Pal  
**ROM source:** Lunaris AOSP Android 16, branch `16.2`  
**Build variant:** Unofficial GMS userdebug  
**Device:** Motorola Moto G62 5G, codename `rhodei`, Qualcomm SM6375

## Build setup

Use the `lunaris-rhodei-gms` branch of this repository. Its local manifest selects the Rhodei device tree, common tree, kernel, vendor files, hardware dependencies, and Ghosuto Dolby source for Android 16 / Lineage 23.2.

The device product includes Google Mobile Services by default and enables the Ghosuto Dolby Atmos integration with software DAP. Software DAP is selected because the Dolby project documents it as the default; switch to hardware DAP only after checking the stock device audio effects configuration.

Run the build on a supported 64-bit Linux Android build host with enough RAM, disk, and the Android build dependencies:

```bash
./build-rom.sh
```

The script uses the checked-in `manifests/rhodei.xml`; it does not need a separate `rhodei-rom-manifests` repository.

For manual manifest download, use this existing file and URL:

```bash
mkdir -p manifests
curl -fsSL https://raw.githubusercontent.com/D-Dileeppal/Dileep-s-Android-16/lunaris-rhodei-gms/manifests/rhodei.xml -o manifests/rhodei.xml
```

To choose another source directory or sync parallelism:

```bash
ROOT_DIR=/path/to/lunaris-rhodei SYNC_JOBS=4 ./build-rom.sh
```

## Manual final build commands

From the Android source directory:

```bash
source build/envsetup.sh
lunch lineage_rhodei-bp4a-userdebug
m bacon
```

The last compilation command is `m bacon`.

## Build status

The branch has the device, GMS, and Dolby product configuration wired. A full Android build and on-device audio validation have not been run in this workspace. Rhodei vendor blobs from matching stock firmware are still required; follow the device tree's extraction instructions before building. Dolby audio should be tested on the phone after flashing.

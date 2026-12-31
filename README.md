# Unofficial Lunaris AOSP — Motorola Moto G62 5G (rhodei)

**Maintainer:** Dileep Pal  
**ROM source:** Lunaris AOSP Android 16, branch `16.2`  
**Build variant:** Unofficial GMS userdebug  
**Device:** Motorola Moto G62 5G, codename `rhodei`, Qualcomm SM6375

## Build setup

Use the `lunaris-rhodei-gms` branch of this repository. Its local manifest selects the Rhodei device tree, common tree, kernel, vendor files, hardware dependencies, and `D-Dileeppal/hardware_dolby` branch `16`.

The device product includes Google Mobile Services by default. Dolby uses the Dileep fork's `LunarisDolby` app and software DAP (`libswdap.so`). The fork now defaults to software DAP unless a device explicitly selects hardware DAP. Rhodei's audio effects configuration registers `libswdap.so` with the UUID used by the app.

Run the build on a supported 64-bit Linux Android build host with enough RAM, disk, and the Android build dependencies:

```bash
./build-rom.sh
```

The script uses the checked-in `manifests/rhodei.xml`; it does not need a separate `rhodei-rom-manifests` repository. It syncs the Linux Go prebuilt and checks the Rhodei Settings overlay and Dolby source before building.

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

The branch has the device, GMS, Dileep Dolby fork branch 16, and Rhodei Settings overlay configured. A full Android build and on-device Dolby validation have not been run in this workspace. Rhodei vendor blobs from matching stock firmware are still required; follow the device tree's extraction instructions before building.

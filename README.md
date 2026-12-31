# Unofficial Lunaris AOSP — Motorola Moto G62 5G (rhodei)

**Maintainer:** Dileep Pal  
**ROM source:** Lunaris AOSP Android 16, branch `16.2`  
**Build variant:** Unofficial GMS userdebug  
**Device:** Motorola Moto G62 5G, codename `rhodei`, Qualcomm SM6375

## Build setup

Use the `lunaris-rhodei-gms` branch of this repository. Its local manifest selects the Rhodei device tree, common tree, kernel, vendor files, and hardware dependencies from Android 16 / Lineage 23.2 branches. The Rhodei product exposes the Lunaris `bp4a` userdebug target and enables GMS.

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

The branch and product configuration are aligned for Lunaris Android 16. A complete ROM build has not been run in this workspace, so the first full compile is still needed to confirm source compatibility and produce a ZIP. Dolby is not enabled by this setup; see [docs/DOLBY.md](docs/DOLBY.md).

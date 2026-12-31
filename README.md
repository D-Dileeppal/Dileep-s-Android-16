# Lunaris AOSP — Motorola Moto G62 5G (rhodei)

**Maintainer:** Dileep Pal  
**ROM source:** Lunaris AOSP Android 16, branch `16.2`  
**Build variant:** GMS  
**Device:** Motorola Moto G62 5G, codename `rhodei`, Qualcomm SM6375

## Build setup

Use the `lunaris-rhodei-gms` branch of this repository. Its local manifest now selects the Rhodei device tree, common tree, kernel, vendor files, and hardware dependencies from Android 16 / Lineage 23.2 branches. The Rhodei product exposes the Lunaris `bp4a` user target and enables GMS.

Run the build on a supported 64-bit Linux Android build host with enough RAM, disk, and the Android build dependencies:

```bash
./build-rom.sh
```

To choose another source directory or sync parallelism:

```bash
ROOT_DIR=/path/to/lunaris-rhodei SYNC_JOBS=4 ./build-rom.sh
```

The script initializes Lunaris `16.2`, syncs the verified device dependencies, checks that the product and vendor files are present, then runs the build.

## Manual final build commands

From the Android source directory:

```bash
source build/envsetup.sh
lunch lineage_rhodei-bp4a-user
m bacon
```

The last compilation command is `m bacon`.

## Build status

The branch and product configuration are aligned for Lunaris Android 16. A complete ROM build has not been run in this workspace, so the first full compile is still needed to confirm source compatibility and produce a ZIP. Dolby is not enabled by this setup; see [docs/DOLBY.md](docs/DOLBY.md).

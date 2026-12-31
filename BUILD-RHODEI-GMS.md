# ServerHive build instructions — unofficial Lunaris AOSP / Moto G62 5G (rhodei)

**Target:** Lunaris AOSP Android 16, source branch `16.2`  
**Variant:** Unofficial GMS userdebug build  
**Device:** Motorola Moto G62 5G, codename `rhodei`

Run these commands in the ServerHive Linux build host terminal. The build needs substantial disk space, RAM, and the Android build dependencies.

## Automated setup and build

From a clean source directory, run:

```bash
./build-rom.sh
```

The script initializes Lunaris AOSP `16.2`, fetches this branch's Rhodei local manifest, syncs the matching Android 16 device/common/kernel/vendor dependencies, checks the product files, then compiles the unofficial GMS build.

To select the source directory and sync job count:

```bash
ROOT_DIR="$HOME/lunaris-rhodei-16.2" SYNC_JOBS=4 ./build-rom.sh
```

## Manual build commands

After source sync, from the Android source root:

```bash
source build/envsetup.sh
lunch lineage_rhodei-bp4a-userdebug
m bacon
```

The final compilation command is:

```bash
m bacon
```

## ROM output

After a successful build, the ZIP is under `out/target/product/rhodei/`:

```bash
find out/target/product/rhodei -type f -name '*.zip' -printf '%TY-%Tm-%Td %TH:%TM %p\n' | sort -r
```

The product target and source branches are aligned, but this workspace has not completed a full ROM build yet. Compilation is the remaining check. Dolby is not enabled in this build configuration; see [docs/DOLBY.md](docs/DOLBY.md).

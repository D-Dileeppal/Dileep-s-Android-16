# Unofficial build workflow

## Target

- Device: Motorola Moto G62 5G (`rhodei`)
- Platform: Qualcomm SM6375 / Snapdragon 695
- ROM: Lunaris AOSP Android 16, source branch `16.2`
- Product: `lineage_rhodei`
- Variant: unofficial GMS userdebug

## Setup

On a supported 64-bit Linux Android build host, install the required Android build dependencies, Git, curl, Python 3, and Google's `repo` launcher. Keep the Android source and output on a filesystem with ample free space.

Run:

```bash
./build-rom.sh
```

The script initializes Lunaris `16.2`, syncs the Rhodei device tree plus its common tree, hardware, kernel, and vendor dependencies, and checks that required product files are present before compiling.

Use `ROOT_DIR` to choose a clean Android source directory and `SYNC_JOBS` to adjust sync parallelism. If an old checkout contains a different manifest or device project, use a new directory rather than reusing it.

## Manual final build commands

From the Android source root:

```bash
source build/envsetup.sh
lunch lineage_rhodei-bp4a-userdebug
m bacon
```

The last compilation command is `m bacon`.

## Output

A successful build should place the ROM ZIP under `out/target/product/rhodei/`. This repository has not yet completed a full compile, so confirm that the ZIP exists before calling the build successful.

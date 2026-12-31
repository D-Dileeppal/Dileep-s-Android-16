# ServerHive build instructions — Lunaris AOSP / Moto G62 5G (rhodei)

**Target:** Android 16.2, GMS build  
**Build machine:** ServerHive (run these commands in its SSH terminal, not on your phone)

> Important: the current Rhodei device-tree reference in this repository is based on InfinityX. It has not yet been verified/ported for Lunaris. Do not start a long compilation until a valid Lunaris-compatible Rhodei lunch target and matching vendor files are present. A successful source sync does not mean the ROM is build-ready.

## 1. Prepare the ServerHive workspace

```bash
mkdir -p "$HOME/lunaris-rhodei"
cd "$HOME/lunaris-rhodei"
```

If this folder already contains an incomplete or different Android checkout, inspect it first instead of deleting it:

```bash
pwd
ls -la
```

## 2. Install/check the repo launcher

If `repo` is already installed, skip the download:

```bash
command -v repo || {
  mkdir -p "$HOME/bin"
  curl -fsSL https://storage.googleapis.com/git-repo-downloads/repo -o "$HOME/bin/repo"
  chmod a+x "$HOME/bin/repo"
  export PATH="$HOME/bin:$PATH"
}
repo --version
```

## 3. Initialize the correct Lunaris manifest and sync

Run from `$HOME/lunaris-rhodei`:

```bash
repo init -u https://github.com/Lunaris-AOSP/android.git -b 16.2 --git-lfs
repo sync -c --no-clone-bundle --no-tags -j4
```

If the server has limited RAM/network capacity, keep sync parallelism modest. If sync stops with HTTP 429, wait before retrying; do not repeatedly hammer the remote.

## 4. Check Rhodei device-tree readiness before building

```bash
test -f build/envsetup.sh || { echo "Android source checkout is incomplete"; exit 1; }
ls device/motorola/rhodei
grep -R -nE 'PRODUCT_MAKEFILES|COMMON_LUNCH_CHOICES' device/motorola/rhodei/AndroidProducts.mk
find vendor/motorola -maxdepth 2 -name '*vendor*.mk' -o -name 'Android.mk' 2>/dev/null | head -50
```

The product makefile must inherit Lunaris/Lineage-compatible configuration (not `vendor/infinity/config/common_full_phone.mk`) and the matching Rhodei vendor makefile must exist. If either is missing, stop and fix the device tree/vendor setup first.

## 5. Select the lunch target and compile

Only after the readiness checks above pass:

```bash
source build/envsetup.sh
lunch
```

Choose the exact Rhodei `userdebug` product shown by the lunch menu. Do **not** guess a target name such as `lineage_rhodei` unless it is actually listed.

Then build:

```bash
m bacon
```

## 6. Locate the ROM ZIP

```bash
find out/target/product -type f -name '*.zip' -printf '%TY-%Tm-%Td %TH:%TM %p\n' | sort -r | head -20
```

The ROM ZIP should be under `out/target/product/<actual-product-name>/`.

## Notes

- Keep at least 250–300 GB of free storage if possible; Android source plus output can require substantial space.
- Do not paste SSH passwords or private keys into chat.
- Dolby Atmos is a separate integration/validation step. This build guide does not claim that Dolby is already working.
- The first build should only be attempted after the Lunaris-compatible device tree, kernel, vendor blobs, and lunch target have been verified.

#!/usr/bin/env bash
# Build an unofficial Lunaris AOSP Android 16 GMS ROM for rhodei.

set -Eeuo pipefail
export GIT_TERMINAL_PROMPT=0

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
ROOT_DIR="${ROOT_DIR:-$HOME/lunaris-rhodei-16.2}"
MANIFEST_URL="https://github.com/Lunaris-AOSP/android"
MANIFEST_BRANCH="16.2"
PROJECT_MANIFEST="$SCRIPT_DIR/manifests/rhodei.xml"
SYNC_JOBS="${SYNC_JOBS:-4}"

log() { printf '\n[build-rom] %s\n' "$*"; }
die() { printf '\n[build-rom] ERROR: %s\n' "$*" >&2; exit 1; }

command -v repo >/dev/null 2>&1 || die "'repo' tool missing. Install Google's repo launcher first."
command -v git >/dev/null 2>&1 || die "git is required."
command -v python3 >/dev/null 2>&1 || die "python3 is required."
[[ "$SYNC_JOBS" =~ ^[1-9][0-9]*$ ]] || die "SYNC_JOBS must be a positive integer."
[[ -f "$PROJECT_MANIFEST" ]] || die "Checked-in Rhodei manifest is missing: $PROJECT_MANIFEST"

mkdir -p "$ROOT_DIR"
cd "$ROOT_DIR"

log "Initializing Lunaris AOSP branch $MANIFEST_BRANCH"
repo init -u "$MANIFEST_URL" -b "$MANIFEST_BRANCH" --git-lfs --no-clone-bundle

mkdir -p .repo/local_manifests
cp "$PROJECT_MANIFEST" .repo/local_manifests/rhodei.xml

log "Syncing the Android 16 source and Rhodei dependencies with $SYNC_JOBS jobs."
repo sync -c --no-clone-bundle --no-tags -j"$SYNC_JOBS"

log "Checking the Rhodei product, kernel, vendor, and GMS files."
required_paths=(
    build/envsetup.sh
    device/motorola/rhodei/AndroidProducts.mk
    device/motorola/rhodei/lineage_rhodei.mk
    device/motorola/rhodei/device.mk
    device/motorola/sm6375-common/BoardConfigCommon.mk
    kernel/motorola/sm6375/arch/arm64/configs/vendor/ext_config/moto-holi-rhodei.config
    hardware/motorola/sepolicy/qti/SEPolicy.mk
    hardware/samsung_slsi/nfc
    vendor/motorola/rhodei/rhodei-vendor.mk
    vendor/motorola/sm6375-common/sm6375-common-vendor.mk
    vendor/pixel/gms/products/gms.mk
)
for path in "${required_paths[@]}"; do
    [[ -e "$path" ]] || die "Required source file is missing: $ROOT_DIR/$path"
done

PRODUCTS_MK="device/motorola/rhodei/AndroidProducts.mk"
PRODUCT_MK="device/motorola/rhodei/lineage_rhodei.mk"
grep -Fq 'lineage_rhodei-bp4a-userdebug' "$PRODUCTS_MK" || die "Unofficial Lunaris Android 16 lunch target is missing from $PRODUCTS_MK."
grep -Fq 'WITH_GMS := true' "$PRODUCT_MK" || die "GMS is not enabled in $PRODUCT_MK."
if grep -Rqs 'vendor/infinity/config/common_full_phone.mk' device/motorola/rhodei; then
    die "An InfinityX-only product config remains in the Rhodei device tree."
fi

log "Starting the unofficial Lunaris Android 16 GMS userdebug build."
source build/envsetup.sh
lunch lineage_rhodei-bp4a-userdebug
m bacon

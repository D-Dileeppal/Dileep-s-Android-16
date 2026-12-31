#!/usr/bin/env bash
# Build an unofficial Lunaris AOSP Android 16 GMS + Dolby ROM for rhodei.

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
grep -Fq 'name="D-Dileeppal/hardware_dolby"' "$PROJECT_MANIFEST" || die "Dileep hardware_dolby is not selected in the local manifest."
grep -Fq 'revision="16"' "$PROJECT_MANIFEST" || die "Ghosuto hardware_dolby branch 16 is not selected in the local manifest."

mkdir -p "$ROOT_DIR"
cd "$ROOT_DIR"

log "Initializing Lunaris AOSP branch $MANIFEST_BRANCH"
repo init -u "$MANIFEST_URL" -b "$MANIFEST_BRANCH" --groups=default,linux --git-lfs --no-clone-bundle

mkdir -p .repo/local_manifests
cp "$PROJECT_MANIFEST" .repo/local_manifests/rhodei.xml

log "Syncing the Android 16 source, Rhodei dependencies, and Dolby with $SYNC_JOBS jobs."
repo sync -c --no-clone-bundle --no-tags -j"$SYNC_JOBS"

log "Checking the Rhodei product, Dolby, GMS, kernel, and vendor files."
required_paths=(
    build/envsetup.sh
    prebuilts/go/linux-x86/bin/go
    device/motorola/rhodei/AndroidProducts.mk
    device/motorola/rhodei/lineage_rhodei.mk
    device/motorola/rhodei/device.mk
    device/motorola/rhodei/product.prop
    device/motorola/rhodei/audio/audio_effects.xml
    device/motorola/rhodei/media/media_codecs_c2.xml
    device/motorola/rhodei/overlay/packages/apps/Settings/res/values/rhodei_lunaris_strings.xml
    device/motorola/rhodei/overlay/packages/apps/Settings/res/values/rhodei_maintainer_strings.xml
    device/motorola/sm6375-common/BoardConfigCommon.mk
    kernel/motorola/sm6375/arch/arm64/configs/vendor/ext_config/moto-holi-rhodei.config
    hardware/motorola/sepolicy/qti/SEPolicy.mk
    hardware/samsung_slsi/nfc
    hardware/dolby/dolby.mk
    hardware/dolby/proprietary/vendor/lib64/soundfx/libswdap.so
    vendor/motorola/rhodei/rhodei-vendor.mk
    vendor/motorola/sm6375-common/sm6375-common-vendor.mk
    vendor/pixel/gms/products/gms.mk
)
for path in "${required_paths[@]}"; do
    [[ -e "$path" ]] || die "Required source file is missing: $ROOT_DIR/$path"
done

PRODUCTS_MK="device/motorola/rhodei/AndroidProducts.mk"
PRODUCT_MK="device/motorola/rhodei/lineage_rhodei.mk"
AUDIO_EFFECTS="device/motorola/rhodei/audio/audio_effects.xml"
MEDIA_CODECS="device/motorola/rhodei/media/media_codecs_c2.xml"
DEVICE_MK="device/motorola/rhodei/device.mk"
DEVICE_INFO="device/motorola/rhodei/overlay/packages/apps/Settings/res/values/rhodei_lunaris_strings.xml"
MAINTAINER_INFO="device/motorola/rhodei/overlay/packages/apps/Settings/res/values/rhodei_maintainer_strings.xml"
PRODUCT_PROP="device/motorola/rhodei/product.prop"

grep -Fq 'lineage_rhodei-bp4a-userdebug' "$PRODUCTS_MK" || die "Unofficial Lunaris Android 16 lunch target is missing from $PRODUCTS_MK."
grep -Fq 'WITH_GMS := true' "$PRODUCT_MK" || die "GMS is not enabled in $PRODUCT_MK."
grep -Fq 'vendor/pixel/gms/products/gms.mk' "$PRODUCT_MK" || die "The GMS product makefile is not inherited by $PRODUCT_MK."
grep -Fq 'hardware/dolby/dolby.mk' "$PRODUCT_MK" || die "Dolby product integration is missing from $PRODUCT_MK."
grep -Fq 'USE_HWDAP := false' "$PRODUCT_MK" || die "Software DAP must be selected until the stock audio config confirms hardware DAP."
grep -Fq 'LunarisDolby' hardware/dolby/dolby.mk || die "The LunarisDolby app is missing from the Dolby product config."
grep -Fq 'libswdap' hardware/dolby/dolby.mk || die "Software DAP is missing from the Dolby product config."
grep -Fq 'DEVICE_PACKAGE_OVERLAYS += $(DEVICE_PATH)/overlay' "$DEVICE_MK" || die "The Rhodei Settings overlay is not enabled in $DEVICE_MK."
grep -Fq 'Motorola Moto G62 5G (rhodei)' "$DEVICE_INFO" || die "The Rhodei Settings device name is missing."
grep -Fq 'Qualcomm Snapdragon 695 5G' "$DEVICE_INFO" || die "The Rhodei processor information is missing."
grep -Fq '5000 mAh' "$DEVICE_INFO" || die "The Rhodei battery information is missing."
grep -Fq '6.5-inch FHD+ IPS LCD, 120 Hz' "$DEVICE_INFO" || die "The Rhodei display information is missing."
grep -Fq 'Maintainer' "$MAINTAINER_INFO" || die "The Rhodei Settings maintainer label is missing."
grep -Fq 'ro.lunaris.maintainer=Dileep Pal' "$PRODUCT_PROP" || die "The Lunaris maintainer property is missing from $PRODUCT_PROP."
grep -Fq '9d4921da-8225-4f29-aefa-39537a04bcaa' "$AUDIO_EFFECTS" || die "The Dolby DAP effect is not registered in $AUDIO_EFFECTS."
grep -Fq 'media_codecs_dolby_audio.xml' "$MEDIA_CODECS" || die "The Dolby Codec2 include is missing from $MEDIA_CODECS."
if grep -Rqs 'vendor/infinity/config/common_full_phone.mk' device/motorola/rhodei; then
    die "An InfinityX-only product config remains in the Rhodei device tree."
fi

log "Starting the unofficial Lunaris Android 16 GMS + Dolby userdebug build."
source build/envsetup.sh
lunch lineage_rhodei-bp4a-userdebug
m bacon

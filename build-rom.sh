#!/usr/bin/env bash
# Lunaris AOSP 16.2 / Moto G62 5G (rhodei)
# Safe setup script: syncs verified sources, then checks product compatibility.
# It deliberately refuses to compile while the imported device tree is InfinityX-only.

set -Eeuo pipefail

ROOT_DIR="${ROOT_DIR:-$HOME/lunaris-rhodei}"
MANIFEST_URL="https://github.com/Lunaris-AOSP/android"
MANIFEST_BRANCH="16.2"
PROJECT_REPO="https://github.com/D-Dileeppal/Dileep-s-Android-16.git"
PROJECT_BRANCH="lunaris-rhodei-gms"

log() { printf '\n[build-rom] %s\n' "$*"; }
die() { printf '\n[build-rom] ERROR: %s\n' "$*" >&2; exit 1; }

command -v repo >/dev/null 2>&1 || die "'repo' tool missing. Install Google's repo launcher first."
command -v git >/dev/null 2>&1 || die "git is required."
command -v python3 >/dev/null 2>&1 || die "python3 is required."

mkdir -p "$ROOT_DIR"
cd "$ROOT_DIR"

if [[ ! -d .repo ]]; then
    log "Initializing Lunaris AOSP branch $MANIFEST_BRANCH"
    repo init -u "$MANIFEST_URL" -b "$MANIFEST_BRANCH" --git-lfs --no-clone-bundle
else
    log "Existing repo checkout detected; keeping its current manifest configuration."
fi

mkdir -p .repo/local_manifests
curl -fL --retry 3 \
  "https://raw.githubusercontent.com/$(
    printf '%s' 'D-Dileeppal/Dileep-s-Android-16'
  )/$PROJECT_BRANCH/manifests/rhodei.xml" \
  -o .repo/local_manifests/rhodei.xml

log "Syncing source (this can take a long time and substantial disk space)."
repo sync -c --force-sync --no-clone-bundle --no-tags -j"$(nproc --all)"

log "Checking required Rhodei product files."
[[ -f device/motorola/rhodei/AndroidProducts.mk ]] || die "Rhodei AndroidProducts.mk is missing after sync."
[[ -f device/motorola/rhodei/device.mk ]] || die "Rhodei device.mk is missing after sync."
[[ -f vendor/motorola/rhodei/rhodei-vendor.mk ]] || die "Rhodei proprietary vendor makefile is missing."

if grep -Rqs 'vendor/infinity/config/common_full_phone.mk' device/motorola/rhodei; then
    cat >&2 <<'NOTICE'

The synced rhodei device tree currently inherits InfinityX's
vendor/infinity/config/common_full_phone.mk and exposes infinity_rhodei
as its product. Lunaris AOSP does not automatically provide that InfinityX
product configuration. A Lunaris-compatible product makefile and device-tree
adaptation are required before a safe build can start.

No lunch/build command has been run. See docs/STATUS.md.
NOTICE
    exit 2
fi

if [[ ! -f vendor/lineage/config/common_full_phone.mk ]]; then
    die "No recognized common product config found. Review the device tree before building."
fi

log "Source sync and basic checks completed."
log "Do not assume Dolby works merely because hardware/dolby synced."
log "Once a Lunaris-compatible product target is added, run:"
printf '  source build/envsetup.sh\n  lunch lineage_rhodei-bp4a-userdebug\n  m bacon\n'

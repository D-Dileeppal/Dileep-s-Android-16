# Integration status — rhodei / Lunaris AOSP

Last source check: 2026-12-31.

## Verified source repositories and branches

| Component | Repository | Branch |
|---|---|---|
| Lunaris manifest | https://github.com/Lunaris-AOSP/android | `16.2` |
| Rhodei device tree | https://github.com/shipukacapri/android_device_motorola_rhodei | `infinity-dileep` |
| SM6375 common device tree | https://github.com/shipukacapri/android_device_motorola_sm6375-common | `dolby` |
| SM6375 kernel | https://github.com/shipukacapri/android_kernel_motorola_sm6375 | `rhodei` |
| Rhodei vendor blobs | https://github.com/shipukacapri/proprietary_vendor_motorola_rhodei | `lineage-23.2` |
| SM6375 common vendor blobs | https://github.com/TheMuppets/proprietary_vendor_motorola_sm6375-common | `lineage-24.0` |
| Dolby HAL/source | https://github.com/shipukacapri/hardware_dolby | `bka` |

All listed repository branches were confirmed to exist on GitHub at the time of checking. Branch existence does not establish cross-project build compatibility.

## Blocking compatibility issue

The selected Rhodei device tree's `AndroidProducts.mk` currently exposes:
- `infinity_rhodei-user`
- `infinity_rhodei-userdebug`
- `infinity_rhodei-eng`

Its `infinity_rhodei.mk` inherits `vendor/infinity/config/common_full_phone.mk` and uses InfinityX-specific product configuration. Lunaris AOSP is a separate source tree. Therefore this device tree is **not yet verified as a Lunaris-ready product**.

The earlier guessed Lunaris URL `Lunaris-AOSP/android_manifest` was incorrect (404). The verified source manifest is `https://github.com/Lunaris-AOSP/android`, branch `16.2`.

## Next engineering work required

1. Port/adapt the Rhodei product makefile for Lunaris AOSP 16.2.
2. Resolve InfinityX-only packages/overlays in the device tree.
3. Check common device and vendor branch compatibility against the chosen Lunaris base.
4. Confirm the correct lunch target from the final product files.
5. Build and inspect the generated ZIP.
6. Test audio routing and Dolby service/effect loading on the Moto G62 5G.

Until these are completed, do not describe the ROM as buildable or Dolby as working.

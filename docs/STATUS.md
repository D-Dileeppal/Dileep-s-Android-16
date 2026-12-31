# Integration status — rhodei / Lunaris AOSP

Last source check: 2026-12-31.

## Android 16 source set

| Component | Repository | Branch |
|---|---|---|
| Lunaris manifest | https://github.com/Lunaris-AOSP/android | `16.2` |
| Rhodei device tree | https://github.com/D-Dileeppal/Rhodei_Tree | `lineage-23.2` |
| SM6375 common device tree | https://github.com/LineageOS/android_device_motorola_sm6375-common | `lineage-23.2` |
| SM6375 kernel | https://github.com/D-Dileeppal/Common_kernel_sm6375 | `lineage-23.2` |
| Rhodei vendor files | https://github.com/shipukacapri/proprietary_vendor_motorola_rhodei | `lineage-23.2` |
| SM6375 common vendor files | https://github.com/TheMuppets/proprietary_vendor_motorola_sm6375-common | `lineage-23.2` |
| Motorola hardware support | https://github.com/LineageOS/android_hardware_motorola | `lineage-23.2` |
| Samsung SLSI NFC | https://github.com/LineageOS/android_hardware_samsung_slsi_nfc | `lineage-23.2` |

The Rhodei product tree exposes `lineage_rhodei-bp4a-userdebug` and sets `WITH_GMS := true`. The kernel config referenced by the device tree is present in the selected kernel branch.

## Build status

The previous manifest selected an InfinityX-only product tree and mixed Android 16 device sources with a common vendor branch from a different release. The local manifest now uses the user's Rhodei tree and aligns the device, common, kernel, and vendor branches to `lineage-23.2`.

A full `m bacon` compile has not yet been run. Source branch alignment and file presence do not guarantee that every Android 16 compile issue is resolved. Verify the resulting ZIP on the build host before calling the ROM build complete.

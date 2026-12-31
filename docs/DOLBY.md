# Dolby Atmos integration

The local manifest syncs `D-Dileeppal/hardware_dolby` branch `16` to `hardware/dolby`. The Rhodei product inherits `hardware/dolby/dolby.mk`, which adds the `LunarisDolby` app, Dolby DMS and Codec2 services, vendor libraries, VINTF entries, and SELinux policy.

## Audio effect path

The fork defaults to software DAP through `USE_HWDAP := false` and packages `libswdap.so`. Rhodei's `audio/audio_effects.xml` registers this library with DAP UUID `9d4921da-8225-4f29-aefa-39537a04bcaa`, matching the LunarisDolby app. The device-local `media/media_codecs_c2.xml` includes `media_codecs_dolby_audio.xml` for Dolby Codec2 decoders.

The device BoardConfig appends the framework compatibility matrix, and the Dolby makefile appends its VINTF declarations without replacing the device manifest or matrix.

## Device details

The Settings overlay is included from Rhodei's `device.mk`. It supplies the Moto G62 5G device name, Snapdragon 695 5G processor, 5000 mAh battery, and 6.5-inch FHD+ 120 Hz display details.

## Build

From the Android source directory:

```bash
source build/envsetup.sh
lunch lineage_rhodei-bp4a-userdebug
m bacon
```

The repository's `build-rom.sh` syncs the source selected by `manifests/rhodei.xml` and checks the product, Dolby, device overlay, and Linux Go prebuilt before building.

Compilation confirms the integration builds, but does not confirm effect loading or audio routing on hardware. After flashing, test the Dolby app and audio output on the Moto G62.

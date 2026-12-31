# Dolby Atmos integration

The local manifest syncs `Ghosuto/hardware_dolby` branch `16` to `hardware/dolby`. The Rhodei product inherits `hardware/dolby/dolby.mk`, which adds the `LunarisDolby` app, Dolby DMS and Codec2 services, vendor libraries, VINTF entries, and SELinux policy.

## Audio effect path

Rhodei uses software DAP with `USE_HWDAP := false`. The Ghosuto makefile then includes `libswdap.so`. Rhodei's `audio/audio_effects.xml` registers this library with DAP UUID `9d4921da-8225-4f29-aefa-39537a04bcaa`, matching the LunarisDolby app. The device-local `media/media_codecs_c2.xml` includes `media_codecs_dolby_audio.xml` for Dolby Codec2 decoders.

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

The repository's `build-rom.sh` syncs the source selected by `manifests/rhodei.xml` and checks the product, Dolby, and device overlay configuration before building.

A successful compile does not confirm audio routing or effect loading on hardware. After flashing, test Dolby profile switching and audio output on the Moto G62. If the effect still does not activate, collect device logcat and AudioFlinger state for diagnosis.

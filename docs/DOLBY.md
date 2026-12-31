# Dolby Atmos integration

The local manifest syncs `shipukacapri/hardware_dolby` branch `bka` to `hardware/dolby`. The Rhodei product inherits `hardware/dolby/dolby.mk`, which includes the DolbyManager app, Dolby DMS and Codec2 services, vendor libraries, VINTF entries, and SELinux policy.

## Audio effect path

The selected integration uses software DAP from the `bka` branch. Rhodei's `audio/audio_effects.xml` loads `libswdap.so` and registers DAP UUID `9d4921da-8225-4f29-aefa-39537a04bcaa`, matching the DolbyManager app. The device-local `media/media_codecs_c2.xml` includes `media_codecs_dolby_audio.xml` for Dolby Codec2 decoders.

The Dolby project README also requires the device audio effects configuration to register the DAP implementation. That wiring is present in the Rhodei device tree. The device BoardConfig appends the framework compatibility matrix, while the Dolby makefile appends its VINTF declarations.

## Build

From the Android source directory:

```bash
source build/envsetup.sh
lunch lineage_rhodei-bp4a-userdebug
m bacon
```

The repository's `build-rom.sh` syncs the source selected by `manifests/rhodei.xml`, checks the product configuration and audio effect registration, then builds the Rhodei userdebug target.

A successful compile does not confirm audio routing or effect loading on hardware. After flashing, test speaker, wired headset, Bluetooth, and profile switching on the Moto G62. Matching Rhodei vendor blobs from stock firmware are required for the full ROM build.

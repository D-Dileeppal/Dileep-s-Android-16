# Dolby Atmos integration

The Rhodei product inherits `hardware/dolby/dolby.mk` from the Ghosuto `hardware_dolby` branch `16`. This adds the Dolby DMS service, the `LunarisDolby` app, Dolby media codec declarations, the Dolby product properties, and required vendor SELinux/VINTF entries.

## DAP mode

The product selects software DAP with `USE_HWDAP := false`. The Ghosuto project documents software DAP as its default. Hardware DAP stays disabled until the exact Moto G62 stock `audio_effects.xml` confirms that the device provides the matching hardware DAP implementation.

Rhodei's device-local `audio/audio_effects.xml` registers `libswdap.so` using the DAP type UUID expected by the Ghosuto `LunarisDolby` app. The device-local `media/media_codecs_c2.xml` includes `media_codecs_dolby_audio.xml` so the Dolby Codec2 decoders are visible.

The common device tree's audio effect and Codec2 configs are replaced only at their existing vendor destinations. Its other audio policy and mixer files remain in place. The Rhodei BoardConfig appends the device framework compatibility matrix, and Dolby appends its VINTF declarations without replacing the existing device manifest or matrix.

## Build

Run:

```bash
./build-rom.sh
```

The script syncs the Dolby source, checks the product configuration and Dolby audio registrations, then builds `lineage_rhodei-bp4a-userdebug`.

A successful source build does not prove audio routing or effect loading on hardware. Test speaker, wired headset, Bluetooth, and Dolby profile switching on the Moto G62 after flashing. Matching Rhodei vendor blobs from stock firmware are required for the full ROM build.

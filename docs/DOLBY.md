# Dolby status

Dolby is not included in the Lunaris Android 16 build manifest or enabled by the current product configuration. The selected SM6375 common device configuration sets `AUDIO_FEATURE_ENABLED_DS2_DOLBY_DAP := false`, and the Rhodei product does not inherit a Dolby product makefile.

This keeps the current GMS build independent of an unintegrated Dolby source checkout. Do not describe Dolby as included or working in this build.

A separate Dolby port requires a compatible Android 16 source, device product/package integration, matching audio libraries and service dependencies, and device testing of effect loading and audio routes. Only add that port after those pieces are verified.

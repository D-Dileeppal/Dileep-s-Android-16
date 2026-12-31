# Dolby integration notes

Preferred source selected from the user's Rhodei Dolby reference:

- Repository: https://github.com/shipukacapri/hardware_dolby
- Branch: `bka`
- Synced path: `hardware/dolby`

The Rhodei local manifest branch `infinity-dileep` references the same Dolby repository and branch. The common device tree uses the `dolby` branch.

## Important validation

A successful repo sync only proves that source files were downloaded. It does not prove that Dolby is functional on this ROM/device.

Before calling the integration complete, verify:
- the device product includes the required Dolby packages and permissions;
- required vendor audio libraries and service dependencies are present and compatible;
- audio effects configuration loads without conflicts;
- the Dolby service starts correctly;
- speaker and headphone routes behave correctly;
- no bootloop, audio crash, or SELinux denial occurs.

Do not copy proprietary blobs from unrelated devices or claim functionality based only on a successful compile.

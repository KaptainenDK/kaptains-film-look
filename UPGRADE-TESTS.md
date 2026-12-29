# Upgrade verification · macOS arm64

Tested on an M1 Max with Premiere Pro 2027 and After Effects 27.0.1. The public 0.1.0 build 18 binary matched the original release copy. Its SHA-256 was `19fbf9d9d7b61315f8bddf113d687452e047ebb7dcc9736c7a832eae9ab96d3e`.

The original upgrade test paired 0.4 renderer build 26 with compatibility build 28. The old bundle is replaced under its original Adobe match name. The compatibility entry has a separate name and category to preserve GPU rendering.

| Check | Result |
| --- | --- |
| System upgrade | Restored a copy of build 18, ran the shipped Install command and checked both installed binaries and both PiPL resources against the package. |
| Empty destination | Ran the preinstall check in an isolated empty directory, copied the extracted payload and verified signatures and checksums. Direct replacement without the backup step was rejected. This was a staged test, not a second clean Mac. |
| Premiere Pro | Reopened a six-second 3840 × 2160 25 fps build 18 project with Mix 0.83 and lens amount 0.13. Metal was active. All 150 decoded ProRes 422 frames matched by SHA-256 in 10-bit YUV. The encoded streams differ. |
| After Effects | Reopened a 32-bpc build 18 composition. Mix keyframes 0.35 and 0.90 and lens amount 0.13 were retained. All RGBA samples matched in 16-bit PNGs taken at 0, 2 and 4 seconds. |
| Project integrity | The two reference project files retained their original hashes. |
| Current renderer | Reopened copies with ten 0.4 instances per app. A short Premiere export and an After Effects still rendered successfully. |

These checks cover purpose-built reference projects saved with the public plug-in. They do not cover every setting, earlier prerelease identifiers, other Macs, Gatekeeper after a browser download or iPad playback.

## Grain update • build 29

The earlier build 29 package contained renderer 29 and the same compatibility module 28. Both installed binaries and both resources matched the packaged checksums. The renderer passed 143 mock-host checks, 42 kernel checks and CPU/Metal binary comparisons. The Premiere preset helper was checked independently for all ten strength and width pairs.

The four updated portrait renders matched the approved samples exactly. The other six presets produced byte-identical PNGs across all four subjects. Both video files decoded to 2,250 frames at 25 fps. The Adobe project reopening tests above were performed with the earlier package.

## 0.4.0 build 33

The package contains renderer 33 and compatibility renderer 28. Both binaries and both PiPL resources matched the tested installation. The two compatibility files also matched the build 29 package. The project reopening checks above are historical. The build 33 checks are documented in [TESTS-build33.md](TESTS-build33.md).

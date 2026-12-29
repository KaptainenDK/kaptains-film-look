# Build 26 · Apple silicon performance

## Renderer

The native Metal paths in After Effects and Premiere now commit on the host's queue. Private scratch buffers are reused after submission only in queue order. The CPU bridge and standalone benchmark still wait for completion. At UHD the soft lens and glow passes sample reduced-resolution intermediate buffers directly during the blend. The new path skips redundant sRGB conversions at full strength and avoids border handling for interior bicubic taps. No proxy, lower output resolution or disabled effect was used.

Apple M1 Max, 3840 × 2160. Ten looks, eight measured frames each after two warmup frames per look. Timings cover submission through completion, excluding host and codec time.

| Test | 16f mean | 32f mean |
| --- | ---: | ---: |
| Build 25, neutral stock | 21.44 ms | 20.45 ms |
| Build 26, neutral stock | 14.04 ms | 13.66 ms |
| Build 25, Warm Print, 150 frames per look | 21.80 ms | 20.91 ms |
| Build 26, Warm Print, 150 frames per look | 15.15 ms | 14.10 ms |

All 3,000 Warm Print measurements were within 40 ms. The longest took 38.99 ms at 16f and 21.92 ms at 32f. This leaves little margin on the slowest frame. Only a host playback measurement can establish dropped frames.

## Validation

- 133 mock-host checks and 42 kernel checks passed. CPU and Metal passed the compiled binary tests including the extra profiles.
- Three queued output buffers per look and precision matched the synchronous result byte-for-byte. The padded in-place test also passed for every preset.
- On a UHD test frame across ten presets, maximum absolute 32-bit channel deviation from build 25 was below 0.0000006.
- Local installation package expanded and matched the ad hoc signed build. No Apple notarization or public distribution.

## Premiere Pro 2027 · installed build 26

The installed binary matched the verified package. The clean UHD sequence in a copy of the test project received the ten effects using the same preset order and grain values as build 25. The sequence name "UHD baseline" is inherited from the original clean sequence. The script verified the effect on each clip before export. The Program Monitor playback resolution was confirmed as Full. Source media was the UHD ProRes test clip, repeated ten times, 6 seconds per look. No proxy or timeline preview rendering was used. The direct export was performed first.

| Playback run | Measured fps | Dropped / player count |
| --- | ---: | ---: |
| 1 | 24.9996 | 0 / 1501 |
| 2 | 24.9950 | 0 / 1501 |

The target was 25 fps. Premiere's player includes a boundary sample in the count. The exported 3840 × 2160 ProRes 422 file contains exactly 1,500 frames. Export took 22.488 seconds, 35.2% less time than build 25. The two runs are consecutive, not independent cold starts. These figures apply to this Mac, project and preset mix.

## After Effects 27.0.1 · installed build 26

The same 60-second test, 32 bpc project with Metal enabled and High Quality ProRes output at 3840 × 2160 and 25 fps, took 170.209 s versus 203.592 s in build 25. This is a 16.4% reduction in elapsed time (33.383 s saved), or 8.81 rendered frames per second. One export per version. Premiere and After Effects were measured sequentially. This does not measure interactive After Effects playback.

## Output verification

Both exports passed a decoder scan of all 1,500 frames. In each application, decoded 8-bit RGB output was compared with build 25 at offsets 0, 76 and 149 of every 150-frame segment. Across those 30 samples per host, Premiere's mean absolute channel difference was 0.000296 levels out of 255 (maximum 5). After Effects averaged 0.000360 levels (maximum 9, one channel value above 8). The exported files are not byte-identical.

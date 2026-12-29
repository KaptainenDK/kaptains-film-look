# Build 33 verification

Tested on an Apple M1 Max with Premiere Pro 27.0.1 and After Effects 27.0.1. The source was a two-second ProRes 422 pan across a generated still, scaled to 3840 × 2160 at 25 fps. Each clip used Lens Blur alone at 2.2%, with Start 22%, Full 58% and a fixed centre at 1920 × 778. These results describe this test sequence.

## Premiere Pro

| Lens Blur type | Eight-second playback | Dropped frames | Metal processing, 32-bit float |
| --- | ---: | ---: | ---: |
| Round Bokeh | 24.94 fps | 0 | 10.79 ms |
| Swirl Bokeh | 24.95 fps | 0 | 10.55 ms |
| Portrait Swirl | 24.97 fps | 0 | 10.98 ms |

The 60-second timeline repeated the source 30 times and changed the blur type at every cut. Premiere reported 25.00 and 24.98 fps, with zero and one dropped frame respectively. A separate 30-second sequence varied between 0 and 61 dropped frames across three runs. With Lens Blur disabled, one control run dropped two frames. No preview files were rendered. The timeline was UHD. Monitor playback resolution was not independently verified.

Metal figures are isolated measurements averaged over 12 frames after warm-up. To repeat them, compile the benchmark in Plugin/AE/tests as shown in verify_local.sh and run it with KFL_BOKEH=1. The earlier build 32 took 32.50–33.75 ms in the same 32-bit benchmark. Both 16-bit and 32-bit float paths passed checks for GPU queue ordering and padded rows.

## After Effects

The 32-bpc Metal project exported all 200 frames of an eight-second composition in 39.34 seconds using High Quality. Separate two-second exports ranged from 5.76 to 11.77 seconds with blur. The control export without blur took 10.53 seconds. These timings include setup and encoding. Real-time preview performance was not measured.

## Image checks

Both 200-frame exports decoded completely. In the sampled frame from each of the three treatments in each application, the eye crop matched build 32 exactly. The full-frame mean absolute change was below 0.26 per channel on an 8-bit scale. The effect uses full resolution near focus and gradually switches to a coarser grid for heavily blurred areas.

The local suite passed 157 host checks and 57 CPU and GPU checks. See [upgrade verification](UPGRADE-TESTS.md) for the separate compatibility renderer.

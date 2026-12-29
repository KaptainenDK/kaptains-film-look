# Changes in 0.4.0

For editors upgrading from 0.1.0, including build 18.

## Start with a look

Choose Signature, Soft Portrait, Neon Nights, 16mm Diary, Diffusion, Fine Grain, Classic 18, Clean Cinema, Vintage Glass or Super 8. Use Strength to mix the result with your source. The Original switch bypasses the effect during export too.

## Shape the image

- **Round Bokeh**, **Swirl Bokeh** and **Portrait Swirl** join the original four Lens Blur types. Place or keyframe the focus zone manually. The original Swirl remains available.

- **Film Response** adjusts highlight roll-off, shadow toe, contrast, saturation, colour density, midtone temperature and faded blacks before grain. Start with Neutral, Daylight 50, Tungsten 500, Warm Print or Silver B&W.
- **Lens Profile** combines distortion, colour fringing, corner softness and light falloff. Anamorphic settings change the distortion and glow without changing the frame dimensions.
- **Grain** adds format choices and separate amounts for shadows, midtones and highlights. Size is expressed in HD pixels.
- **Halation** gains controls for edge isolation and red spread.
- **Simple and Advanced** panels let you keep detailed settings while moving between a short set of controls and individual adjustments. Short English hints explain controls and units.

## Grain defaults

8 mm and Super 8 start with the same monochrome texture. Adjust Size and Colour independently to bring back larger, coloured grains. The 8 mm (coarse) format retains the earlier size multiplier. The revised grain model softens isolated bright specks, especially on 8 mm and 16 mm.

These presets start with finer grain. To use the updated settings on a clip from a preview build, reselect the preset on a copy. Selecting a preset also resets other look controls.

| Film Look | Grain strength | Size in HD pixels |
| --- | ---: | ---: |
| Signature | 22 | 1.05 |
| Neon Nights | 24 | 1.12 |
| Vintage Glass | 20 | 1.10 |
| Classic 18 | 34 | 1.20 |
| Super 8 | 77 | 1.65 |

## Rendering and upgrades

Metal processing reuses temporary buffers and reduces full-frame processing for glow and lens blur. Build 33 preserves full resolution around the focus point and uses a coarser grid for heavily blurred areas. See [measurements](TESTS-build33.md) for hardware and test conditions.

The installer backs up the old plug-in and installs a compatibility renderer under its original Adobe ID. Existing clips keep their previous settings. Apply 0.4 separately to use the new controls. No project conversion is required.

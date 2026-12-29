# Kaptains Film Look 0.4

A free, open-source plug-in for **Premiere Pro and After Effects on Apple silicon**. Keep a face sharp while the lights around it swirl. Start with one of ten editable looks, move the focus point and fine-tune colour and grain.

![Portrait Swirl on a market portrait, original on the left and the rendered result on the right](media/Portrait.png)

[Download for Mac](https://github.com/KaptainenDK/kaptains-film-look/releases/download/v0.4.0/KaptainsFilmLook-0.4.0-mac-arm64.zip) · [Download the film (1:39, 261 MB)](https://github.com/KaptainenDK/kaptains-film-look/releases/download/v0.4.0/KFL-04.mp4) · [Download the interactive gallery](https://github.com/KaptainenDK/kaptains-film-look/releases/download/v0.4.0/KFL-04-PNG.zip) · [Changes since 0.1](CHANGELOG.md)

The [product film](VIDEO.md) opens with three ways to shape the lights around a face. See all ten looks at **00:18**, compare five Film Response profiles at **00:48** or jump to **01:16.8** for film grain.

## Shape the light around your subject

Look at the string lights beside the face. **Round Bokeh** turns them into soft discs. **Swirl Bokeh** stretches the outer highlights into ovals that curve around the focus point. **Portrait Swirl** keeps a taller area sharp through the face and collar.

![Original and the three Lens Blur modes on the same portrait](media/Optics.png)

In Advanced, choose a Lens Blur type and place Zone Centre over the eyes. Try Blur 2.2%, Start 22%, Full 58% and Roundness 100%. The effect simulates depth of field using a zone you position manually. Animate the centre for a moving subject.

## Choose the texture

**8 mm and Super 8** start with monochrome grain at 1.65 HD pixels, 77% grain strength and 62% roughness. For larger coloured grain, set Size to 2.89 HD pixels and Colour to 21%. The underlying film image stays in colour at both settings.

![The 8 mm default, larger monochrome grain and larger coloured grain at native resolution](media/Grain.png)

### Compare grain on five subjects

[Open all 35 crops at full size](media/Film-Grain.png). Each row shows the same detail across seven treatments. **Super 8** applies the full look, including lens and colour changes. The other six examples isolate grain.

![35 mm, 16 mm, 8 mm, Large, Colour, Super 8 and Coarse on five subjects](media/Film-Grain.png)

## Explore the gallery

[Ten looks on one portrait](media/Looks.png) · [Neon street](media/Neon.png) · [Summer daylight](media/Daylight.png) · [Stage lights](media/Stage.png) · [Original harbour portrait](media/before.png)

Extract **KFL-04-PNG.zip** and open **index.html**. Each subject has 48 choices across eight groups. Pick the original or another treatment in the same group as your reference, then drag the divider. Use the 100% view to judge grain.

Explore ten Film Looks, seven Lens Blur modes, seven Film Grain examples, eight Individual Effects, four Lens Profiles, three Anamorphic settings, five Film Response options and four Grain Controls examples. The [gallery data](media/gallery.json) lists the settings and filenames for all 245 PNGs.

Five AI-generated stills provide the source images. The plug-in rendered the looks, lens effects and animated grain. [See the film chapters](VIDEO.md).

## Install or upgrade from 0.1

1. Save your work and quit After Effects, Premiere Pro and Media Encoder.
2. Download **KaptainsFilmLook-0.4.0-mac-arm64.zip** from [Releases](https://github.com/KaptainenDK/kaptains-film-look/releases). Extract the entire folder.
3. Double-click **Install Kaptains Film Look.command**. Keep the Support folder beside it. Enter your Mac administrator password in Terminal when prompted. The password stays invisible.
4. Restart Adobe and choose **Kaptain → Kaptains Film Look 0.4** for new clips.

The installer updates the shared MediaCore folder for all users. It moves the previous installation to a unique folder under `~/Documents/_to_delete/YYYY-MM-DD/` and prints its location. Keep this backup until you have checked your projects. The plug-in uses an ad hoc signature and the installer is not Apple-notarized. macOS may block it. Verify the download before opening it.

Clips saved with 0.1 reopen through **Kaptain Legacy → Film Look 0.1 (Legacy)**. They retain the original renderer and controls. To explore 0.4 on an old shot, duplicate the clip, disable the legacy instance on the copy, then add 0.4. Stacking the two effects applies both treatments.

To uninstall, quit Adobe and run the supplied Uninstall command. It archives both components. To return to 0.1, reinstall your previous release after uninstalling 0.4. Clips created with 0.4 require 0.4.

## Start here

1. Choose a **Film Look** and set **Input Colour** to match the incoming pixels. Strength blends the finished result with the original.
2. Choose **Film Stock** for tone and colour. Neutral adds no curve. Daylight 50 gives a gentle shoulder and a small boost in colour. Tungsten 500 cools midtones and compresses highlights. Warm Print increases contrast and warmth. Silver B&W removes colour. These are creative profiles, not measurements of commercial stocks.
3. **Lens Profile** adds distortion, fringing, edge softness and falloff to the look. Select Off to remove the profile contribution. Turning off a module removes its manual contribution only. Modern Prime is subtle, Vintage Prime adds fringing, Wide Retro adds stronger curvature and Soft Portrait softens edges.
4. **Anamorphic** models asymmetric distortion and a stretched glow. 1.33x to 2x sets the character. It does not change clip dimensions or desqueeze footage. Bloom direction sets the streak direction.
5. **Grain Format** changes grain size and strength. Preset size uses the look as supplied. 35 mm is finer and 16 mm is coarser. **8 mm** and **Super 8** start at 1.65 HD pixels, 77% grain strength, 62% roughness and 0% colour. Increase Size and Colour for larger coloured grains. **8 mm (coarse)** keeps the earlier 2.1× size scale. Classic 0.3 selects the earlier grain algorithm. The three tonal grain controls are available with the new engine.
6. **Panel** switches between Simple and Advanced. Premiere can hide the detailed controls. After Effects keeps groups accessible with detailed controls disabled in Simple. Switching modes retains adjustments. **Original** also bypasses the effect on export.

## Advanced

**Start** and **Full effect** define a gradual transition from the centre out. Set both to zero to cover the frame. **Roundness** moves between an oval and a circle. Only After Effects offers the zone overlay.

**Texture** adjusts grain through shadows, midtones and highlights with overlapping weights. Edge reduces halation on uniform bright surfaces. Red spread narrows the green and blue components relative to red. Both at zero restore the shared bloom-style extraction.

**Film Response** runs after light effects and before grain. Its switch includes the stock profile. Roll-off compresses highlights, Toe deepens shadows, Contrast pivots around middle grey, Saturation scales colour, Density restrains strong colours, Midtones moves from cool to warm and Fade lifts blacks. Values trim the selected stock. Reset to Neutral and zero all trims for a neutral response.

## Performance and compatibility

On an M1 Max, two 60-second Premiere Pro 2027 runs switching between the three new lens blur modes on a 3840 × 2160 ProRes timeline at 25 fps dropped zero and one frame. Shorter runs varied. Performance depends on your footage, hardware, preview settings and other effects. [Build 33 test results](TESTS-build33.md) · [Upgrade checks](UPGRADE-TESTS.md)

## Build from source

Use macOS on Apple silicon with Clang, Rez, the After Effects SDK and Premiere Pro 27.0 C++ SDK. Set `KF_SDK_ROOT` to the directory containing `unpacked/AfterEffectsSDK/Examples` and `unpacked/Premiere Pro 27.0 C++ SDK/Examples`. From the project root run

```sh
sh Plugin/AE/build_ae.sh
sh Legacy/Plugin/AE/build_ae.sh
bash Plugin/AE/make_pkg.sh "/absolute/path/KaptainsFilmLook04.plugin" "/absolute/path/KaptainsFilmLook.plugin"
```

Use the paths printed by the two builds. Packaging expects a fresh output directory under Local/Release. The source includes the compatibility renderer. Adobe SDKs are separate. See [LICENSE](LICENSE) and [LICENSE-EXCEPTION](LICENSE-EXCEPTION).

## Development

Created and directed by [Henrik Jonas Kaptain](https://kaptainen.dk).

- **Version 0.1** — Developed with assistance from Anthropic Claude.
- **Version 0.4** — Developed with assistance from [OpenAI Codex](https://github.com/codex).

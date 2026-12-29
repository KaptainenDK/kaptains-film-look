// Kaptains Film Look - Copyright (C) 2026 Henrik Jonas Kaptain
// SPDX-License-Identifier: GPL-3.0-or-later (with an additional permission for the Adobe SDKs, see LICENSE-EXCEPTION)
#pragma once
namespace kf {
// The preset action writes editable controls, never a hidden rendering override.
struct Look {
    float lens, ca, blur, vignette, bloom, threshold, radius, halo, haloThreshold, haloRadius;
    float grain, size, roughness, colour;
};
// Preset widths specified in the same HD pixels shown by the Adobe controls.
inline constexpr double grainHdScale = 2202.9071700822983 / 1600.0;
constexpr float hdGrain(double pixels) { return static_cast<float>(pixels / grainHdScale); }
inline constexpr Look looks[] = {
    // distortion  CA  soft  vig   bloom  thr  rad   halo thr   rad   grain size rough colour
    {0,    0,    0,   .78f, .29f, .57f, 1.4f, .44f,.72f,.65f, .22f,hdGrain(1.05),.24f,0}, // Signature
    {0,    0,   .16f, .62f, .21f, .66f, 1.8f, .19f,.82f,.55f, .17f, .76f,.18f,0}, // Portrait
    {0,   .44f,  0,  1.05f, .48f, .39f, 2.2f, .70f,.59f,1.0f, .24f,hdGrain(1.12),.28f,.12f}, // Neon
    {.06f,.85f, .32f,1.24f, .26f, .61f, 1.2f, .58f,.70f,.84f, .52f,1.42f,.48f,.16f}, // 16
    {0,    0,   .42f, .52f, .49f, .49f, 2.5f, .32f,.74f,1.3f, .14f, .94f,.22f,0}, // Diffusion
    {0,    0,    0,   .43f, 0,    .65f, 1.2f, 0,   .80f,.70f, .22f, .72f,0,0}, // Fine
    {0,    0,    0,  1.00f, 0,    .65f, 1.2f, 0,   .80f,.70f, .34f,hdGrain(1.20),.35f,.40f}, // Classic
    {0,    0,     0,  .46f,.13f,.77f,1.0f,.16f,.86f,.45f,.12f,.72f,.12f,0}, // Clean Cinema
    {.09f,1.15f,.51f,1.18f,.31f,.60f,1.6f,.39f,.72f,.78f,.20f,hdGrain(1.10),.30f,.08f}, // Vintage Glass
    {.12f,1.4f, .58f,1.58f,.33f,.54f,1.3f,.76f,.63f,.93f,.77f,hdGrain(1.65),.62f,0} // Super 8
};
}

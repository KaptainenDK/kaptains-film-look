// Copyright (C) 2026 Henrik Jonas Kaptain. SPDX-License-Identifier: GPL-3.0-or-later
// Compiled as C++ and stringified for Metal. All coordinates are in output pixels.
KF_SHARED(
inline float em_sat(float a) { return a<0.f ? 0.f : (a>1.f ? 1.f : a); }
inline float em_sample(unsigned x,unsigned y,unsigned seed) {
    unsigned v=x*0x9e3779b9u+y*0x85ebca6bu+seed;
    v^=v>>16; v*=0x7feb352du; v^=v>>15; v*=0x846ca68bu; v^=v>>16;
    // Four uniforms approximate a bell curve without transcendental functions.
    return (float((v&255u)+((v>>8)&255u)+((v>>16)&255u)+(v>>24))-510.f)*0.00676588f;
}
inline float em_field(float x,float y,float scale,unsigned seed) {
    // Q16 coordinates keep the two backends on the same lattice even for tiny grain.
    unsigned step=unsigned(scale*65536.f);
    unsigned a=(4u*unsigned(x)+3u*unsigned(y))*step+((seed&255u)<<8);
    unsigned b=(4u*unsigned(y)-3u*unsigned(x))*step+(seed&65280u);
    unsigned ix=a>>16,iy=b>>16;
    float u=float(a&65535u)/65536.f,v=float(b&65535u)/65536.f;
    float h0=(1.f-u)*em_sample(ix,iy,seed)+u*em_sample(((ix+1u)&65535u),iy,seed);
    float h1=(1.f-u)*em_sample(ix,((iy+1u)&65535u),seed)+u*em_sample(((ix+1u)&65535u),((iy+1u)&65535u),seed);
    return ((1.f-v)*h0+v*h1)/sqrt((1.f-2.f*u*(1.f-u))*(1.f-2.f*v*(1.f-v)));
}
inline float em_layer(float x,float y,float freq,unsigned seed,float fine,float coarse,float protect) {
    float a=em_field(x,y,freq,seed);
    float b=em_field(y,x,floor(0.42f*freq*65536.f+.5f)/65536.f,seed+0xa341316cu);
    // The cross-term skews the upper tail where the two fields coincide.
    // Blend it out without changing the grid, seeds or layer weights.
    return fine*a+coarse*b*(1.f+0.12f*(1.f-em_sat(1.5f*protect))*a);
}
inline float em_soft_peak(float n,float protect) {
    // Smooth, odd transfer on the noise alone, after mixing the colour fields.
    // Keep central values linear and avoid flat-topped clumps at the extremes.
    if(protect<=0.f) return n;
    float excess=fabs(n)-1.0f;
    if(excess<=0.f) return n;
    float compressed=1.f+excess/sqrt(1.f+protect*excess*excess);
    return n<0.f ? -compressed : compressed;
}
inline float em_tone(float t,float dark,float middle,float light) {
    return dark*(1.f-t)*(1.f-t)+middle*2.f*t*(1.f-t)+light*t*t;
}
// Scene linear toe and shoulder, pivot at 18% grey. Preserve super-white headroom.
inline float em_response(float c,float lum,float shoulder,float toe,float contrast,
                         float saturation,float density,float shift,float fade,float channel) {
    float tone=em_sat(lum);
    float chroma=c-lum;
    float v=lum+chroma*saturation/(1.f+density*fabs(chroma));
    v*=1.f+shift*channel*4.f*tone*(1.f-tone);
    v*=1.f+(contrast-1.f)*(v-.18f)/(fabs(v)+.18f);
    if(v>0.5f) v=.5f+(v-.5f)/(1.f+2.f*shoulder*(v-.5f));
    if(v>0.f && v<.18f) {
        float s=1.f-v/.18f;
        v*=1.f-toe*s*s;
    }
    return v+fade*.06f*(1.f-tone)*(1.f-tone);
}
)

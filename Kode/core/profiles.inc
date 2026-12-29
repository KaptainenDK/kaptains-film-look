// Creative profiles. They are offsets to the selected look, never written over keyframes.
static void apply_profiles(const KFInfo& i,kf::Params& p) {
    struct Lens { float bend,fringe,soft,falloff; };
    static constexpr Lens lenses[]={{0,0,0,0},{-.012f,.06f,0,.1f},{.048f,.51f,.18f,.5f},
                                   {.12f,.78f,.24f,.75f},{.009f,.04f,.33f,.2f}};
    auto l=lenses[popup_index(i.optic,5)];
    static constexpr float ratios[]={1,1.33f,1.5f,2};
    p.squeeze=ratios[popup_index(i.anam,4)];
    if(p.squeeze>1){
        float power=p.squeeze-1;
        l.bend+=.09f*power;
        p.bloom_intensity=(p.bloom_enable?p.bloom_intensity:0.f)+.18f*power;
        p.bloom_enable=true; p.bloom_stretch=std::max(p.bloom_stretch,power*.85f);
    }
    auto add=[](bool& enabled,float& value,float offset) {
        if(offset!=0){value=(enabled?value:0.f)+offset; enabled=true;}
    };
    add(p.lens_enable,p.lens_amount,l.bend);
    add(p.ca_enable,p.ca_amount,l.fringe);
    add(p.lblur_enable,p.lblur_amount,l.soft);
    add(p.vig_enable,p.vig_amount,l.falloff);
    int format=popup_index(i.format,5);
    static constexpr float sizes[]={1,.72f,1.35f,2.1f,1};
    static constexpr float amounts[]={1,.8f,1.12f,1.32f,1};
    p.emulsion=i.format>0 && format!=4;
    p.grain_size*=sizes[format]; p.grain_amount*=amounts[format];
    p.shadow=i.shadow;p.middle=i.middle;p.light=i.light;
    p.haloEdge=i.hal_edge;p.haloRed=i.hal_red;
    struct Stock {float shoulder,toe,contrast,sat,density,warm,fade;};
    static constexpr Stock stocks[]={{0,0,0,0,0,0,0},{.36f,.15f,.12f,.06f,.18f,.04f,0},
        {.62f,.22f,-.08f,-.09f,.12f,-.11f,.05f},{.51f,.38f,.26f,.13f,.27f,.16f,.12f},
        {.38f,.35f,.31f,-1,0,0,.04f}};
    int s=popup_index(i.stock,5);
    auto a=stocks[s];
    p.shoulder=em_sat(a.shoulder+i.shoulder); p.toe=em_sat(a.toe+i.toe);
    p.contrast=std::clamp(1+a.contrast+i.contrast,.2f,2.f);
    p.saturation=std::clamp(1+a.sat+i.sat,0.f,2.f);
    p.density=em_sat(a.density+i.density);p.shift=std::clamp(a.warm+i.shift*.5f,-.6f,.6f);
    p.fade=em_sat(a.fade+i.fade);
    p.response=i.resp_on && (s||i.shoulder||i.toe||i.contrast||i.sat||i.density||i.shift||i.fade);
    if(p.response && s==4 && !i.sat)p.grain_color=0;
}

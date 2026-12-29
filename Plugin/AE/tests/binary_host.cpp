// Kaptains Film Look - Copyright (C) 2026 Henrik Jonas Kaptain
// SPDX-License-Identifier: GPL-3.0-or-later (with an additional permission for the Adobe SDKs, see LICENSE-EXCEPTION)
#include "KaptainFilm.h"
#include "PrSDKAESupport.h"
#include <dlfcn.h>
// Local macOS binary test host. stdin/stdout use raw packed scanlines.
static int depth=8;
static bool premiere=false;
static PF_PixelFormatSuite1 pr;
static PF_Err prfmt(PF_EffectWorld*,PrPixelFormat* f){*f=PrPixelFormat_BGRA_4444_32f;return 0;}
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <cstring>
static PF_WorldSuite2 suite;
static PF_ParamDef defs[KF_NUM_PARAMS];
static int count=1;
static PF_Err add(PF_ProgPtr,A_long,PF_ParamDefPtr def){ if(count>=KF_NUM_PARAMS)return 1;defs[count++]=*def;return 0;}
static PF_Err ui(PF_ProgPtr,PF_CustomUIInfo*){return 0;}
static PF_Err fmt(const PF_EffectWorld*, PF_PixelFormat* f){*f=depth==8?PF_PixelFormat_ARGB32:depth==16?PF_PixelFormat_ARGB64:PF_PixelFormat_ARGB128;return 0;}
static SPErr acquire(const char* name,int32,const void** ptr){if(!strcmp(name,kPFPixelFormatSuite)){pr.GetPixelFormat=prfmt;*ptr=&pr;return 0;}if(strcmp(name,kPFWorldSuite))return 1;*ptr=&suite;return 0;}
static SPErr release(const char*,int32){return 0;}
int main(int argc,char** argv){
 if(argc!=10)return 1;
 auto mod=dlopen(argv[1],RTLD_NOW|RTLD_LOCAL); if(!mod){fprintf(stderr,"%s",dlerror());return 2;}
 auto run=(decltype(&EffectMain))dlsym(mod,"EffectMain");if(!run)return 3;
 int w=atoi(argv[2]),h=atoi(argv[3]),look=atoi(argv[4]),frames=atoi(argv[5]);int n=w*h;
 depth=atoi(argv[6]); premiere=depth==33;
 int bpp=depth==8?4:depth==16?8:16;
 if(w<1||h<1||w>8192||h>8192||look>9||look< -1)return 9;
 std::vector<unsigned char> a(n*bpp),b(n*bpp);

 PF_InData in={}; PF_OutData out={}; PF_LayerDef dest={}; PF_ParamDef* params[KF_NUM_PARAMS];
 SPBasicSuite basic={};basic.AcquireSuite=acquire;basic.ReleaseSuite=release;suite.PF_GetPixelFormat=fmt;
 in.pica_basicP=&basic;in.width=w;in.height=h;in.time_step=1;in.time_scale=25;in.appl_id=premiere?kAppID_Premiere:'FXTC';
 in.inter.add_param=add;in.inter.register_ui=ui;
 for(int i=0;i<KF_NUM_PARAMS;i++)params[i]=&defs[i];
 if(run(PF_Cmd_PARAMS_SETUP,&in,&out,params,&dest,nullptr)||count!=KF_NUM_PARAMS)return 5;
 dest.width=w;dest.height=h;dest.rowbytes=w*bpp;dest.data=(PF_PixelPtr)b.data();
 defs[0].u.ld=dest;defs[0].u.ld.data=(PF_PixelPtr)a.data();
 defs[KF_ZONE_CENTER].u.td.x_value=w*32768;defs[KF_ZONE_CENTER].u.td.y_value=h*32768;
 if(getenv("KFL_EXERCISE")){
    defs[KF_STOCK].u.pd.value=2+(look%4);defs[KF_OPTIC].u.pd.value=2+(look%4);
    defs[KF_ANAM].u.pd.value=2+(look%3);defs[KF_FORMAT].u.pd.value=2+(look%3);
    defs[KF_SHADOW].u.fs_d.value=130;defs[KF_MIDDLE].u.fs_d.value=85;
    defs[KF_LIGHT].u.fs_d.value=40;defs[KF_TOE].u.fs_d.value=25;
 }
 defs[KF_INPUT_SPACE].u.pd.value=atoi(argv[7]);
 defs[KF_COMPARE].u.bd.value=atoi(argv[8]);
 if(look>=0){defs[KF_APPLY_LOOK].u.pd.value=look+2;PF_UserChangedParamExtra action={};action.param_index=KF_APPLY_LOOK;
 if(run(PF_Cmd_USER_CHANGED_PARAM,&in,&out,params,&dest,&action))return 6;}
 for(int j=0;j<frames;j++){in.current_time=j;
 if((j==0||atoi(argv[9])) && fread(a.data(),bpp,n,stdin)!=(size_t)n)return 4;
 if(run(PF_Cmd_RENDER,&in,&out,params,&dest,nullptr))return 7;
 if(fwrite(b.data(),bpp,n,stdout)!=n)return 8;}
}

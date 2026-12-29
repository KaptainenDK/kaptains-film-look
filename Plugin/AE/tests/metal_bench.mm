// Copyright (C) 2026 Henrik Jonas Kaptain. SPDX-License-Identifier: GPL-3.0-or-later
#import <Metal/Metal.h>
#include <string>
#include "kf_gpu_types.h"
#include "../../../Kode/core/kf_looks.hpp"
#include <chrono>
#include <cstdio>
#include <algorithm>
#define PTR(x) ((__bridge void*)(x))
int main(int argc,char**argv){ @autoreleasepool {
 int w=3840,h=2160,n=8;
 if(argc==4){w=atoi(argv[1]);h=atoi(argv[2]);n=atoi(argv[3]);}
 if(w<=0||h<=0||n<=0)return 1;
 auto d=MTLCreateSystemDefaultDevice();auto q=[d newCommandQueue];auto data=kf_gpu_make_data(PTR(d));
 if(!data||kf_gpu_data_groups(data)!=7)return 2;
 for(int half:{0,1}){
 size_t len=size_t(w)*h*(half?8:16);
 auto src=[d newBufferWithLength:len options:MTLResourceStorageModeShared];
 auto dst=[d newBufferWithLength:len options:MTLResourceStorageModeShared];
 for(size_t j=0;j<len/(half?2:4);j++){float a=j%4==3?1.f:float((j*37)%509)/508;
 if(half)((__fp16*)src.contents)[j]=a;else ((float*)src.contents)[j]=a;}
 const bool optics=getenv("KFL_BOKEH")!=nullptr;
 for(int k=0;k<(optics?3:10);k++){
 auto r=kf::looks[k];KFPremValue v[76]={};for(auto& x:v)x.type=1;
 v[5].type=2;v[5].x=v[5].y=.5;
 for(int j:{48,60}){v[j].type=3;v[j].wideInteger=true;v[j].raw=j==48?0xff00ff00ff00ff00ull:0xff00ff004d000f00ull;}
 double px=2202.9071700822983;
 int ids[]={0,10,19,26,34,41,53,65,11,20,27,28,35,43,42,44,55,54,56,66,67,68,69,1,2,6,12,13,14,31,36,37,38,70,71,72};
 double val[]={double(k+2),double(!!r.lens),double(!!r.ca),double(!!r.blur),1.,double(!!r.bloom),double(!!r.halo),1.,100*r.lens,r.ca*px/2000,1.,r.blur,r.vignette,100*r.bloom,100*r.threshold,r.radius,100*r.halo,100*r.haloThreshold,r.haloRadius,100*r.grain,r.size*px/1600,100*r.roughness,100*r.colour,100,1,100,1,100,2,100,50,35,100,50,1,1};
 static_assert(sizeof(ids)/sizeof(int)==sizeof(val)/sizeof(double));
 for(size_t j=0;j<sizeof(ids)/sizeof(int);j++)v[ids[j]].num=val[j];
 v[30].num=50; for(int i:{0,2,14,27})v[i].num-=1;
 double elapsed=0;
 for(int f=-2;f<n;f++){
 KFGpuFrameParams fp={};std::vector<KFGpuPass> passes;KFPlan plan;bool heavy=false;
 KFPremValue m[98]={};
 for(auto& x:m)x.type=1;
 for(int j=0;j<76;j++)m[j+(j>=4?5:0)]=v[j];
 m[82].num=m[83].num=100; m[84].num=75; m[85].num=85; m[86].num=65;m[89].num=1;
 if(getenv("KFL_STOCK"))m[5].num=3;
 // Same three isolated optics and eye position as the UHD host comparison.
 if(optics){
    for(int i:{15,24,39,46,58,70,89})m[i].num=0;
    m[31].num=1; m[32].num=4+k; m[33].num=2.2;
    m[35].num=22; m[36].num=58; m[10].y=.36;
 }
 if(!kf_prem_prepare(m,98,w,h,f+2,7,fp,passes,plan,heavy))return 3;
 fp.srcPitch=fp.dstPitch=w;
 auto start=std::chrono::steady_clock::now();
 if(kf_gpu_exec(data,PTR(d),PTR(q),PTR(src),PTR(dst),fp,passes,heavy?&plan:nullptr,half))return 4;
 if(f>=0){
    double seconds=std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count();
    elapsed+=seconds;
    if(getenv("KFL_TIMES"))fprintf(stderr,"%d %d %d %.5f\n",half?16:32,k+1,f,1000*seconds);
 }
 // Compare the last frame to a padded, in-place Premiere-style render.
 if(f==n-1 && getenv("KFL_QUEUE_CHECK")){
   // Replay three unsynchronised renders with distinct outputs on one Adobe-style queue.
   id<MTLBuffer> outputs[3];
   for(int j=0;j<3;j++){
     outputs[j]=[d newBufferWithLength:len options:MTLResourceStorageModeShared];
     if(!outputs[j]||kf_gpu_exec(data,PTR(d),PTR(q),PTR(src),PTR(outputs[j]),fp,passes,heavy?&plan:nullptr,half,true))return 10;
   }
   auto fence=[q commandBuffer];[fence commit];[fence waitUntilCompleted];
   if(fence.status!=MTLCommandBufferStatusCompleted)return 11;
   for(int j=0;j<3;j++)if(memcmp(outputs[j].contents,dst.contents,len))return 12;
 }
 if(f==n-1 && getenv("KFL_CHECK_PITCH")){
   const size_t stride=(w+13)*(half?8:16), row=w*(half?8:16);
   auto b=[d newBufferWithLength:stride*h options:MTLResourceStorageModeShared];
   if(!b)return 6;
   auto px=(unsigned char*)b.contents;
   memset(px,0x55,stride*h);
   for(int y=0;y<h;y++)memcpy(px+y*stride,(unsigned char*)src.contents+y*row,row);
   fp.srcPitch=fp.dstPitch=w+13;
   if(kf_gpu_exec(data,PTR(d),PTR(q),PTR(b),PTR(b),fp,passes,heavy?&plan:nullptr,half))return 7;
   for(int y=0;y<h;y++){
     if(memcmp(px+y*stride,(unsigned char*)dst.contents+y*row,row))return 8;
     for(size_t x=row;x<stride;x++)if(px[y*stride+x]!=0x55)return 9;
   }
 }
 }
 if(getenv("KFL_DUMP")){auto file=fopen((std::string(getenv("KFL_DUMP"))+"-"+std::to_string(half)+"-"+std::to_string(k)).c_str(),"wb");if(!file)return 5;fwrite(dst.contents,1,len,file);fclose(file);}
 auto bytes=(unsigned char*)dst.contents;uint64_t hash=0;
 for(size_t j=0;j<len;j++)hash=hash*31+bytes[j];
 printf("%d %d %.3f %llx\n",half?16:32,k+1,1000*elapsed/n,(unsigned long long)hash);fflush(stdout);
 }}
 kf_gpu_free_data(data);
}}

// Kaptains Film Look - Copyright (C) 2026 Henrik Jonas Kaptain
// SPDX-License-Identifier: GPL-3.0-or-later
// Build 33. Call on an unkeyframed Kaptains Film Look 0.4 instance.
// Premiere ExtendScript uses zero-based popup indices. Write the supervised values too.
function loadFilmLook(fx,n){
 var p=fx.properties;
 if(fx.displayName!="Kaptains Film Look 0.4"||p.numItems!=98||p[71].displayName!="Strength - grain visibility"||!(n>=1&&n<=10&&n==Math.floor(n)))throw Error("Unsupported effect or preset");
 var r=kflValues[n-1],px=2202.9071700822983;
 if(Number(p[8].getValue())==5) r=r.slice(0,10).concat(kflValues[9].slice(10));
 var ids=[0,10,19,26,34,41,53,65,11,20,27,28,35,43,42,44,55,54,56,66,67,68,69];
 for(var k=1;k<ids.length;k++)ids[k]+=5;
 var values=[n,!!r[0],!!r[1],!!r[2],!!r[3],!!r[4],!!r[7],!!r[10],100*(r[0]||.08),(r[1]||.8)*px/2000,0,r[2]||.5,r[3],100*(r[4]||.29),100*r[5],r[6],100*(r[7]||.44),100*r[8],r[9],100*r[10],r[11]*px/1600,100*r[12],100*r[13]];
 for(var j=0;j<ids.length;j++)if(p[ids[j]].isTimeVarying())throw Error("Keyframes present");
 for(j=0;j<ids.length;j++)p[ids[j]].setValue(values[j],j==ids.length-1?1:0);
 for(j=0;j<ids.length;j++)if(!(Math.abs(Number(p[ids[j]].getValue())-Number(values[j]))<.0001))throw Error("Value mismatch "+ids[j]);
}
var kflValues=[[0.0, 0.0, 0.0, 0.78, 0.29, 0.57, 1.4, 0.44, 0.72, 0.65, 0.22, 0.7626285949839806, 0.24, 0.0], [0.0, 0.0, 0.16, 0.62, 0.21, 0.66, 1.8, 0.19, 0.82, 0.55, 0.17, 0.76, 0.18, 0.0], [0.0, 0.44, 0.0, 1.05, 0.48, 0.39, 2.2, 0.7, 0.59, 1.0, 0.24, 0.8134705013162461, 0.28, 0.12], [0.06, 0.85, 0.32, 1.24, 0.26, 0.61, 1.2, 0.58, 0.7, 0.84, 0.52, 1.42, 0.48, 0.16], [0.0, 0.0, 0.42, 0.52, 0.49, 0.49, 2.5, 0.32, 0.74, 1.3, 0.14, 0.94, 0.22, 0.0], [0.0, 0.0, 0.0, 0.43, 0.0, 0.65, 1.2, 0.0, 0.8, 0.7, 0.22, 0.72, 0.0, 0.0], [0.0, 0.0, 0.0, 1.0, 0.0, 0.65, 1.2, 0.0, 0.8, 0.7, 0.34, 0.8715755371245493, 0.35, 0.4], [0.0, 0.0, 0.0, 0.46, 0.13, 0.77, 1.0, 0.16, 0.86, 0.45, 0.12, 0.72, 0.12, 0.0], [0.09, 1.15, 0.51, 1.18, 0.31, 0.6, 1.6, 0.39, 0.72, 0.78, 0.2, 0.7989442423641703, 0.3, 0.08], [0.12, 1.4, 0.58, 1.58, 0.33, 0.54, 1.3, 0.76, 0.63, 0.93, 0.77, 1.1984163635462552, 0.62, 0]];
// Premiere scripts may skip supervised popup callbacks. Set the editable values explicitly.
function loadFilm8mm(fx){
 var p=fx.properties,ids=[8,71,72,73,74],v=[5,77,1.65,62,0];
 if(fx.displayName!="Kaptains Film Look 0.4"||p.numItems!=98||p[8].displayName.indexOf("Grain Format")!=0)throw Error("Unsupported effect");
 for(var k=0;k<ids.length;k++)if(p[ids[k]].isTimeVarying())throw Error("Keyframes present");
 for(k=0;k<ids.length;k++)p[ids[k]].setValue(v[k],k==ids.length-1?1:0);
 for(k=0;k<ids.length;k++)if(Math.abs(Number(p[ids[k]].getValue())-v[k])>.0001)throw Error("8 mm value mismatch");
}

#!/usr/bin/env python3
"""Generate the scalar/auto-vectorized equivalent of pack77.cpp."""
from pathlib import Path
import sys
s=Path(sys.argv[1]).read_text()
a=s.index('struct alignas(64) Mask')
b=s.index('struct Profile',a)
s=s[:a]+'''struct alignas(64) Mask {array<U,16> w;};
Mask both(Mask a,Mask const&b){for(int i=0;i<16;i++)a.w[i]&=b.w[i];return a;}
bool nonempty(Mask const&a){U v=0;for(U x:a.w)v|=x;return v!=0;}
bool intersect(Mask&a,Mask const&b){U v=0;for(int i=0;i<16;i++){a.w[i]&=b.w[i];v|=a.w[i];}return v!=0;}
'''+s[b:]
old='for(int j=0;j<35;j++){allow[j]={_mm512_load_si512(masks[j]),_mm512_load_si512(masks[j]+8)};allow3[j]={_mm512_load_si512(masks3[j]),_mm512_load_si512(masks3[j]+8)};}all={_mm512_set1_epi64(-1),_mm512_set_epi64((1ULL<<48)-1,-1,-1,-1,-1,-1,-1,-1)};'
new='for(int j=0;j<35;j++)for(int i=0;i<16;i++){allow[j].w[i]=masks[j][i];allow3[j].w[i]=masks3[j][i];}all.w.fill(~0ULL);all.w.back()=(1ULL<<48)-1;'
assert s.count(old)==1;s=s.replace(old,new)
old='alignas(64) U w[16];_mm512_store_si512(w,mask.a);_mm512_store_si512(w+8,mask.b);'
new='auto const&w=mask.w;'
assert s.count(old)==1;s=s.replace(old,new)
assert '_mm512_' not in s
Path(sys.argv[2]).write_text(s)

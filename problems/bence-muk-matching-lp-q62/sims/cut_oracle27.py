#!/usr/bin/env python3
"""Extend neutral_transport27.py's generated integral transport with exact
binary-cut split counts and adaptive search.
Usage: python cut_oracle27.py neutral.cpp out.cpp
"""
from pathlib import Path
import sys
s=Path(sys.argv[1]).read_text()
def replace(a,b):
    global s
    assert s.count(a)==1,a[:100]
    s=s.replace(a,b)
replace('#include <immintrin.h>', '''#include <immintrin.h>
#include <omp.h>
void zeta27(vector<uint32_t>&v,bool inv){size_t N=v.size();for(size_t h=1;h<N;h*=2){
 #pragma omp parallel for schedule(static) if(N>=1048576)
 for(size_t i=0;i<N/2;i++){size_t b=i&(h-1),a=(i-b)*2+b;if(inv)v[a+h]-=v[a];else v[a+h]+=v[a];}}}''')
replace('int budget=max(2000,min(250000,4*oldgap));', '''int ell=n-3,k=r-1;size_t Z=size_t(1)<<ell;vector<uint32_t>za(Z),zb(Z),both(Z);M all=(1u<<ell)-1;
   for(M A=(1u<<k)-1;A<=all;A=nxt(A)){int j=single[A];assert(j>=0);za[A]=f.level[j]<0;zb[A]=f.level[j+1]<0;}
   zeta27(za,false);zeta27(zb,false);
   #pragma omp parallel for schedule(static) if(Z>=1048576)
   for(size_t t=0;t<Z;t++)both[t]=za[t]*zb[t];zeta27(both,true);
   L capcut=0,blocked=0;for(int i=0;i<ns;i++)if(f.level[i]>=0)capcut++;for(int i=0;i<ni;i++)if(f.level[ns+i]>=0)capcut+=fibre(I[i])-1;
   for(auto&it:items){bool hit=true;for(int j:it.key)if(j>=0&&f.level[j]<0)hit=false;if(hit&&!both[it.comp>>2])blocked++;}
   cerr<<"CUT ORACLE blocked "<<blocked<<" cap "<<capcut<<" margin "<<blocked-capcut<<"\\n";
   if(r<=4)for(auto&it:items){uint32_t ct=0;M C=it.comp>>2;for(M A=C;A;A=(A-1)&C)if(__builtin_popcount(A)==k)ct+=(f.level[single[A]]<0&&f.level[single[C^A]+1]<0);assert(ct==both[C]);}
   if(blocked>capcut){cerr<<"BINARY WITNESS CANDIDATE (literal replay required)\\n";checkpoint(true);return 0;}
   int budget=max(2000,min(180000,4*oldgap));''')
replace('M comp=items[j].comp;int st=rng()%splits.size(),bb=-1,cc=-1,bscore=INT_MAX;', '''M comp=items[j].comp,C=comp>>2;uint32_t z=oldcharge==1?both[C]:za[C]+zb[C]-both[C];assert(z<=splits.size());
      bool allowEqual=stagnant>0 && items[j].b>=0;
      if(!z&&!allowEqual)return pair<int,int>{-1,-1};
      if(z)trial=min((int)splits.size(),max(tries,min(trial,(int)(4*splits.size()/z+1))));else trial=min(trial,64);
      int st=rng()%splits.size(),bb=-1,cc=-1,bscore=INT_MAX;''')
replace('if(!stagnant && round%3!=2)continue;', 'if(!allowEqual)continue;')
replace('if(require_route&&rx+ry==0)continue;', 'if(require_route&&rx+ry==0&&charge>=oldcharge)continue;')
replace('assert(demand-value<=oldgap);int extra=f.run(ns,ni,gs);', 'za.clear();zb.clear();both.clear();za.shrink_to_fit();zb.shrink_to_fit();both.shrink_to_fit();assert(demand-value<=oldgap);int extra=f.run(ns,ni,gs);')
Path(sys.argv[2]).write_text(s)

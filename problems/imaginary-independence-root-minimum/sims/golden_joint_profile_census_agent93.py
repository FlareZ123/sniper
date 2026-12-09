#!/usr/bin/env python3
"""Replay the relaxed profile census from the earlier standalone capacity census."""
from pathlib import Path
import sys
def once(s,a,b):
    if s.count(a)!=1: raise ValueError(f'expected one anchor: {a[:80]}')
    return s.replace(a,b)
def patch(s):
    s=once(s,'#include "golden_joint_capacity_agent93.hpp"','#include "golden_joint_profile_agent93.hpp"')
    s=once(s,'long long types=0,options=0,solves=0,nodes=0,strict=0;','long long types=0,options=0,solves=0,nodes=0,strict=0; long long profCases=0,profGainLo=0,profGainHi=0,profReject=0,profFront=0,profPairs=0,profCapped=0;')
    anchor='void evalshape(const Sig&sig,const vector<int>&switches,U full){'
    s=once(s,anchor,'''// Same baseline as the original lattice's forced-neighbor / single-edge increment bounds.
pair<vector<int>,vector<int>> old_profile(int r,int mn,int mx,const array<unsigned,7>&A){
 int total=0;for(auto u:A)total+=pop(u);int nmin=max(0,total-mx),nmax=total-mn;
 vector<int>L,H;for(int s=1;s<=7;s++)for(int k=1;k<=r-s;k++){
  int tlo=0,thi=0,flo=0,fhi=0;vector<int>delta;for(int i=0;i<7;i++)for(int j=0;j<r;j++)if(i!=j&&(A[i]>>j&1))delta.push_back(0);
  for(unsigned S=1;S<128;S++)if(pop(S)==s){unsigned U=0;for(unsigned z=S;z;z&=z-1)U|=A[__builtin_ctz(z)];int d=r-pop(U);tlo+=d>=k;flo+=joint93::C(d,k);vector<int>cost;
   for(int j=0;j<r;j++)if((U>>j&1)&&!(S>>j&1)){int c=0;for(unsigned z=S;z;z&=z-1)c+=A[__builtin_ctz(z)]>>j&1;cost.push_back(c);}sort(cost.begin(),cost.end());int rem=nmax,du=d;for(int c:cost){if(rem<c)break;rem-=c;du++;}thi+=du>=k;fhi+=joint93::C(du,k);
   int idx=0;for(int i=0;i<7;i++)for(int j=0;j<r;j++)if(i!=j&&(A[i]>>j&1)){if(S>>i&1){bool only=true;for(unsigned z=S^(1u<<i);z;z&=z-1)if(A[__builtin_ctz(z)]>>j&1)only=false;if(only)delta[idx]+=joint93::C(d,k-1);}idx++;}
  }sort(delta.begin(),delta.end());assert(nmin<=(int)delta.size());for(int i=0;i<nmin;i++)flo+=delta[i];int cap=joint93::C(r-s,k);tlo=max(tlo,(flo+cap-1)/cap);L.push_back(tlo);L.push_back(flo);H.push_back(thi);H.push_back(fhi);
 }return {L,H};
}
'''+anchor)
    s=once(s,'if(pair<NEED||pair<=v.joint)return;','if(pair<NEED)return;')
    a='int ans=solver.solve();solves++;nodes+=solver.nodes;if(ans<pair)strict++;v.joint=max(v.joint,ans);'
    s=once(s,a,a+'''if(ans<NEED)return;
 auto p=joint93::conditioned_profiles(solver,NEED,ans);auto base=old_profile(R,NEED,ans,adj);profCases++;profFront+=p.frontier;profPairs+=p.pairs;profCapped+=p.capped;
 if(!p.feasible){profReject++;return;}bool x=false,y=false;for(int f=0;f<(int)p.lo.size();f++){x|=p.lo[f]>base.first[f];y|=p.hi[f]<base.second[f];assert(max(p.lo[f],base.first[f])<=min(p.hi[f],base.second[f]));}profGainLo+=x;profGainHi+=y;''')
    s=once(s,'<<" nodes="<<nodes<<"\\n";','<<" nodes="<<nodes<<"\\n";cerr<<"PROFILES options="<<profCases<<" gainLo="<<profGainLo<<" gainHi="<<profGainHi<<" rejected="<<profReject<<" frontier="<<profFront<<" pairs="<<profPairs<<" capped="<<profCapped<<"\\n";')
    return s
if __name__=='__main__':
    if len(sys.argv)!=3: raise SystemExit(__doc__)
    Path(sys.argv[2]).write_text(patch(Path(sys.argv[1]).read_text()),encoding='utf-8')

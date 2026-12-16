#!/usr/bin/env python3
"""Apply after golden_joint_patch_agent93.py; preserve the original TSV schema."""
from pathlib import Path
import sys

def once(s,a,b):
    if s.count(a)!=1: raise ValueError(f'expected exactly one anchor: {a[:80]}')
    return s.replace(a,b)

def patch(s):
    s='#include "golden_joint_profile_agent93.hpp"\n'+s
    s=once(s,'jointReject=0,jointTighten=0;};','jointReject=0,jointTighten=0,profileCalls=0,profileReject=0,profileLo=0,profileHi=0,profileFront=0,profilePairs=0,profileCapped=0;};')
    s=once(s,'       map<pair<int,int>,pair<V,V>> profileMemo;','       map<tuple<int,int,int>,joint93::ProfileBounds> conditionedMemo;\n       map<pair<int,int>,pair<V,V>> profileMemo;')
    s=once(s,'        const auto&pr=profile(mn,mx);auto &v=tab[ci]', '''        auto pr=profile(mn,mx);auto ck=make_tuple(c.need,mn,mx);auto it=conditionedMemo.find(ck);
        if(it==conditionedMemo.end()){
         joint93::Solver ps(r,w,c.need,active,sh.Cq,sh.Ck,sh.loC,sh.loO,mn,mx,A,expected,actualSwitches,requiredMasks);
         auto x=joint93::conditioned_profiles(ps,mn,mx);st.profileCalls++;st.profileFront+=x.frontier;st.profilePairs+=x.pairs;st.profileCapped+=x.capped;it=conditionedMemo.emplace(ck,move(x)).first;
        }
        const auto& cp=it->second;if(!cp.feasible){st.profileReject++;continue;}bool prOK=true,loGain=false,hiGain=false;assert(cp.lo.size()==pr.first.size()&&cp.hi.size()==pr.second.size());
        for(int j=0;j<(int)pr.first.size();j++){loGain|=cp.lo[j]>pr.first[j];hiGain|=cp.hi[j]<pr.second[j];pr.first[j]=max(pr.first[j],cp.lo[j]);pr.second[j]=min(pr.second[j],cp.hi[j]);if(pr.first[j]>pr.second[j])prOK=false;}
        if(!prOK){st.profileReject++;continue;}st.profileLo+=loGain;st.profileHi+=hiGain;
        auto &v=tab[ci]''')
    s=once(s,'<<st.jointTighten<<"\\n";', '<<st.jointTighten<<" profileCalls="<<st.profileCalls<<" profileReject="<<st.profileReject<<" profileLo="<<st.profileLo<<" profileHi="<<st.profileHi<<" profileFront="<<st.profileFront<<" profilePairs="<<st.profilePairs<<" profileCapped="<<st.profileCapped<<"\\n";')
    return s

if __name__=='__main__':
    if len(sys.argv)!=3: raise SystemExit(__doc__)
    Path(sys.argv[2]).write_text(patch(Path(sys.argv[1]).read_text()),encoding='utf-8')

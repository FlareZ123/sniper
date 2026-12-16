#!/usr/bin/env python3
"""Deterministic extension of the pinned dense lattice source; no solver or new data.
Usage: python3 golden_joint_patch_agent93.py old/lattice_profile.cpp new.cpp
Compile new.cpp with -I path/to/sims (joint header lives there).
"""
from pathlib import Path
import sys

def replace_once(src, before, after):
    if src.count(before) != 1:
        raise ValueError(f'expected exactly one anchor: {before[:80]}')
    return src.replace(before, after)

def patch(src):
    src = '#include "golden_joint_capacity_agent93.hpp"\n' + src
    src = replace_once(src,
        'accepted=0,cutReject=0,degreeReject=0;};',
        'accepted=0,cutReject=0,degreeReject=0,jointCalls=0,jointNodes=0,jointReject=0,jointTighten=0;};')
    anchor = '       // Conditional forced-present profiles and exact optional-edge budget bounds.'
    src = replace_once(src, anchor, '''       // Exact simultaneous cover/degree optimization with the original component and reachability constraints.
       array<int,3> exactCap{};exactCap.fill(-1);
       vector<unsigned> actualSwitches;for(auto u:cut)actualSwitches.push_back(u.T);
       array<unsigned,7> expected{};for(int i=0;i<active;i++)expected[i]=expand[up[bl[i]]];
       vector<joint93::B> requiredMasks;
       for(int src=0;src<n+inact;src++)for(U V=req[src];V;V&=V-1){int v=ct(V);joint93::B mask=0;U S=src<n?block[src]:(1u<<(active+src-n));for(U z=S;z;z&=z-1){int i=ct(z);for(U y=block[v];y;y&=y-1)mask|=joint93::B(1)<<(r*i+ct(y));}requiredMasks.push_back(mask);}
       for(int need=1;need<=2;need++){
        int floor=999;for(int ci:todo)if(C[ci].need==need)floor=min(floor,max(q*r-C[ci].E,sh.loC+sh.loO));
        if(floor==999)continue;
        int upper=min({q*r-max(e0+slack,need==2?14:9),maxDegreeCap[need],jointCap});
        if(upper<floor){exactCap[need]=floor-1;continue;}
        joint93::Solver solver(r,w,need,active,sh.Cq,sh.Ck,sh.loC,sh.loO,floor,upper,A,expected,actualSwitches,requiredMasks);
        exactCap[need]=solver.solve();st.jointCalls++;st.jointNodes+=solver.nodes;
        assert(exactCap[need]<=upper);
       }
''' + anchor)
    src = replace_once(src,
        'if(mn>mx){st.degreeReject++;continue;}\n        // Force additional recovery cut edges',
        'if(mn>mx){st.degreeReject++;continue;}\n        if(exactCap[c.need]<mn){st.jointReject++;continue;}if(exactCap[c.need]<mx){mx=exactCap[c.need];st.jointTighten++;}\n        // Force additional recovery cut edges')
    src = replace_once(src,
        '<<st.degreeReject<<","<<st.cutReject<<"\\n";',
        '<<st.degreeReject<<","<<st.cutReject<<" jointCalls="<<st.jointCalls<<" jointNodes="<<st.jointNodes<<" jointReject="<<st.jointReject<<" jointTighten="<<st.jointTighten<<"\\n";')
    return src

if __name__ == '__main__':
    if len(sys.argv)!=3: raise SystemExit(__doc__)
    Path(sys.argv[2]).write_text(patch(Path(sys.argv[1]).read_text()),encoding='utf-8')

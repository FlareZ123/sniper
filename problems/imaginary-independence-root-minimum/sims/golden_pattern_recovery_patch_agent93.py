#!/usr/bin/env python3
"""Preserve individual attachment-option switch masks and add population rows."""
from pathlib import Path
import sys
def once(s,a,b):
    if s.count(a)!=1: raise ValueError(f'expected one anchor: {a[:80]}')
    return s.replace(a,b)
def lattice(s):
    s=once(s,'#include "golden_mark_recovery_agent93.hpp"','#include "golden_exterior_pattern_agent93.hpp"')
    a='vector<map<ShapeKey,joint93::MarkCaps>> markTab(C.size());'
    s=once(s,a,a+'''const char* patPath=getenv("AGENT93_PATTERN_RECOVERY_TABLE");const char* patJointEnv=getenv("AGENT93_PATTERN_JOINT");bool patJoint=patJointEnv&&string(patJointEnv)=="1";const char* patExtEnv=getenv("AGENT93_PATTERN_EXTERIOR");bool patExt=patExtEnv&&string(patExtEnv)=="1";std::ofstream patOut;if(patPath)patOut.open(patPath);assert(!patPath||patOut);long long patOptions=0,patStates=0,patMasks=0,patExtra=0,patNodes=0,patFallback=0;''')
    a='auto x=joint93::mark_caps(ms,mn,15-r,markSwitch);markTab[ci][{g,sh.a,sh.b}].combine(x);'
    s=once(s,a,a+'''
         if(patPath){
          auto y=patExt?joint93::exterior_pattern_caps(ms,mn,15-r,markSwitch,patJoint):joint93::pattern_caps(ms,mn,15-r,markSwitch,patJoint);
          y.write(patOut,c.code,g,sh.a,sh.b);patOptions++;for(auto const&v:y.masks){patStates+=!v.empty();patMasks+=v.size();}patExtra+=y.extraCalls;patNodes+=y.jointNodes;patFallback+=y.fallback;
         }
''')
    a=' cerr<<"STATS r="'
    s=once(s,a,''' if(patPath){patOut.close();assert(patOut&&patOptions>0);cerr<<"PATTERN TABLE code="<<markCode<<" options="<<patOptions<<" states="<<patStates<<" masks="<<patMasks<<" extraCalls="<<patExtra<<" jointNodes="<<patNodes<<" fallback="<<patFallback<<"\\n";}
'''+a)
    return s
def adapter(s):
    s=once(s,'from golden_mark_recovery_model_agent93 import add_mark_rows','from golden_mark_recovery_model_agent93 import add_mark_rows\nfrom golden_pattern_recovery_model_agent93 import add_pattern_rows')
    s=once(s,'    add_mark_rows(S,lin,r,q,e,orb,omega,shape_lam)','    add_mark_rows(S,lin,r,q,e,orb,omega,shape_lam)\n    add_pattern_rows(S,lin,r,q,e,orb,omega,shape_lam)')
    return s
if __name__=='__main__':
    if len(sys.argv)!=4 or sys.argv[1]not in ('lattice','adapter'):raise SystemExit(__doc__)
    Path(sys.argv[3]).write_text(globals()[sys.argv[1]](Path(sys.argv[2]).read_text()),encoding='utf-8')

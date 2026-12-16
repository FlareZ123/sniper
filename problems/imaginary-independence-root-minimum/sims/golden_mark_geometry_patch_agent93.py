#!/usr/bin/env python3
"""Add state-specific rectangle envelopes without changing old lattice rows."""
from pathlib import Path
import sys
from golden_mark_recovery_patch_agent93 import once
def lattice(s):
    s=once(s,'#include "golden_mark_recovery_agent93.hpp"','#include "golden_mark_geometry_agent93.hpp"')
    a='vector<map<ShapeKey,joint93::MarkCaps>> markTab(C.size());'
    s=once(s,a,a+'vector<map<ShapeKey,joint93::GeoCaps>> geoTab(C.size());const char* geoPath=getenv("AGENT93_MARK_GEOMETRY_TABLE");')
    a='auto x=joint93::mark_caps(ms,mn,15-r,markSwitch);markTab[ci][{g,sh.a,sh.b}].combine(x);'
    s=once(s,a,a+'\n         if(geoPath)geoTab[ci][{g,sh.a,sh.b}].combine(joint93::geometry_caps(ms,mn,15-r,markSwitch));')
    a=' cerr<<"STATS r="'
    s=once(s,a,''' if(geoPath){std::ofstream f(geoPath);assert(f);long long n=0,o=0,labels=0;for(int ci=0;ci<(int)C.size();ci++)if(C[ci].code==markCode){assert(geoTab[ci].size()==tab[ci].size());for(auto const&[key,v]:geoTab[ci]){auto [g,a,b]=key;v.write(f,C[ci].code,g,a,b);n++;o+=v.options;labels+=v.labels;}}assert(f&&n>0);cerr<<"GEOMETRY TABLE code="<<markCode<<" shapes="<<n<<" options="<<o<<" labels="<<labels<<"\\n";}
'''+a)
    return s
def adapter(s):
    s=once(s,'from golden_mark_recovery_model_agent93 import add_mark_rows','from golden_mark_recovery_model_agent93 import add_mark_rows\nfrom golden_mark_geometry_model_agent93 import add_geometry_rows')
    s=once(s,'    add_mark_rows(S,lin,r,q,e,orb,omega,shape_lam)','    add_mark_rows(S,lin,r,q,e,orb,omega,shape_lam)\n    add_geometry_rows(S,lin,r,q,e,orb,omega,shape_lam)')
    return s
if __name__=='__main__':
    if len(sys.argv)!=4 or sys.argv[1]not in ('lattice','adapter'):raise SystemExit('usage: script lattice|adapter old new')
    Path(sys.argv[3]).write_text(globals()[sys.argv[1]](Path(sys.argv[2]).read_text()),encoding='utf-8')

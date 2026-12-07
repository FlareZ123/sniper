#!/usr/bin/env python3
"""Add mark-table generation to the joint-profile lattice and rows to its adapter."""
from pathlib import Path
import sys

def once(s,a,b):
    if s.count(a)!=1: raise ValueError(f'expected one anchor: {a[:80]}')
    return s.replace(a,b)

def lattice(s):
    s='#include "golden_mark_recovery_agent93.hpp"\n#include <fstream>\n'+s
    a='vector<map<ShapeKey,Rec>>tab(C.size());'
    s=once(s,a,a+'vector<map<ShapeKey,joint93::MarkCaps>> markTab(C.size());const char* markPath=getenv("AGENT93_MARK_RECOVERY_TABLE");const char* codeEnv=getenv("AGENT93_MARK_RECOVERY_CODE");int markCode=codeEnv?atoi(codeEnv):-1;assert(!markPath||codeEnv);')
    s=once(s,'int hist[8][4][50]={};V totals(q+1),demand;','int hist[8][4][50]={};V totals(q+1),demand;vector<joint93::DemandSwitch> markSwitch;')
    s=once(s,'hist[u.s][dd][cc]++;totals[u.s]+=cc+dd;','hist[u.s][dd][cc]++;totals[u.s]+=cc+dd;markSwitch.push_back({u.T,dd});')
    a='        auto &v=tab[ci][{g,sh.a,sh.b}];'
    s=once(s,a,'''        if(markPath&&c.code==markCode){
         joint93::Solver ms(r,w,c.need,active,sh.Cq,sh.Ck,sh.loC,sh.loO,mn,mx,A,expected,actualSwitches,requiredMasks);
         auto x=joint93::mark_caps(ms,mn,15-r,markSwitch);markTab[ci][{g,sh.a,sh.b}].combine(x);
        }
'''+a)
    a=' cerr<<"STATS r="'
    s=once(s,a,''' if(markPath){std::ofstream f(markPath);assert(f);long long n=0,o=0,ct=0,cg=0,ref=0;for(int ci=0;ci<(int)C.size();ci++)if(C[ci].code==markCode){assert(markTab[ci].size()==tab[ci].size());for(auto const&[key,v]:markTab[ci]){auto [g,a,b]=key;v.write(f,C[ci].code,g,a,b);n++;o+=v.options;ct+=v.coverTests;cg+=v.coverGood;ref+=v.refined;}}assert(f&&n>0);cerr<<"MARK TABLE code="<<markCode<<" shapes="<<n<<" options="<<o<<" coverTests="<<ct<<" coverGood="<<cg<<" refinedSwitches="<<ref<<"\\n";}
'''+a)
    return s

def adapter(s):
    s=once(s,'from active_solver_agent17 import Active','from active_solver_agent17 import Active\nfrom golden_mark_recovery_model_agent93 import add_mark_rows')
    s=once(s,'lam=[];strongD=strongP=0','lam=[];shape_lam=[];strongD=strongP=0')
    s=once(s,'lam.append((g,(d,z,lo,hi,pp),p,x))','lam.append((g,(d,z,lo,hi,pp),p,x));shape_lam.append((g,a,b,x))')
    s=once(s,"    print('DENSE SHAPE COVER'","    add_mark_rows(S,lin,r,q,e,orb,omega,shape_lam)\n    print('DENSE SHAPE COVER'")
    return s

if __name__=='__main__':
    if len(sys.argv)!=4 or sys.argv[1]not in ('lattice','adapter'):raise SystemExit('usage: script lattice|adapter old new')
    Path(sys.argv[3]).write_text(globals()[sys.argv[1]](Path(sys.argv[2]).read_text()),encoding='utf-8')

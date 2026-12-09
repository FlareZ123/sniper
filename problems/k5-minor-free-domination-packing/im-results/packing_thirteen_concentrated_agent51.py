#!/usr/bin/env python3
"""Degree-concentrated extension of the conservative ordinary replay."""
from itertools import combinations_with_replacement
from packing_thirteen_low_charge_agent51 import s

s=s.replace("len(nb[v])<5","len(nb[v])<6")
s=s.replace("len(nb[a])<5 and len(nb[b])<5","len(nb[a])<6 and len(nb[b])<6")
old="kmax=q+q//2*t;assert kmax<=8 and t in (0,1)"
assert s.count(old)==1
s=s.replace(old,"kmax=q+(q//2 if t==1 else q+1 if t==2 else 0);assert kmax<=8 and t in (0,1,2)")
a=s.index("        for exc in (range(min(h,nz+1)) if t else [-1]):")
z=s.index("            for (ch,A,B,W,par,g,bmax,vkey),vals in dp.items():",a)
s=s[:a]+'''        from itertools import combinations_with_replacement
        for exc in combinations_with_replacement(range(h),t):
            tt=tuple(exc.count(i) for i in range(h))
            dp={(0,0,0,0,0,0,0,0):[(0,)*7]};off=0
            for i in range(nz,h):dp=merge(dp,comp_states(1,(),(tt[i],),q,epsilon,Qmax,usefaces),q,epsilon,Qmax,usefaces)
            for _,_,n,es in cs:
                ts=tt[off:off+n];off+=n
                if any(sum(v in e for e in es)>4+ts[v] for v in range(n)):dp={};break
                dp=merge(dp,comp_states(n,es,ts,q,epsilon,Qmax,usefaces),q,epsilon,Qmax,usefaces)
'''+s[z:]
ns={"__name__":"packing_thirteen_concentrated_derived"}
exec(compile(s,"concentrated-derived","exec"),ns)
EXPECTED={(8,7,0):(7,2860,0),(8,7,1):(21,2510,0),(9,7,0):(29,2620,0),
          (10,8,0):(37,2980,0),(10,8,1):(81,2480,0),(10,8,2):(1846,2130,0)}
if __name__=="__main__":
    for case,expected in EXPECTED.items():
        got=ns["run"](*case)
        assert got==expected,(case,got,expected)
    print("PASS: all concentrated low-charge cases")

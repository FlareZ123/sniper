#!/usr/bin/env python3
"""Reproduce the exact M=6,7 residual and signed-core census.
Requires rank3_boundary112.py from the previous archive, alongside this file.
"""
import pathlib
import rank3_boundary112 as b
ROOT=pathlib.Path(__file__).resolve().parent
EXPECTED={(6,0):87,(6,1):4688,(6,2):7398,(7,0):1,(7,1):407,(7,2):859}
CORE={(6,0):446,(6,1):446,(6,2):448,(7,0):463,(7,1):463,(7,2):463}
with (ROOT/'smallprofiles.txt').open('w') as f:
    for (M,u),expected in EXPECTED.items():
        P,t,c,res=b.census(M,u)
        assert len(res)==expected,(M,u,len(res))
        for A,T,Q in res: print(M,u,*A,*T,*Q,file=f)
        A=tuple(M+x for x in b.OFFSETS[u]);cnt=eq=0
        for t,m in [(2,0),(3,1)]:
            for es,de in b.cores(A,t,m):
                p,r=b.paths(b.graph(A,es,de));cnt+=1
                star=de is None and es==(((0,1),(1,2)),(),())
                if star: assert p==P and r==0;eq+=1
                else: assert p>P,(M,u,es,de,p,P)
        assert cnt==CORE[M,u] and eq==1
        print('profiles/cores',M,u,len(res),cnt,flush=True)

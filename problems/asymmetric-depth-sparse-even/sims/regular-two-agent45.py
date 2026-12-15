#!/usr/bin/env python3
"""Supplementary exact check of the cycle partition filter for regular n=18."""
import importlib.util
from pathlib import Path
from collections import Counter
import sys
spec=importlib.util.spec_from_file_location('odd',Path(__file__).with_name('odd-core-agent45.py'))
O=importlib.util.module_from_spec(spec);spec.loader.exec_module(O);P=O.P;Q=O.Q

def cycle(k):
    Z=[[0]*k for _ in range(k)]
    for i in range(k):
        j=(i+1)%k;Z[i][j]+=1;Z[j][i]+=1
    return ((0,)*k,tuple(Z[i][j] for i in range(k) for j in range(i+1,k)))

def check(n):
    stats=Counter();s=[]
    for pp in Q.parts(n,2):
        stats['partitions']+=1;gs=tuple(cycle(k) for k in pp)
        if not O.support_bound(gs,n):stats['support_bound']+=1;continue
        Z=[];l=0
        for g in gs:
            A=P.matrix(g);k=len(A);Z=[row+[0]*k for row in Z]+[[0]*l+row for row in A];l+=k
        assert l==n and all(sum(r)==2 for r in Z)
        if not Q.check_z(n,Z,stats,False):continue
        if not all(O.internal_compatible(g) for g in set(gs)):stats['internal_commutation']+=1;continue
        if not all(O.external_compatible(g,h) for i,g in enumerate(gs) for h in gs[i+1:]):stats['external_commutation']+=1;continue
        s.append(pp)
    print(n,dict(stats),'survivors',len(s));print(s)

if __name__=='__main__':check(int(sys.argv[1]) if len(sys.argv)>1 else 18)

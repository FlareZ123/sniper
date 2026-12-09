#!/usr/bin/env python3
"""Independent n-ary evaluator of the eleven same-shading non-D-finite forms.

Each mask has explicit first/last/sum window and cross-toll formulas from
maximal direct/skew decomposition, rather than the binary first-cut DP.
"""
from collections import Counter
from functools import lru_cache
from itertools import product
import argparse
from mesh_dp import dp
MASKS=(0,2,5,16,21,40,42,97,170,325,341)

@lru_cache(None)
def compositions(n):
    if n==0:return ((),)
    return tuple((i,)+r for i in range(1,n+1) for r in compositions(n-i))

def combine(m,e,ns,states):
    us,vs,ks=zip(*states);r=len(ns);n=sum(ns)
    if e==0:
        cross=sum(us[i]*vs[j] for i in range(r) for j in range(i+1,r))
        if m==0:return n,n,sum(ks)+cross
        if m==2:return sum(us),n,sum(ks)+cross
        if m==5:return us[0],n,ks[0]+us[0]*sum(ns[1:])
        if m==16:return us[-1],vs[0],sum(ks)+sum(us[i]*vs[i+1] for i in range(r-1))
        if m==21:return 0,vs[0],ks[0]+us[0]*vs[1]
        if m in (40,42,170):return sum(us),sum(vs),sum(ks)+cross
        if m==97:return us[0],sum(vs),ks[0]+us[0]*sum(vs[1:])
        if m==325:return us[0],vs[-1],us[0]*vs[-1]
        if m==341:return 0,0,(us[0]*vs[1] if r==2 else 0)
    else:
        if m==0:return n,n,sum(ks)
        if m==2:return us[0],n,sum(ks)
        if m==5:return sum(us),n,ks[0]
        if m==16:return sum(us),sum(vs),sum(ks)
        if m==21:return sum(us),sum(vs),ks[0]
        if m==40:return us[-1],vs[0],sum(ks)
        if m==42:return 0,vs[0],sum(ks)
        if m==97:return sum(us),vs[0],ks[-1]
        if m==170:return 0,0,sum(ks)
        if m in (325,341):return sum(us),sum(vs),0
    raise ValueError(m)

def nary(m,N):
    roots=[[Counter() for n in range(N+1)] for e in range(2)]
    leaf=Counter({(1,1,0):1})
    hist=[Counter() for n in range(N+1)]
    if N:hist[1][0]=1
    for n in range(2,N+1):
        for e in (0,1):
            out=roots[e][n]
            for ns in compositions(n):
                if len(ns)<2:continue
                hs=[leaf if j==1 else roots[1-e][j] for j in ns]
                for tup in product(*(h.items() for h in hs)):
                    states,counts=zip(*tup);mult=1
                    for a in counts:mult*=a
                    out[combine(m,e,ns,states)]+=mult
        for h in roots[0][n],roots[1][n]:
            for (_,_,k),c in h.items():hist[n][k]+=c
    return hist

def check(N):
    for m in MASKS:
        assert nary(m,N)==dp(m,0,N),(m,N)
    print(len(MASKS)*N,'exact n-ary distribution comparisons through n=',N)

if __name__=='__main__':
 p=argparse.ArgumentParser(description=__doc__);p.add_argument('--check',type=int,default=10);a=p.parse_args();check(a.check)

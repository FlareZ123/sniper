#!/usr/bin/env python3
"""Independent literal-column diagnostics for the analytic two-X square split.
Standard library only. The proof is uniform, not an extrapolation from tests.
"""
from collections import defaultdict
from itertools import product
import argparse

EDGES=((0,1),(1,2),(2,3),(3,0))  # x,a,b,y

def coefficient_polynomial(r):
    F=defaultdict(int)
    for i in range(1,r+1):
        F[i,1,r+1-i,0]+=1
        F[i,0,r+1-i,1]+=1
    for i in range(r+1): F[i,1,r-i,1]-=1
    for i in range(2,r+1): F[i,0,r+2-i,0]-=1
    return {e:c for e,c in F.items() if c}

def restrict(F,i,j):
    out=defaultdict(int)
    for e,c in F.items():
        a=list(e);a[i]+=a[j];a[j]=0;out[tuple(a)]+=c
    return {e:c for e,c in out.items() if c}

def divided_difference(F,t):
    out={}
    for e,c in F.items():
        if e[t]:
            d=list(e);d[t]-=1;out[tuple(d)]=c
    return out

def check(r):
    F=coefficient_polynomial(r)
    assert all(max(e)<=r and sum(e)==r+2 for e in F)
    for (i,j),(k,l) in zip(EDGES,((2,3),(0,3),(0,1),(2,1))):
        a=[0]*4;a[i]=r+1;a[k]+=1
        b=[0]*4;b[i]=r+1;b[l]+=1
        assert restrict(F,i,j)=={tuple(a):1,tuple(b):-1}
    Gx=divided_difference(F,0);Gy=divided_difference(F,3)
    maps={(1,1):F,(1,0):Gy,(0,1):Gx,(0,0):{}}
    def f(mode,exps):
        return (1 if mode==(1,1) else r)*maps[mode].get(tuple(r-e for e in exps),0)
    n=0
    for mode in product((0,1),repeat=2):
        birth=sum(mode)
        for exps in product(range(r+1),repeat=4):
            if sum(exps)!=2*r-1-birth:continue
            for i,j in EDGES:
                total=0
                for k in range(r+2):
                    e=list(exps);e[i]+=k;e[j]+=r+1-k
                    m=list(mode);coeff=1
                    for t,z in enumerate(e):
                        if z<=r:continue
                        idx={0:0,3:1}.get(t)
                        if z==r+1 and idx is not None and m[idx]==0:
                            m[idx]=1;e[t]=r;coeff*=r
                        else:
                            coeff=0;break
                    if coeff:total+=coeff*f(tuple(m),e)
                assert total%(r*r)==0,(r,mode,exps,i,j,total)
                n+=1
    assert sum(f((1,1),(r-1,i,r-1-i,r)) for i in range(r))==1
    print('r',r,'literal edge columns',n,'coefficient map PASS')

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--max-r',type=int,default=14);args=ap.parse_args()
    for r in range(2,args.max_r+1):check(r)

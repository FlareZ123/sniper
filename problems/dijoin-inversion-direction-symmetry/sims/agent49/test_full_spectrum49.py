#!/usr/bin/env python3
"""Literal simultaneous-border diagnostic and exact primary-count comparisons."""
from itertools import product
from random import Random
from test_pencil_descent49 import pencil_nullity, mul

def reps(e,mod):
    for x in range(2,1<<e):
        orbit=[x];y=mul(x,x,e,mod)
        while y!=x:
            orbit.append(y);y=mul(y,y,e,mod)
        if len(orbit)==e and x==min(orbit):yield x

ROOTS=[(e,mod,x) for e,mod in ((2,7),(3,11),(4,19)) for x in reps(e,mod)]

def border(h,v,u,eps):
    n=len(h)
    return [row|(((u>>i)&1)<<n) for i,row in enumerate(h)]+[(u^v)|(eps<<n)]

def check(h,v):
    n=len(h);a=pencil_nullity(h,2,7,0)
    old=[(e,mod,x,pencil_nullity(h,e,mod,x)) for e,mod,x in ROOTS]
    # At invertible roots rank-one bordering can introduce at most one nullity
    # automatically; still enforce no introduced quadratic root.
    active=[(e,mod,x,k) for e,mod,x,k in old if k or e==2]
    for u in range(1<<n):
        for eps in (0,1):
            H=border(h,v,u,eps);ap=pencil_nullity(H,2,7,0)
            if not max(0,a-1)<=ap<=max(1,a):continue
            if all(pencil_nullity(H,e,mod,x)==max(0,k-1) for e,mod,x,k in active):
                assert all(pencil_nullity(H,e,mod,x)<=max(1,k-1) for e,mod,x,k in old if e!=2)
                return
    raise AssertionError((h,v,old))

def main():
    rng=Random(494949);count=0
    for n in range(4):
        for h in product(range(1<<n),repeat=n):
            for v in range(1<<n):check(h,v);count+=1
    for n in range(4,11):
        for _ in range(150):
            h=[rng.randrange(1<<n) for i in range(n)]
            check(h,rng.randrange(1<<n));count+=1
    print('PASS simultaneous borders:',count,'literal matrices and polar columns; F4/F8/F16 roots',flush=True)
    import sys
    from pathlib import Path
    sys.path.insert(0,str(Path(__file__).resolve().parent.parent/'agent132'))
    import spectral132 as old
    import spectral_full49 as new
    strict=0;count=0
    for n in range(1,15):
        for a in range(n+1):
            for k in range(min(3,n-a)+1):
                for p in (1,2):
                    v=new.invbound(n,a,k,p);w=old.invbound(n,a,k)
                    assert 0<=v<=w,(n,a,k,p,v,w)
                    strict+=v<w;count+=1
    for n in range(3,10):
        for a,k in ((0,0),(1,0),(1,1),(2,0),(0,2)):
            for p in (1,2):
                for cap in (0,1,2):
                    v=new.restrict(n,a,k,cap,p);w=old.restrict_new(n,a,k,cap)
                    assert 0<=v<=w,(n,a,k,p,cap,v,w)
                    strict+=v<w;count+=1
    print('PASS full-spectrum integer caps:',count,'comparisons,',strict,'strict improvements',flush=True)
if __name__=='__main__':main()

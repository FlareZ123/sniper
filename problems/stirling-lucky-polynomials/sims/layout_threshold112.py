#!/usr/bin/env python3
"""Check the two-internal recurrence and universal quadratic scalar split.
Finite tests are diagnostic, not hypotheses of the unbounded proofs.
"""
from itertools import product
from math import comb, factorial as f, prod
from random import Random
import argparse
from two_internal112 import normal, layouts
from unit_witness112 import carries

def bound(E,m):
    if m == 0: return 1
    if m == 1: return 1 if E == 0 else 2
    L=E+m
    h=comb(L-1,m-1)+comb(L-2,m-2)
    if m>=3: h-=comb(L-3,m-3)
    elif E==0: h-=1
    return min(f(m)*h, f(L)//f(E), m*L**(m-1))

def check_layouts(nmax):
    nw=better=0
    for n in range(1,nmax+1):
        for c in product(range(3),repeat=n):
            E=max(0,carries(list(c))[n-1]-1)
            for w,k in layouts(normal(c)).items():
                L=len(w);m=L-E
                assert m>=0
                b=bound(E,m)
                assert k<=b,(c,w,k,b,E,m)
                old=min(f(L)//f(E),2*f(m)*comb(L-1,m-1)) if m else 1
                nw+=1; better+=b<old
        normal.cache_clear();layouts.cache_clear()
        print('layouts',n,nw,better,flush=True)
    return nw,better

def scalar(B,a,u,v,T,e,K):
    s=B+a+u+v+1;t=T-v;r=a+u+v
    h=(2*t+r-e+1)//2
    L=B+u+K
    if not (s>=4 and T>=12*s*s and 2<=e<=2*B+u+v-a and L>e):return False
    z=t-B+a;o=T-K;k=min(z,o);d=h-k
    assert k>=0 and d>=1
    if K<=6*s:
        assert bound(e-1,L-e+1)<=prod(range(k+1,h+1)),(B,a,u,v,T,e,K)
    elif T>h:
        Q=T//2+B+v
        assert min(Q,T-Q)>=6*s
        assert (2*s*T)**B*T**(T-h)<=comb(T,6*s),(B,a,u,v,T,e,K)
    return True

def check_scalars():
    rng=Random(1120418); count=0
    for _ in range(30000):
        s=rng.randint(4,40)
        cuts=sorted([0,s-1]+[rng.randint(0,s-1) for _ in range(3)])
        B,a,u,v=[cuts[i+1]-cuts[i] for i in range(4)]
        e=rng.randint(2,max(2,2*B+u+v-a))
        T=12*s*s+rng.randint(0,20*s*s)
        K=rng.choice([rng.randint(0,6*s),rng.randint(6*s,T),rng.randint(T-6*s,T)])
        count+=scalar(B,a,u,v,T,e,K)
    return count

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--n',type=int,default=8)
    a=p.parse_args();print('PASS',check_layouts(a.n),check_scalars())

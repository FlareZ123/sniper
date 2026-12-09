#!/usr/bin/env python3
"""Rank-two exceptional convolution coefficient ranks."""
import math
from itertools import product
import numpy as np
from dual_modular_chart74 import rank_mod
from ranktwo74 import F9
import dual_modular_chart74 as chart

def comps(n,k):
    if k==1:
        yield (n,);return
    for a in range(n+1):
        for b in comps(n-a,k-1):yield (a,)+b

def tri_coeffs(p):
    m=p-1;P={}
    for a,b,c,d in comps(m,4):
        ex=(a,b,c,d,a+b,c+d,a+c,b+d)
        P[ex]=math.factorial(m)//math.prod(math.factorial(k) for k in (a,b,c,d))%p
    return P

def tri_rank(p):
    m=p-1;P=tri_coeffs(p); ans=0
    for a,b,c in product(range(m+1),repeat=3):
        u=[x+y+z for x in comps(a,4) for y in comps(b,2) for z in comps(c,2)]
        v=[x+y+z for x in comps(m-a,4) for y in comps(m-b,2) for z in comps(m-c,2)]
        M=np.zeros((len(u),len(v)),dtype=np.int64)
        for i,x in enumerate(u):
            for j,y in enumerate(v):
                xy=tuple(s+t for s,t in zip(x,y))
                if xy in P:M[i,j]=P[xy]*math.prod(math.comb(s+t,s) for s,t in zip(x,y))%p
        d=rank_mod(M,p)
        L=lambda x,y:1+min(x+y,2*m-x-y)
        assert d==L(a,b)*L(a,c),(p,a,b,c,d)
        ans+=d
    assert ans==p*(27*p**4+25*p**2+8)//60
    return ans

def literal_ell(p,f):
    q=p**f;F,ls,R=chart.graph(q,2,'O',2);A=R+R.T
    b=rank_mod((A@A).toarray()%p,p);want=1+((2*p**3+p)//3)**f
    assert b==want,(q,b,want);print('PASS elliptic',q,b,flush=True)

def literal_herm(p,e):
    q=p**(2*e);old=chart.Field
    if q==9:chart.Field=F9
    try:F,ls,R=chart.graph(q,2,'H',1)
    finally:chart.Field=old
    A=R+R.T
    if q==4:
        b=rank_mod((A@A).toarray()%p,p);want=1+tri_rank(p)**e
        assert b==want;print('PASS Hermitian',q,b,flush=True)
    else:
        top=np.flatnonzero(ls==2); rng=np.random.default_rng(74)
        idx=np.sort(rng.choice(top,size=1600,replace=False))
        B=(A[idx,:]@A[:,idx]).toarray()%p
        K=(B-1)%p;want=tri_rank(p)**e;b=rank_mod(K,p)
        assert b==want,(b,want);print('PASS sampled Hermitian correction',q,len(idx),b,flush=True)

if __name__=='__main__':
    for p in (2,3,5):print('trilinear rank',p,tri_rank(p),flush=True)
    for p,f in ((2,1),(2,2),(3,1)):literal_ell(p,f)
    for p,e in ((2,1),(3,1)):literal_herm(p,e)

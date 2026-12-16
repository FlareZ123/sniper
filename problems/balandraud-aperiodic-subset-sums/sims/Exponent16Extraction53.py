#!/usr/bin/env python3
"""Exact structural closure of all but eight Exponent16Orbit53 profiles.
Dependencies: A11 quotient saturation, corrected A87 rigidity, BGGH Thm 1.2.
The manuscript proves all extraction and relative zero-count inequalities.
"""
from Exponent16Orbit53 import F,cap,run_capacity
from math import isqrt
from collections import Counter
from itertools import product
from functools import lru_cache


def layers(c,L):
    n,s=divmod(c,L)
    return 1+(L-s)*(F(n)-1)+s*(F(n+1)-1)


def extraction(x,cost,r):
    """True when a full coset of an order-2^r subgroup of G[2]
    extracted from at most cost labels forces a contradiction."""
    a,b,c,d,m,M,f,p=x[:8]
    h=1<<d;e=1<<f[0]
    if cost>m:return False
    factors=[4]*a+[3]*(b-a)+[2]*(c-b)+[1]*(d-c)
    for j in range(r,M.bit_length()-1):
        N=1<<j;q=M//N
        s=0;k=0
        while s<j:s+=factors[k];k+=1
        # |P intersect G[2]| >= kn; k is the min rank for order N.
        kn=1<<max(r,k,j-(M//h).bit_length()+1)
        L=min(N,e*(N//kn))
        maxa=min(cap(M,m,q.bit_length()-1),e*(N//kn-1))
        for a0 in range(maxa+1):
            c0=max(0,m-cost-a0)
            z=max(layers(c0,L),c0+1)
            if z>=q:continue
            B=max(F(a0),N-N//kn)
            if N*z+(q-z)*B>=min(F(m),M):continue
            return False
    return True


@lru_cache(None)
def noextra_dp(e,c,f1,L,vmax):
    """Upper bound on labels without two disjoint pairs over the same
    involution x of G/K whose lifted double is outside E.
    Partition G/K by its 2-torsion cosets. The subspace of involutions
    whose lifted double is in E has dimension f1.
    """
    h=1<<c;H=1<<f1;dirs=tuple(range(H,h))
    bound=(e-1)*vmax
    opts=[{},{}]
    for n in product(range(e+1),repeat=h):
        bits=0;ok=True
        for i,t in enumerate(dirs):
            v=sum(min(n[j],n[j^t]) for j in range(h) if j<(j^t))
            if v>1:ok=False;break
            bits|=v<<i
        if not ok:continue
        q=sum(n);v=sum(x*(e-x) for x in n)
        if v>bound:continue
        key=(bits,v)
        opts[0][key]=max(q,opts[0].get(key,-1))
        if n[0]==0:opts[1][key]=max(q,opts[1].get(key,-1))
    dp=opts[1]
    for _ in range(L-1):
        nd={}
        for (b,v),q in dp.items():
            for (B,V),Q in opts[0].items():
                if b&B or v+V>bound:continue
                key=(b|B,v+V);nd[key]=max(q+Q,nd.get(key,-1))
        dp=nd
    return max(dp.values(),default=0)


def structural(survivors):
    cnt=Counter();bad=[]
    for x in survivors:
        a,b,c,d,m,M,f,p=x[:8];r=f[0];e=1<<r;Q=M//(1<<d);H=1<<f[1];QK=1<<c
        if r==0:
            if m>Q//QK+QK-1:
                assert extraction(x,4,1)
                cnt['collision-free short']+=1
            else:
                ell=next(i for i in range(2,m//2+1) if i*(i-1)//2+3>Q)
                assert extraction(x,ell,1)
                cnt['collision-free antisymmetric']+=1
            continue
        vmax=m-2*p
        if m>noextra_dp(e,c,f[1],Q//QK,vmax):
            assert p>4+2*(r-1)
            if extraction(x,4+2*r,r+1):
                cnt['paired extraction']+=1;continue
        j=max(i for i in range(4) if f[i]>f[i+1])
        D0=d+2*c+4*b+8*a-(1<<j)
        dq=d-(j==0)
        # Every zero-sum subset of doubled signed pair labels gives a
        # distinct involution of G/<t>. Boolean polynomial support bound.
        if 2*p>D0+dq:
            cnt['relative zero-count']+=1;continue
        bad.append(x[:8])
    print('structural exclusions',cnt,flush=True)
    print('remaining',len(bad),flush=True)
    assert sum(cnt.values())+len(bad)==len(survivors)==136
    assert cnt['collision-free short']+cnt['collision-free antisymmetric']==72
    assert len(bad)==8
    for x in bad:print(*x)
    return bad

if __name__=='__main__':structural(run_capacity())

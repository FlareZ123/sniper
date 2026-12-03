#!/usr/bin/env python3
"""Exact checks for the improved lower-digit-only construction."""
from functools import reduce
from random import Random
import math
from verify import weight, sumset_mask

def radices(ell,d):
    g=(1-d)%(ell+1)
    assert d>=2*g
    rs=[2]*(d-2*g)+[4]*g
    D=sum(b-1 for b in rs)
    assert (D-1)%(ell+1)==0
    return rs,(D-1)//(ell+1)

def params(ell,n):
    # Any fixed rational exponent in (0,1) works for arithmetic tests.
    # Use d=floor(3/4*floor(log2(n))) without floating point.
    d=3*(n.bit_length()-1)//4
    H=1<<d
    R=n//2+ell if n%2==0 else (n+ell-1)//2
    qmax=(R-ell*(ell+1)*H)//(ell*H)
    q0=(R*pow(ell*H,-1,ell+1))%(ell+1)
    q=qmax-(qmax-q0)%(ell+1)
    c=(R-ell*q*H)//(ell+1)
    assert q>=2 and ell*H<=c<2*ell*H
    assert n==2*ell*q*H+2*(ell+1)*c+(-ell+1 if n%2 else -2*ell)
    rs,t=radices(ell,d)
    return d,q,c

def construct(ell,d,q,c,odd):
    H=1<<d; P=q*H-1; M=P+c
    assert c>=ell*H and q>=2
    rs,t=radices(ell,d)
    T0={x for x in range(H) if weight(x,rs)<=t}
    T={j*H+x for j in range(q) for x in T0}
    X=set(range(c))|{M-x for x in T}
    n=2*ell*M+2*c+(ell+1 if odd else 0)
    if odd:
        S={2*x+1 for x in X}; S|={(-x)%n for x in S}
    else:
        S={(n//2+x)%n for x in X}|{(n//2-x)%n for x in X}
    assert 0 not in S and len(S)==2*(c+len(T))-(not odd) and S=={(-x)%n for x in S}
    return n,S,T

def check(ell,d,q,c,odd):
    n,S,T=construct(ell,d,q,c,odd)
    mask=1
    for _ in range(ell): mask=sumset_mask(mask,S,n)
    smask=sum(1<<s for s in S)
    assert mask^smask==(1<<n)-1 and not (mask&smask),(ell,d,q,c,odd)
    return n,len(S)

def main():
    count=0; positions=0
    for ell in (4,6,8,10):
        for d in range(1,11):
            if d<2*((1-d)%(ell+1)): continue
            rs,t=radices(ell,d); H=1<<d
            T0={x for x in range(H) if weight(x,rs)<=t}
            for q in (2,3,7,19):
                T={j*H+x for j in range(q) for x in T0}
                P=q*H-1; mask=1; clip=(1<<(P+1))-1
                for _ in range(ell): mask=reduce(int.__or__,(mask<<x for x in T),0)&clip
                for x in range(P+1):
                    assert ((mask>>(P-x))&1)==(x not in T)
                count+=1; positions+=P+1
    print('PASS lower-digit reflection',count,'instances',positions,'positions',flush=True)
    cs=[]
    for ell,d,q in [(4,1,7),(4,5,11),(4,6,17),(4,7,19),(6,1,13),(6,7,13),(8,1,17),(8,8,7)]:
        if d<2*((1-d)%(ell+1)): continue
        for odd in (False,True):
            n,k=check(ell,d,q,ell*(1<<d),odd)
            cs.append((ell,d,q,odd,n,k))
            print('PASS cyclic',cs[-1],flush=True)
    print('PASS cyclic total',len(cs),'orders',sum(x[4] for x in cs),'residues',flush=True)
    rng=Random(20261203); count=0
    for ell in (4,6,8,10,20,30,50):
        for bits in (100,200,1000):
            for _ in range(100):
                n=(1<<(bits-1))|rng.getrandbits(bits-1)
                params(ell,n); count+=1
    print('PASS arbitrary-order parameters',count,flush=True)

if __name__=='__main__': main()

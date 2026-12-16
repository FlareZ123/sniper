#!/usr/bin/env python3
"""Exact integer paired-switch diagnostics. Not the asymptotic existence proof."""
from collections import Counter
from itertools import product

def row(n,a,d):
    assert 1<=a<=d and d>1 and a<=n
    pts=tuple(range(a,n+1,d))
    assert a-d<=0 and pts[-1]+d>n
    return pts

def tab(n,d0,a,J,h,phi=None,reflect=False):
    if phi is None: phi={i:i for i in J}
    out=[[],[]]
    for bits in product((0,1),repeat=len(J)):
        d=d0+sum(h[i]*s for i,s in zip(J,bits)); aa=a-sum(phi[i]*h[i]*s for i,s in zip(J,bits))
        pts=row(n,aa,d)
        if reflect: pts=tuple(n+1-p for p in reversed(pts))
        assert pts==row(n,pts[0],d)
        out[sum(bits)%2].append((d,pts))
    return out

def counts(state):
    p=Counter(x for d,C in state for x in C); m=Counter(d for d,C in state)
    assert max(p.values(),default=0)<=1 and max(m.values(),default=0)<=1
    return p,m

def check(k,r,j0,endpoint=0):
    B=2*k+9;M=100*(k+1)**2*B**k;n=(2*k+1)*M;d0=2*M
    if endpoint:
        J=list(range(k));h={i:B**l for l,i in enumerate(J)}
        x=n; a=x-k*d0
        # At x=n every positive displacement crosses the endpoint.
        if endpoint<0:x=n+1-x
    else:
        J=[j for j in range(r) if j!=j0]
        if r==k:J.append(k)
        assert len(J)==k and j0 not in J
        h={i:(1 if i>j0 else -1)*B**l for l,i in enumerate(J)}
        a=(3*M//2 if r==k else M//2);x=a+j0*d0
    P=tab(n,d0,a,J,h,reflect=endpoint<0)
    phi={i:l for l,i in enumerate(reversed(J))}
    N=tab(n,d0,7*M//4,J,h,phi)
    pE,mE=counts(P[0]);pO,mO=counts(P[1]);nE,nmE=counts(N[0]);nO,nmO=counts(N[1]);assert nE==nO and mE==nmE and mO==nmO
    assert not(set(pE|pO)&set(nE))
    aP,aM=counts(P[0]+N[1]);bP,bM=counts(P[1]+N[0]);assert aM==bM and len(aM)==2**k
    dif=aP.copy();dif.subtract(bP);dif={i:z for i,z in dif.items() if z}
    assert dif.get(x)==1
    if endpoint:assert dif=={x:1}
    else:
        expect={}
        for bits in product((0,1),repeat=k):
            z=x+sum((j0-i)*h[i]*s for i,s in zip(J,bits));assert z not in expect
            expect[z]=(-1)**sum(bits)
            if any(bits):assert z<x
        assert dif==expect
    for d,pts in P[0]+P[1]+N[0]+N[1]:assert k<=len(pts)<=k+1 and (k+1)*d>n>k*d
    return len(P[0]+P[1]+N[0]+N[1]),len(aP)+len(bP)

if __name__=='__main__':
    tests=rows=hits=0
    for k in range(1,10):
        for r in (k,k+1):
            for j in range(r):
                R,H=check(k,r,j);tests+=1;rows+=R;hits+=H
        for side in (-1,1):
            R,H=check(k,k,k,side);tests+=1;rows+=R;hits+=H
    print('PASS',tests,'literal configurations;',rows,'full rows;',hits,'state point incidences')

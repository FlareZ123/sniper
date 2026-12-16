#!/usr/bin/env python3
"""Exact increasing-concave-order upper bound for conductance of the
high-reduced self-dual diamond model. All stored values are integer/Q.
No floating-point calculation is used in the verdict.
"""
from math import comb
import argparse

def compress_equal(z, M):
    z.sort()
    assert len(z) == M*M
    return [(sum(z[j:j+M])+M-1)//M for j in range(0,len(z),M)]

def pair(x,y,M,parallel):
    if parallel:
        z = [a+b for a in x for b in y]
    else:
        z = [(a*b+a+b-1)//(a+b) for a in x for b in y]
    return compress_equal(z,M)

def mix(items,M,P):
    assert sum(w for w,x in items)==P
    z=sorted((a,w) for w,x in items for a in x if w)
    out=[]; s=0; cnt=0
    for a,w in z:
        while w:
            take=min(w,P-cnt)
            s+=a*take; cnt+=take; w-=take
            if cnt==P:
                out.append((s+P-1)//P); s=cnt=0
    assert len(out)==M and cnt==0 and s==0
    return out

def step(x,l,M):
    series=[None,x]
    for k in range(2,l+1):
        series.append(pair(series[-1],x,M,False))
    branch=mix([(comb(l,k),series[k]) for k in range(1,l+1)],M,2**l-1)
    h1=pair(branch,branch,M,True)
    par=x
    for k in range(2,l+1): par=pair(par,x,M,True)
    h2both=pair(par,par,M,False)
    return mix([((2**l-1)**2,h1),(2*(2**l-1),par),(1,h2both)],M,2**(2*l))

def run(l,M,nmax,bits):
    Q=1<<bits; x=[Q]*M
    for n in range(1,nmax+1):
        x=step(x,l,M); s=sum(x)
        print(l,M,n,s,'/',M*Q)
        if s<M*Q:
            print('CERTIFIED',l,M,n,s,M*Q)
            return n,s
    return None

if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--l',type=int,default=5)
    p.add_argument('--bins',type=int,default=16)
    p.add_argument('--depth',type=int,default=19)
    p.add_argument('--bits',type=int,default=40)
    a=p.parse_args()
    res=run(a.l,a.bins,a.depth,a.bits)
    if a.l==5 and a.bins==16 and a.depth>=19 and a.bits==40:
        assert res==(19,17279123742979)
    if a.l==5 and a.bins==128 and a.depth>=11 and a.bits==40:
        assert res==(11,138216193468342)
    if res is None:
        raise SystemExit('No strict certificate at this parameter/depth')

#!/usr/bin/env python3
"""Exact replay of the three-distance radial-band embedding.
All host input labels are doubled integers. No floating arithmetic.
"""
from math import gcd


def fold_cycle(i, q, axis):
    u=(i-axis)%(2*q)
    if u==0:return 0
    if u==q:return 2*q-1
    if u<q:return 2*u-1
    return 2*(2*q-u)


def band_phi(x2,p,N):
    assert 0<p<N and gcd(p,N)==1
    if 2*p>N:x2=N-x2;p=N-p
    q=N-p
    assert p<q
    t2=x2-p
    eta=t2%2
    inv=pow(p,-1,q)
    axis=-inv if eta else 0
    r=(abs(t2)-eta)//2
    k,j=divmod(r,q)
    i=2*inv*j-k-int(t2<=0)
    return fold_cycle(i,q,axis),k


def ap_label(x2):
    t2=x2-1
    if t2%2==0:
        t=t2//2
        return 2*t-1 if t>0 else -2*t
    r=(abs(t2)-1)//2
    return 2*r+int(t2<0)


def diagnostic(nmax=65,span=16):
    cases=vertices=checks=0
    for N in range(2,nmax+1):
        for p in range(1,N):
            if gcd(p,N)!=1:continue
            for half in (0,1):
                f=(lambda x:(ap_label(x),0)) if N==2 else (lambda x:band_phi(x,p,N))
                vals=range(-2*N*span+half,2*N*span+half,2)
                assert len(set(map(f,vals)))==len(vals),(N,p,half,'injectivity')
                cases+=1;vertices+=len(vals)
                for x2 in vals:
                    x,k=f(x2)
                    for a in (0,p,N):
                        y2=2*a-x2
                        if y2==x2:continue
                        y,l=f(y2)
                        if N==2:assert abs(x-y) in (1,2,3),(x2,y2,x,y)
                        else:assert (abs(x-y),abs(k-l)) in ((1,0),(2,0),(0,1)),(N,p,half,x2,y2,(x,k),(y,l))
                        checks+=1
    print(f'PASS {cases} residue hosts; {vertices} vertex images; {checks} oriented nonloop edge checks')


if __name__=='__main__':diagnostic()

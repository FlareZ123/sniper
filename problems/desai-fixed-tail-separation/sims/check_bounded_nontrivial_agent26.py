#!/usr/bin/env python3
"""Exact endpoint and sparse-interior moment checks for bounded nontrivial count."""
from fractions import Fraction as F
from math import comb
from random import Random
from check_involution_rationality_agent26 import beta_poly, mul, integrate


def shifted(p,m): return {j+m:c for j,c in p.items()}


def baseline_coeffs(tail,m):
    p=shifted(beta_poly(tail),m)
    q={}
    for j,c in p.items():
        for i in range(j+1):
            q[i]=q.get(i,0)+c*comb(j,i)*2**i*(-1)**(j-i)
    return q


def endpoint(tail,N,m):
    return 2*sum(c/F(N+i+1) for i,c in baseline_coeffs(tail,m).items())


def direct_half(mu,m):
    return sum(c/F(i+m+1) for i,c in beta_poly(mu).items())


def endpoint_poly(tail,N,r):
    s=(-1)**(N+r)
    q={j:F(comb(N,j)*(1+s*(-1)**j),2**N) for j in range(N+1)}
    return mul(beta_poly(tail),q)


def interior(L):
    z={0:1}
    for l in L:
        q=z.copy()
        for d,c in z.items(): q[d+l]=q.get(d+l,0)-(-1)**l*c
        z={d:c for d,c in q.items() if c}
    del z[0];del z[sum(L)]
    return z


if __name__=='__main__':
    rng=Random(26122026)
    count=0; detected=0; slopes=0
    for _ in range(500):
        tail=tuple(rng.randrange(2,9) for _ in range(rng.randrange(5)))
        L=tuple(rng.randrange(3,25) for _ in range(rng.randrange(1,6)))
        r,N=len(L),sum(L)
        mu=tail+L
        eps=sum(l%2==0 for l in mu)%2
        B=endpoint_poly(tail,N,r)
        h=interior(L)
        assert bool(h)==(r>=2)
        if r>=2:
            l=min(L)
            assert h[l]==-(-1)**l*L.count(l)
            assert len(h)<=2**r-2
        diffs=[]
        for m in range(eps,eps+2*max(1,len(h)),2):
            a=endpoint(tail,N,m)
            assert a==sum(c/F(d+m+1) for d,c in B.items())
            diff=direct_half(mu,m)-a
            diffs.append(diff)
            count+=1
        if r>=2:
            assert any(diffs),(tail,L)
            detected+=1
        else:
            assert not any(diffs)
        m=eps
        cs=baseline_coeffs(tail,m)
        assert sum(cs.values())==1
        u,v=F(rng.randrange(1,5),5),F(rng.randrange(-4,8),5)
        # Coefficients of 1/n and 1/n^2 in R_m(u*n+v).
        j1=2/u
        j2=-2*sum(c*(v+i+1) for i,c in cs.items())/u**2
        c2=-2*sum(c*(i+1) for i,c in cs.items())
        assert 2/j1==u and (c2-j2*u*u)/2==v
        slopes+=1
    print('exact endpoint/interior moments:',count)
    print('nonzero sparse-interior detections:',detected)
    print('exact asymptotic affine-parameter inversions:',slopes)
    print('PASS')

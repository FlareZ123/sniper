#!/usr/bin/env python3
"""Exact diagnostics for shared-core horizon. No finite test proves its unbounded theorem."""
from fractions import Fraction
from math import gcd, prod, lcm, comb
from itertools import product
import random


def prime(n):
    return n >= 2 and all(n%d for d in range(2, int(n**0.5)+1))


def make(k):
    ps=[]; n=5
    while len(ps)<2*k+1:
        if prime(n): ps.append(n)
        n+=2
    p0=ps[-1]; qs=ps[:k]; pp=ps[k:2*k]; a=2*p0
    R=[1]*a
    for step, length in [(3,2)]+list(zip([2*q for q in qs],pp)):
        assert step<=a
        v=[0]*(len(R)+(length-1)*step)
        for j,c in enumerate(R):
            for i in range(length): v[j+i*step]+=c
        R=v
    assert R[0]==R[1]==R[-1]==1 and min(R)>0
    C=[2*R[i-1]-R[i] for i in range(1,len(R))]+[2*R[-1]]
    assert C[0]==1 and C[-1]==2 and min(C)>=0
    L=len(R); assert L%2==1
    assert sum(c*2**(L-i-1) for i,c in enumerate(C))==2**L
    orders={2:2, p0:1,2*p0:1,6:1}
    for q,p in zip(qs,pp):
        for j in [p,2*p,q*p,2*q*p]: orders[j]=1
    actual={m:e-(L%m==0) for m,e in orders.items() if e-(L%m==0)>0}
    assert actual[2]==2 and all(e==1 for m,e in actual.items() if m!=2)
    Q=[p0,3]+[p*q for p,q in zip(pp,qs)]
    assert all(gcd(v,2)==1 for v in Q) and all(gcd(v,w)==1 for i,v in enumerate(Q) for w in Q[i+1:])
    assert all(any(2*q%m==0 for q in Q) for m in actual)
    period=lcm(*actual); J=prod(m//2 for m in actual if m!=2 and m%2==0 and prime(m//2))
    assert J>=prod(pp) and period%prod(Q)==0
    # exact signed Brown gap from R B=(R-S_L)/(1-z); independent literal recurrence at small n.
    b=[]; rhs=0
    for n in range(3*L):
        if n<L: rhs+=R[n]-1
        b.append(rhs-sum(R[j]*b[n-j] for j in range(1,min(n+1,L))))
        if b[-1]<0: break
    first=len(b) if b[-1]<0 else None
    if k<=3:
        H=[]; s=0
        for i,v in enumerate(b):
            h=(1 if i<L else 0)+sum(C[j-1]*H[i-j] for j in range(1,min(i,L)+1))
            H.append(h); assert 1+s-h==v; s+=h
    return L,period,J,first


def frac(x): return x-x.numerator//x.denominator


def fd(f,hs,n):
    if not hs: return f(n)
    return fd(f,hs[1:],n+hs[0])-fd(f,hs[1:],n)


def test_mass():
    rng=random.Random(20); checked=0; strict=0
    # Polynomial modulo a prime. Degree < p ensures period p. Add arbitrary
    # integer lifts, then subtract minimum; highest noninteger Newton coefficient
    # supplies the mixed difference residue. Also allow integer higher terms.
    for p,s in product([2,3,5,7,11,13,17,19],range(1,7)):
        if s>=p: continue
        for _ in range(60):
            a=[rng.randrange(p) for _ in range(s+1)]
            poly=lambda n:sum(Fraction(v,p)*comb(n,i) for i,v in enumerate(a))
            vals=[frac(poly(n))+rng.randrange(4) for n in range(p)]
            lo=min(vals); g=lambda n:vals[n%p]-lo
            if all(g(n).denominator==1 for n in range(p)): continue
            ell=max(i for i,v in enumerate(a) if i>0 and v%p)
            h=next(h for h in range(1,p) if Fraction(1,3)<=frac(Fraction(h*a[ell],p))<=Fraction(2,3))
            hs=[h]+[1]*(ell-1)
            for n in range(p): assert Fraction(1,3)<=frac(fd(g,hs,n))<=Fraction(2,3)
            mean=sum(g(n) for n in range(p))/p
            assert mean>=Fraction(1,3*2**ell)
            checked+=1
            strict+=mean>Fraction(1,3*2**ell)
    return checked,strict


if __name__=='__main__':
    print('fractional mass gates',test_mass())
    for k in range(1,10): print('family',k,make(k))

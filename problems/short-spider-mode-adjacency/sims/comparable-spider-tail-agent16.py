#!/usr/bin/env python3
"""Exact diagnostics for the reverse-slack curvature and comparable-leg tail theorem."""
from functools import lru_cache
from math import comb
from random import Random
from fractions import Fraction


def conv(a, b, cap=None):
    n = len(a) + len(b) - 1
    if cap is not None:
        n = min(n, cap + 1)
    c = [0] * n
    for i, x in enumerate(a):
        for j, y in enumerate(b[:max(0, n-i)]):
            c[i+j] += x*y
    return c


@lru_cache(None)
def C(s, h):
    if h < 0 or h > 2*s+1:
        return 0
    return sum(comb(s, b)*comb(s-b, h-t-2*b)
               for t in (0, 1) if h>=t
               for b in range(min(s,(h-t)//2)+1)
               if h-t-2*b<=s-b)


def d0(L):
    return (2*L+1)//3


def coeff(L, r):
    d = d0(L)
    return C(L-d+r, 2*L+1-3*d+3*r) if 0<=r<=d else 0


def states(L, r):
    """H,K,J at absolute H-slack r, extended by zeros."""
    d = d0(L)
    if r<0 or r>d:
        return (0,0,0)
    s = L-d+r
    h = 2*L+1-3*d+3*r
    a=C(s,h)
    if s==0:
        # L=1 and j=1; not used in the theorem/checks.
        return (a,0,0)
    p1=C(s-1,h-1)
    p2=C(s-1,h-2)
    return (a,p1+p2,p1)


def m_bound_checks():
    # C built by elementary convolution to avoid depending on the closed formula.
    pol=[1,1]
    arr=[pol]
    for _ in range(75):
        pol=conv(pol,[1,1,1]); arr.append(pol)
    checks=0
    for s in range(75):
        for h in range(1,2*s+2):
            a=arr[s]
            m=Fraction(h*a[h], a[h-1])
            assert s-h<=m<=s+h
            assert a[h]==C(s,h)
            if h+1<len(a):
                mm=Fraction((h+1)*a[h+1],a[h])
                assert -2<=mm-m<=1
                checks+=1
            b=arr[s+1]
            if h+3<len(b):
                mm=Fraction((h+3)*b[h+3],b[h+2])
                assert -5<=mm-m<=4
                checks+=1
            checks+=1
    return checks


def gap_checks():
    hs=[[1],[1,1],[1,2]]
    for L in range(3,121):
        a=[0]*(d0(L)+1)
        for pol,shift in ((hs[L-1],0),(hs[L-2],1),(hs[L-3],2)):
            for i,v in enumerate(pol): a[i+shift]+=v
        hs.append(a)
    checked=0
    for L in range(2,121):
        d=d0(L)
        for r in range(d+1):
            j=d-r
            a,k,v=states(L,r)
            jj=hs[L-2][j-1] if 1<=j<=len(hs[L-2]) else 0
            kk=jj+(hs[L-1][j] if j<len(hs[L-1]) else 0)
            assert (a,k,v)==(hs[L][j],kk,jj)
            checked+=1
    return checked


def local_checks():
    checked=0
    for L in (1200,1201,1202,5000,5001,5002,12000,12001,12002,50000,50001,50002):
        d=d0(L)
        for r in range(1,100):
            s=L-d+r-1; h=2*L+1-3*d+3*r
            if s<100*(h+1): break
            rho=lambda S,H: Fraction(C(S,H-1),C(S,H))
            for u in (h,h-1,h-2):
                a,b=rho(s,u),rho(s+1,u+3)
                assert Fraction(u+2,u)<=b/a<=Fraction(u+4,u)
                assert 0<=b-a<=Fraction(5,s)
            a,b,c=(coeff(L,r+j) for j in (-1,0,1))
            assert r*b*b>=(r+1)*a*c
            assert Fraction(b*b,a*c)<=1+Fraction(124,r)
            Q=Fraction(b,a)
            assert Fraction(L**3,100000*r**3)<=Q<=Fraction(100*L**3,r**3)
            a0,k0,j0=states(L,r); a1,k1,j1=states(L,r+1)
            for p,pn in ((j0,j1),(k0,k1),(k0-j0,k1-j1)):
                rat=Fraction(pn*a0,p*a1)
                assert Fraction(s,s+7)<=rat<=Fraction((r+4)**2,r*r)
            checked+=1
    return checked


def global_checks():
    rng=Random(161284)
    rows=0; instances=0; extra_top=0
    for t in range(3,8):
        for repeat in range(8):
            lengths=[rng.randint(50000,150000) for _ in range(t)]
            cap=60
            U,K,J=[1],[1],[1]
            for L in lengths:
                H0,K0,J0=map(list,zip(*(states(L,r) for r in range(cap+2))))
                U=conv(U,H0,cap+1); K=conv(K,K0,cap+1); J=conv(J,J0,cap+1)
            V=[k-j for k,j in zip(K,J)]
            assert min(V)>=0
            b=[V[0]]+[U[r]+V[r+1] for r in range(cap+1)]
            if b[0]>0: extra_top+=1
            for r in range(1,cap+1):
                assert r*U[r]*U[r]>=(r+1)*U[r-1]*U[r+1]
            for i in range(1,len(b)-1):
                assert b[i]*b[i]>b[i-1]*b[i+1]
                rows+=1
            instances+=1
    return instances,rows,extra_top


if __name__=='__main__':
    print('cap ratio checks:',m_bound_checks())
    print('exact gap-state ranks:',gap_checks())
    print('local slack ratio rows:',local_checks())
    print('global instances, strict determinants, extra-top cases:',global_checks())

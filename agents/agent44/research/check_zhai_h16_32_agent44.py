#!/usr/bin/env python3
"""Independent exact two-cycle metric diagnostics for 16<h<32."""
from fractions import Fraction as F
from math import gcd, ceil
from random import Random
import argparse

def all_distances(p,q,m):
    d=list(range(m)); out=[d.copy()]
    for n in range(1,2*q):
        x=n*p%m
        for ell in range(m): d[ell]=min(d[ell],(ell-x)%m)
        out.append(d.copy())
    return out

def exact_metric(q,m,p,z,h,phi):
    ds=all_distances(p,q,m);t,a=h-phi,h/q
    cuts=sorted({F(0),F(1),phi,(2*phi)%1})
    mu=D=F(0)
    for l,r in zip(cuts,cuts[1:]):
        s=(l+r)/2;c1,c2=ceil(phi-s),ceil(2*phi-s)
        I1,I2=t+c1,2*t+c2
        for n in range(q):
            for ell in range(m):
                W=min(ds[n][ell],I1+ds[n+q][(ell-z-c1)%m],I2)
                mu+=(r-l)*(n*a+s+W)
                D=max(D,n*a+r+W)
    return mu/(q*m),D

def check(cases=1000):
    rng=Random(441632);worst=F(0);arg=None
    for _ in range(cases):
        q=rng.randrange(25,61);m=rng.randrange(q+2,2*q+2)
        p=rng.choice([x for x in range(1,m) if gcd(x,m)==1]);z=rng.randrange(m)
        hmax=min(F(32),F(m-1));h=F(16)+F(rng.randrange(0,int((hmax-16)*16)+1),16)
        phi=F(rng.randrange(16),16)
        mu,D=exact_metric(q,m,p,z,h,phi)
        R=F(2,3)-F(1,6*q*q)
        assert h<m-1 and phi<=h
        assert mu<=R*D,(q,m,p,z,h,phi,mu,D,R)
        if mu/D>worst:worst,arg=mu/D,(q,m,p,z,h,phi,mu,D)
    print(f"PASS {cases} exact two-cycle metric cases in 16<=h<=32; worst ratio={worst} ({float(worst):.12f}); case={arg}")

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--cases',type=int,default=1000);a=p.parse_args();check(a.cases)

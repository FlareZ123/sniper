#!/usr/bin/env python3
"""Exact diagnostics for factorial-weighted two-block class switches.
No external dependencies. Analytic proof is in the companion manuscript.
The checks below are finite tests, not the proof of all-horizon dominance.
"""
from fractions import Fraction as F
from functools import lru_cache
from math import comb, factorial
import argparse


def choose(n, k):
    return comb(n,k) if 0 <= k <= n else 0


@lru_cache(None)
def prefix(n):
    a=[0]
    for k in range(n+1):
        a.append(a[-1]+comb(n,k))
    return a


def bc(r,s,h):
    """h! coefficient of B_r B_s."""
    if h < r+s:
        return 0
    return prefix(h)[h-s+1]-prefix(h)[r]


def capacities(z):
    x,y,a,b=z
    return x+a,y+b,x+b,y+a


def qcoef(z,p,h):
    u,v,r,s=capacities(z)
    W1,W2=factorial(u)*factorial(v),factorial(r)*factorial(s)
    return (p*W1*bc(u,v,h)+(1-p)*W2*bc(r,s,h))/(p*W1+(1-p)*W2)


def residual(z,p,h):
    """h! coefficient of I Q + sum r_c Q_(z-e_c) - Q'."""
    x,y,a,b=z
    u,v,r,s=capacities(z)
    inv=lambda k:F(1,k) if k else F(0)
    q=1-p
    rates=(x*(p*inv(u)+q*inv(r)),y*(p*inv(v)+q*inv(s)),
           a*(p*inv(u)+q*inv(s)),b*(p*inv(v)+q*inv(r)))
    result=(2-sum(rates))*qcoef(z,p,h)-qcoef(z,p,h+1)
    for i,rate in enumerate(rates):
        if rate:
            child=tuple(v-(j==i) for j,v in enumerate(z))
            result+=rate*qcoef(child,p,h)
    return result


def ratio_check(Mmax,extra):
    # D_{h,k}/D_{m-1,k} is increasing in k where positive.
    checked=0
    for m in range(3,Mmax+1):
        for h in range(m-1,m-1+extra+1):
            old=None
            for k in range((m-2)//2+1,m-1):
                d0=choose(m-1,k)-choose(m-1,m-2-k)
                d=choose(h,k)-choose(h,m-2-k)
                assert d0>0
                if old is not None:
                    assert d*old[1]>=old[0]*d0,(m,h,k)
                    checked+=1
                old=(d,d0)
    return checked


def run(D,extra):
    checked=0
    for d in range(2,D+1):
        low=F(d-2,2*(d-1))
        ps={F(1,2),low,1-low}|{F(j,d) for j in range(1,d) if low<=F(j,d)<=1-low}
        # Symmetries permit x>=y and a>=b when all reflected p are included.
        for x in range(d+1):
            for y in range(x+1):
                for a in range(d-x+1):
                    for b in range(a+1):
                        z=(x,y,a,b);m=sum(z)
                        if m==0:
                            continue
                        for p in sorted(ps):
                            for h in range(m-1,m+extra+1):
                                R=residual(z,p,h)
                                assert R>=0,(z,p,h,R)
                                checked+=1
    ratios=ratio_check(2*D+8,extra+16)
    # Boundary of the method, not a counterexample to the completion theorem.
    bad=residual((0,2,1,2),F(1,1000),4)
    assert bad==F(-21889089,22366844500),(bad,)
    print(f'PASS residual comparisons={checked}; binomial-ratio comparisons={ratios}')
    print(f'Exact out-of-scope negative residual: {bad}')


if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--degree',type=int,default=10)
    parser.add_argument('--extra',type=int,default=8)
    args=parser.parse_args()
    run(args.degree,args.extra)

#!/usr/bin/env python3
"""Exact cap-one Collatz-Wielandt bounds via triangular Bernstein coefficients."""
from fractions import Fraction as F
from math import comb
from cap_one_ode121 import Algebra,step
import argparse

def bern(P,n):
    p=[F(0)]*(n+1)
    for (a,b,c),v in P.items():
        assert b==c==0 and a<=n
        p[a]=v
    return [sum((p[k]*F(comb(j,k),comb(n,k)) for k in range(j+1) if p[k]),F(0)) for j in range(n+1)]

def ratio_bounds(old,new,degree):
    f,A,B=old;g,C,D=new
    X,Y=bern(f,degree),bern(g,degree)
    pairs=list(zip(X,Y))
    for i in range(1,5):
        a,b,c,d=(bern(x,degree) for x in (A[i],B[i],C[i],D[i]))
        pairs.extend((a[h]+b[k],c[h]+d[k]) for k in range(degree+1) for h in range(k+1))
    if min(x for x,y in pairs)<=0:return None
    ratios=[y/x for x,y in pairs]
    return min(ratios),max(ratios)

def decimal_interval(x,places=18):
    q=10**places;a=x.numerator*q//x.denominator
    return F(a,q),F(a+1,q)

def fmt(x,places=18):
    q=10**places;n=x*q
    assert n.denominator==1
    n=n.numerator
    return f'{n//q}.{n%q:0{places}d}'

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--steps',type=int,default=20);ap.add_argument('--u',default='1');ap.add_argument('--t',default='1');ap.add_argument('--places',type=int,default=18);a=ap.parse_args()
    alg=Algebra(a.u,a.t);one={(0,0,0):F(1)}
    state=(one,[None]+[{} for _ in range(4)],[None]+[one for _ in range(4)])
    lo,hi=F(0),None
    for k in range(a.steps):
        nexts,_=step(*state,alg)
        n=max((m[0] for s in (state,nexts) for P in [s[0]]+s[1][1:]+s[2][1:] for m in P),default=0)
        r=ratio_bounds(state,nexts,n)
        if r:
            l,h=r;lo=max(lo,l);hi=h if hi is None else min(hi,h)
            assert lo<=hi
            print(k,n,fmt(decimal_interval(lo,a.places)[0],a.places),fmt(decimal_interval(hi,a.places)[1],a.places),float(hi-lo),flush=True)
        else:print(k,n,'nonpositive denominator Bernstein coefficient',flush=True)
        state=nexts
    if F(a.u)==F(a.t)==1 and a.steps>=22:
        assert F(7361629673596142520,10**18)<lo<=hi<F(7361629673596142521,10**18)
        print('strict 18-place enclosure PASS')
if __name__=='__main__':main()

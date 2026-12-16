#!/usr/bin/env python3
"""Exact checks for the two-bit beta transform and P-2 common-tail gate."""
from fractions import Fraction as F
from random import Random
from math import comb
from check_binary_valuation_agent35 import profile, mul, add, moment, ratv


def coef(p,k):return p[k] if 0<=k<len(p) else 0


def ctransform(p,n):
    return sum(c*(-1)**k*comb(k,n-k) for k,c in enumerate(p)
               if 0<=n-k<=k)


def beta(p,e):
    z=F(0);b=F(1,e+2)
    for k,c in enumerate(p):
        if k:b*=F(k,2*(e+2+2*k))
        z+=c*b
    return z


def rmod4(x):
    assert x.denominator%2
    return x.numerator*pow(x.denominator,-1,4)%4


def gate(p,e,a):
    P=1<<a
    assert len(p)-1<2*P-1
    return (-ctransform(p,2*P-2)+2*ctransform(p,P-2)
            +2*coef(p,P-1)+2*int(e%4==1)*coef(p,2*P-2))%4


def main():
    rng=Random(35354109)
    for _ in range(500):
        a=rng.randrange(2,8);P=1<<a;e=2*rng.randrange(100)+1
        p=[rng.randrange(-1000,1001) for _ in range(rng.randrange(1,2*P))]
        assert gate(p,e,a)==rmod4((1<<a)*beta(p,e))
    # Near-triple gates, arbitrary common tails and actual beta parameter.
    checked=exact=leading_zero=refined=0
    for _ in range(1800):
        a=rng.randrange(4,9);P=1<<a;L=P-2
        E=2*rng.randrange(1,(P-6)//2)
        rho=[rng.randrange(2,20) for _ in range(rng.randrange(8))]
        if sum(l%2==0 for l in rho)%2:rho.append(2)
        q=profile(rho)[0];d=len(q)-1
        if E+2*d>P-2:continue
        al=[L,L+1,L+E+3];be=[L+2,L+2,L+E]
        pa=profile(al)[0];pb=profile(be)[0]
        assert all(coef(pa,P-1-j)%2==int(j<2) for j in range((P-2-E)//2+1))
        delta=add(pa,[-z for z in mul(pb,[1,-4])])
        p=mul(delta,q);e=1+sum(l%2==0 for l in rho)
        assert coef(p,P-1)%2==(1+coef(q,1))%2
        pred=(-E//2+(2-E)*coef(q,1)+coef(q,2))%4
        assert gate(p,e,a)==pred
        if a<=6 and exact<200:
            x=(1<<a)*(moment(al+rho)-moment(be+rho))
            assert rmod4(x)==pred
            exact+=1
        if pred%2==0:leading_zero+=1
        if pred==2:refined+=1
        checked+=1
    # Verify the explicit dyadic count formula without limiting multiplicities.
    dyad=0
    for _ in range(600):
        rho=[2**rng.randrange(1,7) for _ in range(2*rng.randrange(20))]
        q=profile(rho)[0]
        for E in [2,4,6,8,10,12,16,24]:
            assert (-E//2+(2-E)*coef(q,1)+coef(q,2))%4==(2*sum(l>=8 for l in rho)-E//2)%4
            dyad+=1
    print(f'PASS: 500 general beta gates, {checked} arbitrary-tail P-2 gates ({exact} exact rational differences; {leading_zero} leading-zero, {refined} newly separated), {dyad} dyadic count formulas')

if __name__=='__main__':main()

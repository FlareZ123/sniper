#!/usr/bin/env python3
"""Exact regressions for rare-digit product and the trivial regime."""
from fractions import Fraction as F
from itertools import product
import random


def count_high(j,B,H):
    n=0
    while j:
        j,r=divmod(j,B)
        n+=r in H
    return n


def carry_checks():
    rng=random.Random(711216)
    adj=span=0
    for B in range(3,10):
        for bits in product((False,True),repeat=B-2):
            H={i+1 for i,b in enumerate(bits) if b}
            assert 0 not in H and B-1 not in H
            for j in range(B**2+1):
                assert abs(count_high(j+1,B,H)-count_high(j,B,H))<=1
                adj+=1
            for d in (1,2,3):
                for _ in range(12):
                    j=rng.randrange(B**5)
                    k=j+rng.randrange(B**d)
                    assert abs(count_high(j,B,H)-count_high(k,B,H))<=d+1
                    span+=1
    return adj,span


def prefix_weights(B,D,H,Q):
    # Use integer digit weights, scaling all real product leaves equally.
    a,b=Q.numerator,Q.denominator
    w=[b*b if j not in H else a*a for j in range(B)]
    v=[1]
    for _ in range(D):
        v=[x*y for x in v for y in w]
    pref=[0]
    for x in v: pref.append(pref[-1]+x)
    return pref


def check_groupings(m,B,D,H,Q,epsilon=None):
    p=prefix_weights(B,D,H,Q); n=len(p)-1
    count=0
    for k in range(1,n//m+1):
        for start in range(n-m*k+1):
            s=[p[start+(j+1)*k]-p[start+j*k] for j in range(m)]
            assert max(s) <= 3*Q**8*min(s)
            if epsilon is not None:
                assert epsilon*max(s)<min(s)
            count+=1
    return count


def moment_checks():
    count=0
    for Q in (F(7,6), F(6,5), F(5,4), F(3,2), F(2), F(4), F(16),F(255),F(256),F(1000)):
        eps=1/(4*Q**8)
        m=(eps.denominator+eps.numerator-1)//eps.numerator
        for B in (m+2,m+3,2*m+7):
            h=B//(Q+1); p=F(h,B)
            assert 1<=h<=B-2
            assert 1/(2*(Q+1))<=p<=1/(Q+1)
            rho=(1-p+p*Q)**2/(1-p+p*Q**2)
            assert 1-rho==p*(1-p)*(Q-1)**2/(1-p+p*Q**2)
            assert 1-rho>=F(1,392)
            assert rho<=16/Q
            count+=1
    return count


def trivial_checks():
    c=0
    for m in range(2,20):
        eps=F(1,2*m)
        for d in (F(1,3), F(1,10), F(2,37), F(1,97)):
            n=max(m,(d.denominator+d.numerator-1)//d.numerator)
            a=[F(1)]+[d/(2*n)]*(n-1)
            assert sum(x>=d*sum(a)/n for x in a)==1<=d*n
            assert eps*m<1
            c+=1
    return c


def main():
    adj,span=carry_checks(); gc=0
    for m in range(2,7):
        B=m+2; H={i for i in range(1,B-1) if i%2}
        gc+=check_groupings(m,B,3,H,F(3))
    # Literal weak-avoidance parameter cases, including fractional root weights.
    for Q in (F(6,5), F(5,4)):
        eps=1/(4*Q**8); m=(eps.denominator+eps.numerator-1)//eps.numerator
        B=m+2; h=B//(Q+1); H=set(range(1,h+1))
        gc+=check_groupings(m,B,2,H,Q,eps)
    mc=moment_checks(); tc=trivial_checks()
    print(f'PASS: {adj} adjacent carries, {span} bounded spans, {gc} groupings, {mc} rare-digit moments, {tc} trivial minima')

if __name__=='__main__':
    main()

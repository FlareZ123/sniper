#!/usr/bin/env python3
"""Exact univariate moment certificate for d=6, N=29."""
from fractions import Fraction as F

LOW = [F(x,100000) for x in (17004,174173,-67309,-59608,35481)]
UP = [F(x,100000) for x in (44029,148530,-78808,-47977,35842)]


def poly(c,t):
    s=F(0)
    for a in reversed(c):
        s=s*t+a
    return s


def verify():
    # y=(8*x_i.x_j+1)/3; allowed off-diagonal y lies in these two intervals.
    a,b=F(638,1000),F(1262,1000)
    assert a*a < F(11,27) < F(43,27) < b*b
    # Bound derivatives by 10 throughout [-b,b].
    for c in (LOW,UP):
        assert sum(k*abs(c[k])*b**(k-1) for k in range(1,5)) < 10
    # Every point is within 1/10000 of a grid point in the same interval.
    # The polynomial margins at grid points are at least 1/1000.
    for i in range(6380,12621):
        for s in (-1,1):
            t=F(s*i,10000)
            assert poly(LOW,t) <= s-F(1,1000)
            assert poly(UP,t) >= s+F(1,1000)
    # Exact spherical row moments for t=x_i.x_j: E[t^0]=1,
    # E[t]=E[t^3]=0, E[t^2]=1/6, E[t^4]=3/(6*8).
    # The diagonal contributes y_ii=3 and is removed.
    from math import comb
    moments=(F(1),F(0),F(1,6),F(0),F(1,16))
    m=[29*sum(F(comb(k,j)*8**j,3**k)*moments[j]
              for j in range(k+1))-3**k for k in range(5)]
    lower=sum(c*t for c,t in zip(LOW,m))
    upper=sum(c*t for c,t in zip(UP,m))
    assert 4 < lower <= upper < 8
    # Every row of the integer sign matrix then sums to 6.
    # But 29*6 is 2 modulo 4, while 29*28 is 0 modulo 4.
    assert (29*6-29*28)%4==2
    print('d=6 exact PASS: lower', lower, 'upper', upper)


if __name__=='__main__':
    verify()

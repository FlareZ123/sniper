#!/usr/bin/env python3
"""Exact scalar and multiplicity checks for the eight-row rounding theorem."""
from fractions import Fraction
from math import comb, factorial
def rho(l,j):
    weights=[(s-j,comb(l,s)*j**s*(l-j)**(l-s)) for s in range(l+1) if (s-j)%2]
    return Fraction(sum(w for d,w in weights if abs(d)>=3),sum(w for d,w in weights))
maxima=[Fraction(0),Fraction(0),Fraction(1,136),Fraction(16,781),Fraction(1,16),Fraction(9199,102943),Fraction(1,8)]
for l,m in zip(range(2,9),maxima):
    assert max(rho(l,j) for j in range(1,l))==m
    for j in range(1,l):
        assert (rho(l,j)==Fraction(1,8)) == (l==8 and j==4)
print('28 binomial comparisons: equality only (8,4)')
n=16;m=7
for r in range(m+1):
    k=Fraction((-1)**r*factorial(2*r)*factorial(2*m-2*r),factorial(r)*factorial(m-r)*factorial(m))
    assert k.denominator==1
    assert (k.numerator%5==0)==(abs(2*(m-2*r))==2)
print('8 kernel values: central band exactly p=5-divisible')
def comp(s,k):
    if k==1:
        yield (s,)
    else:
        for a in range(s+1):
            for b in comp(s-a,k-1): yield (a,)+b
cnt=ok=0
for k in comp(4,8):
    cnt+=1
    a=Fraction(8*sum(x*x for x in k)-32,12)
    if a.denominator==1 and 1<=a<=8:
        ok+=1
        assert max(k)>=3
assert (cnt,ok)==(330,64)
print('330 compositions, 64 pass necessary square test; all have max >=3')

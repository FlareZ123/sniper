#!/usr/bin/env python3
"""Exact rational arithmetic for the T=2 exclusion; analytic bridges in proof."""
from fractions import Fraction
from math import gcd

def factor(n):
    n=abs(n)
    out={}
    p=2
    while p*p<=n:
        while n%p==0:
            out[p]=out.get(p,0)+1
            n//=p
        p+=1
    if n>1: out[n]=out.get(n,0)+1
    return out

def necessary_norm(x):
    a,b=factor(x.numerator),factor(x.denominator)
    return all((a.get(p,0)-b.get(p,0))%2==0
               for p in a.keys()|b.keys() if p%3==2)

def possibilities(m):
    return [a for a in range(1,m) if necessary_norm(Fraction(a,m-a))]

c=possibilities(21)
d=possibilities(15)
assert c==[9,12]
assert d==[3,12]
u={Fraction(21-a,a) for a in c}
v={Fraction(a,15-a) for a in d}
s={x/y**3 for x in v for y in u}
a={Fraction(i,35-i) for i in range(1,35)}
assert u=={Fraction(3,4),Fraction(4,3)}
assert v=={Fraction(1,4),Fraction(4,1)}
assert s=={Fraction(27,16),Fraction(27,256),Fraction(16,27),Fraction(256,27)}
assert not s&a
profiles=[(-13,2),(-4,2),(-1,2),(-1,3),(2,2),(8,2),(8,3),(8,4),(11,2),(17,3)]
remaining=[x for x in profiles if x[0] not in (-1,2)]
assert len(remaining)==7
print('norm gate c:',c,'d:',d,'S:',sorted(s))
print('small-gap exclusions:',len(profiles)-len(remaining),'remaining:',remaining)

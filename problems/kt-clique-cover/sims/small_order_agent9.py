"""Exact arithmetic checks for the uniform DMP small-order theorem."""
from fractions import Fraction
from math import isqrt, prod

def p(n,t):
    return prod((n+j)//t for j in range(t)) if t else 1

for s in range(1,6):
    for k in range(s):
        m=3*k+s
        b=p(m,k)
        M=isqrt(2**m)
        q=Fraction(4**s,3**(s-k))
        assert Fraction(2*b+M,3)<q,(s,k,m,b,M,q)
        print(s,k,m,b,M,q)
    assert 27*4**(3*s)>3**(4*s)
for t in range(5,101):
    for s in range(1,6):
        n=3*t+s
        assert p(n,t)-p(n-1,t)==p(n-4,t-1)
print("PASS: all 15 strict comparisons, 5 negative-k bounds, 480 product identities")

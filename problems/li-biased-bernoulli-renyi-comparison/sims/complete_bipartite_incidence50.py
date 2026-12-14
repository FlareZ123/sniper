#!/usr/bin/env python3
"""Exact rational fixed-side threshold for K_(k,n) graph-incidence fair sums."""
from fractions import Fraction
from math import comb
want={1:1,2:2,3:2,4:11,5:6,6:29,7:24,8:47,9:40,10:66}
for k,N in want.items():
    c=comb(k,k//2)
    q=Fraction((k+1)*c*c,4**k)
    assert q<1
    def admissible(n):
        return Fraction((n+1)**(k-1),c*c)*q**n<=1 and Fraction((n+2)**(k-1),(n+1)**(k-1))*q<=1
    assert admissible(N)
    assert all(not admissible(n) for n in range(1,N))
    print(k,N,q)
# Three-side universal bound B_n<=81/256: base and decreasing ratio.
q=Fraction(9,16)
assert Fraction(4,9)*q==Fraction(1,4)
assert q**2==Fraction(81,256)
assert Fraction(16,9)*q**3==Fraction(81,256)
assert q*Fraction(4,3)**2==1
print("PASS: fixed-side rational thresholds and all-n K3 inequality")

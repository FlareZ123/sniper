#!/usr/bin/env python3
"""Unbounded integer count for the transverse-arrangement Bier bounds."""
from math import comb

def B(m,r,a,b):
    k=(m-1)**2
    total=1
    for j in range(1,min(k,a+b)+1):
        E=sum(comb(a,l)*comb(b,j-l)*r**l*(r-1)**(j-l)
              for l in range(max(0,j-b),min(a,j)+1))
        total += comb(k,j)*(r-1)**(k-j)*E
    return 2**(m+int(r%2==0))*total

assert comb(11,5)==462 and comb(11,4)==330
assert 100*B(12,5,462,330)<2**792
assert B(12,6,462,462)<2**845<2**924
assert B(12,5,454,330)<2**784
assert B(12,5,453,330)>=2**783
assert 12+784-2==794 and 2*(12+784)==1592
print("PASS: existential 10 / 24; explicit 794 / 1592")
print("rank-five all-pattern bound bits:", B(12,5,462,330).bit_length())
print("rank-six all-pattern bound bits:", B(12,6,462,462).bit_length())
print("explicit family bound bits:", B(12,5,454,330).bit_length())

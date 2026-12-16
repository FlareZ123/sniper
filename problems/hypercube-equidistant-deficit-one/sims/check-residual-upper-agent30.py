#!/usr/bin/env python3
"""Exact witness counts for explicit folded-cube residual upper bounds."""
from math import comb
def residual(n,B):
    assert len(set(B))==len(B)==n//2-1
    assert all(0<=b<1<<(n-1) and b.bit_count()%2==0 for b in B)
    return sum(x.bit_count()%2==0 and x not in B and
               all((x^b).bit_count()!=n//2 for b in B)
               for x in range(1<<(n-1)))
for n in (8,12,16,20):
    L=n//2
    B=[(1<<(2*j))-1 for j in range(1,L)]
    expected=comb(2*(L-1),L-1)//L-1
    assert residual(n,B)==expected
    print(n,expected)
B=[0,6428,28300,24802,29072,21625,19301]
assert residual(16,B)==258
print('n=16 explicit witness residual 258')

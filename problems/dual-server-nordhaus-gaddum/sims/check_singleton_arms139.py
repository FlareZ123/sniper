#!/usr/bin/env python3
"""Exact arithmetic and obstruction checks for Agent139's new graph lemmas."""
from fractions import Fraction
from itertools import combinations
from math import isqrt
rows = [(15,1),(58,2),(92,2),(105,1),(145,1),(164,2),(194,3),(273,4),(292,2),(322,1),(392,1)]
expanded = [mask for mask,count in rows for _ in range(count)]
assert len(expanded)==20
assert all(0<mask<512 and mask.bit_count()<=4 for mask in expanded)
deg = [sum(mask>>i&1 for mask in expanded) for i in range(9)]
assert deg==[7,7,7,7,9,7,7,7,8]
assert all(any(mask>>i&1 and mask>>j&1 for mask in expanded) for i,j in combinations(range(9),2))
assert max((a|b|c).bit_count() for a,b,c in combinations(expanded,3))==8
print('PASS explicit 20-candidate no-three-cover multiset; degrees',deg)
vals=[]
for e in range(5):
    z=Fraction(3**e*2**(9-2*e))*(1+2*(Fraction(9-2*e,2)+Fraction(2*e,3)))
    assert z.denominator==1
    z=int(z);assert isqrt(z)**2<z<(isqrt(z)+1)**2
    vals.append(z)
assert vals==[5120,3584,2496,1728,1188]
print('PASS all five matching-Gram determinants nonsquare:',vals)
checks=0
for n,A in [(23,11),(24,11),(25,12),(26,12),(27,13),(28,13)]:
  for d in range(2,min(A,9)):
    q=A-d;V=n-d-1
    for h in range(1,d):
      for b in range(q):
        if h+b>=A-2:assert h==d-1 and b==q-1
        checks+=1
      for b in range(q+1):
       for c in range(V+1):
        if h-1+b>=A-2 and h-1+c>=A-2:
          assert h==d-1 and b==q and c>=q and b+c+1>=2*q+1
        checks+=1
print('PASS',checks,'integer arm-capacity cases')

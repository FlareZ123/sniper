#!/usr/bin/env python3
"""Literal exact order-17 residual row (b,c,s,t)=(4,4,12,3).
Affine normalization fixes two distinct C points to 0 and 1.
"""
from itertools import combinations
q=17
checked=matching=0
for extra in combinations(range(2,q),2):
 C=(0,1)+extra
 for B in combinations([x for x in range(q) if x not in C],4):
  checked+=1
  S={(a+b)%q for a in B+C for b in B}
  if len(S)!=12:continue
  matching+=1
  t=min(sum((x+y)%q not in S for y in C) for x in C)
  assert t<3,(B,C,S,t)
print('normalized C',105,'B cases',checked,'size-12',matching,'witnesses',0)
assert checked==75075

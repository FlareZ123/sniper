#!/usr/bin/env python3
from fractions import Fraction as F
from itertools import combinations_with_replacement
from SigmaDegree4Local105 import profiles,dot
import sys
p=int(sys.argv[1]);D=1000000
keys=list(combinations_with_replacement(range(6),3))
H={k:tuple(profiles(p,tuple((p-1 if i==4 else i) for i in k if i!=5))) for k in keys}
# encode ordered triple in base 6, table is permutation invariant.
def key(x):return tuple(sorted(((x//36)%6,(x//6)%6,x%6)))
M={}
for i,a in enumerate(keys):
 for b in keys[i:]:
  L=dot(H[a],H[b]);z=L*D;M[a,b]=M[b,a]=z.numerator//z.denominator
print(p,D)
for i in range(216):print(' '.join(str(M[key(i),key(j)]) for j in range(216)))

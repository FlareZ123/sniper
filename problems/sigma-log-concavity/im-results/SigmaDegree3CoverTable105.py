#!/usr/bin/env python3
from fractions import Fraction as F
from itertools import combinations_with_replacement
from SigmaDegree4Local105 import profiles,dot
import sys
p=int(sys.argv[1]);D=1000000
keys=[k for k in combinations_with_replacement([0,1,2,4,5],3) if 5 in k]
H={k:tuple(profiles(p,tuple((p-1 if i==4 else i) for i in k if i!=5))) for k in keys}
# encode ordered triple in base 6, table is permutation invariant.
def key(x):return tuple(sorted(((x//36)%6,(x//6)%6,x%6)))
M={}
for i,a in enumerate(keys):
 for b in keys[i:]:
  L=dot(H[a],H[b]);z=L*D;M[a,b]=M[b,a]=z.numerator//z.denominator
print(p,D)
for i in range(216):print(' '.join(str(M.get((key(i),key(j)),0)) for j in range(216)))

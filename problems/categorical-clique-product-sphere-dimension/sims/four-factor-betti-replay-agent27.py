#!/usr/bin/env python3
"""Replay 34 exact values, infer the 35th from the proved support exclusion,
then check one out-of-interpolation-range value."""
from itertools import combinations_with_replacement,product
from math import comb,prod
import subprocess,sys
exe=sys.argv[1]
def evaluate(t):
    line=subprocess.check_output([exe,*map(str,t)],text=True)
    print(line.strip(),flush=True)
    return int(line.split('signed=')[1].split()[0])
D={t:evaluate(t) for t in combinations_with_replacement(range(2,6),4) if t!=(5,5,5,5)}
assert len(D)==34
def rank(t): return 0 if min(t)==1 else D[tuple(sorted(t))]
C={}
for k in combinations_with_replacement(range(1,5),4):
    if k==(4,4,4,4): C[k]=0 # proved: 16 agreeing pairs cannot cover 28
    else:
        C[k]=sum((-1)**(sum(k)-sum(j))*prod(comb(x,y) for x,y in zip(k,j))
                 *rank(tuple(x+1 for x in j))
                 for j in product(*(range(x+1) for x in k)))
    assert C[k]>=0
    print(k,C[k])
def B(t):
    return sum(prod(comb(x-1,y) for x,y in zip(t,k))*C[tuple(sorted(k))]
               for k in product(range(1,5),repeat=4))
for t,v in D.items(): assert B(t)==v
assert B((5,5,5,5))==32688256
assert B((3,4,5,6))==evaluate((3,4,5,6))==4597860
assert max(sum(k) for k,v in C.items() if v)==12

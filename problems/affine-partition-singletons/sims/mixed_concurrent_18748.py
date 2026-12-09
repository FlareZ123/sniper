"""Unit local shape and r10 middle-coefficient slope check."""
from pathlib import Path
from itertools import combinations
from concurrent_18748 import weights
import sys
a=set(tuple(map(int,l.split())) for l in Path(sys.argv[1]).read_text().splitlines())
b=set(tuple(map(int,l.split())) for l in Path(sys.argv[2]).read_text().splitlines())
assert a=={(1,1),(7,0,0,0,0,0,0,1)}
Rstar=[1,1,8,9,10,3,4,1];expected=set(a)
for c in range(17):
 for R in ([1,c]+[0]*6,[v*c**j%17 for j,v in enumerate(Rstar)]):
  expected.add((8,*reversed(R)))
assert b==expected and len(b)==35
n=0
for mis in combinations(range(2,17),5):
 ts=[i for i in range(17) if i not in (0,1,*mis)];ws=weights(ts);n+=1
 assert all(len({w*w%17 for j,w in enumerate(ws) if j!=h})>1 for h in range(10))
print('r9 two and r10 thirty-five local shapes; r10 middle slope sets',n,'survivors 0')

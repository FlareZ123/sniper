import sys
from fractions import Fraction as F
from math import ceil,comb
from pathlib import Path
from collections import defaultdict
Q=4096;T=2**18;U=4*T*T;W=2**20
D=defaultdict(list)
for line in open(sys.argv[1]):
 if line.startswith('BAND'):continue
 d,a,b,c=map(int,line.split());D[d].append((a,b,c))
with open(sys.argv[2],'w') as f:
 for d,iv in sorted(D.items()):
  print(d,len(iv),file=f)
  for a,b,c in iv:
   t=F(round(4*(.39*d+.95*d*((a+b)/2/Q-.8)-1)),4)
   tau=F(Q*Q,(Q-a)**2);c=F(c,U)
   print(a,b,int(t*4),file=f)
   for z in [a,b]:
    row=[ceil(W*F(z,Q)**j*((j-t)**2+j-d-tau+c+F(1,16))) if j<d else 0 for j in range(64)]
    print(*row,file=f)

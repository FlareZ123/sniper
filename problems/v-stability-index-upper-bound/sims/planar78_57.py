"""Check torsion and binary annihilators in output of rank3_gcd57."""
from itertools import product, permutations
from collections import Counter
import sys
W4=((1,0,-3,-4,-1),(0,1,-1,-3,-4),(-3,0,1,0,-5),(-4,-3,-1,1,0),(-1,-2,-3,-2,1))
def canonical(W):
 n=len(W);return min(tuple(W[i][j] for i in p for j in p) for p in permutations(range(n)))
W4can=canonical(W4);counts=Counter()
for line in sys.stdin:
 n,E,g,*v=map(int,line.split());assert len(v)==n*n
 if E not in (7,8):continue
 W=[v[i*n:(i+1)*n] for i in range(n)]
 assert g in (2,3,4)
 assert any(0<sum(b)<n and len({sum(x*y for x,y in zip(row,b)) for row in W})==1 for b in product((0,1),repeat=n))
 if g==4:assert n==5 and canonical(W)==W4can
 counts[n,E,g]+=1
assert counts=={(5,7,3):10,(5,8,2):40,(5,8,4):10,(6,7,3):1,(6,8,2):3}
print('torsion checks',counts)

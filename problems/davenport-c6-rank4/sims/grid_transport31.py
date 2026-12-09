#!/usr/bin/env python3
"""Exact coefficient extraction on the three residual nine-position grids.
No external solver. Uses parity_grid31.py's exact F5 elimination.
"""
from itertools import product
from parity_grid31 import grid,centered,monomial,solve

SHAPES=((None,(4,3,2)),(None,(3,3,3)),((1,4,1),(3,3,2,1)))
# degree sets used by the centered parity-grid interpolation theorem
MONS={4:tuple(a for a in product(range(5),repeat=3) if sum(a)<=4),
      5:tuple(a for a in product(range(5),repeat=3) if sum(a) in (0,1,2,3,5))}
# shape, degree-space, coefficient exponent, expected value
TARGETS=(
 (0,4,(4,0,0),4),(0,4,(3,1,0),1),
 (0,5,(4,1,0),2),(0,5,(4,0,1),2),(0,5,(3,2,0),4),(0,5,(3,1,1),3),
 (1,4,(2,2,0),4),
 (1,5,(3,2,0),4),(1,5,(2,3,0),4),(1,5,(2,2,1),2),
 (2,4,(4,0,0),4),(2,4,(0,4,0),4),(2,4,(3,1,0),1),
 (2,5,(4,1,0),2),(2,5,(4,0,1),2),(2,5,(1,4,0),2),(2,5,(0,4,1),2),
 (2,5,(3,2,0),4),(2,5,(3,1,1),3),
)

def cert(s,d,a,c):
    v,mu=SHAPES[s];counts=grid(v,mu);pts=sorted(counts)
    rows=[[monomial(centered(x,v,mu),b) for x in pts] for b in MONS[d]]
    w=solve(rows,[int(b==a) for b in MONS[d]])
    assert w is not None, (s,d,a)
    assert sum(w[i] for i,x in enumerate(pts) if x==(0,0,0))%5==c
    assert all(sum(x*y for x,y in zip(row,w))%5==int(b==a) for row,b in zip(rows,MONS[d]))
    return [((*counts[x],0)[:4]+(k,)) for x,k in zip(pts,w) if k]

if __name__=='__main__':
    for t in TARGETS:
        print(t,'nonzero weights',len(cert(*t)))
    print('PASS: all',len(TARGETS),'coefficient extraction witnesses.')

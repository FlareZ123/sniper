#!/usr/bin/env python3
"""Exact degree-five two-grid pair-sum obstructions for all 125 translations."""
from itertools import product
from parity_grid31 import grid,monomial,solve
from grid_transport31 import SHAPES

MONS=tuple(a for a in product(range(5),repeat=3) if sum(a)<=5)
POINTS=tuple(product(range(5),repeat=3))
EV={x:[monomial(x,a) for a in MONS] for x in POINTS}
# Every nonzero lambda=0 vector is allowed. These are the remaining lambda=2 vectors.
LAM2=(
 ((0,0,2),(0,1,1),(1,0,1),(1,1,0),(1,4,2),(2,1,4),(2,4,1),(3,1,3),(3,3,1),(4,1,2),(4,2,1)),
 ((0,1,1),(1,0,1),(1,1,0),(1,2,4),(1,3,3),(1,4,2),(2,1,4),(2,4,1),(3,1,3),(3,3,1),(4,1,2),(4,2,1)),
 ((0,1,1),(1,0,1),(2,4,1),(3,3,1),(4,2,1)),
)

def check(s,u):
    v,mu=SHAPES[s];counts=grid(v,mu);pts=sorted(counts)
    xs=pts+[tuple((a+b)%5 for a,b in zip(x,u)) for x in pts]
    A=[EV[x] for x in xs];rhs=[int(x==(0,0,0)) for x in pts]+[0]*len(pts)
    allowed=(sum(u)%5==0 and any(u)) or u in LAM2[s]
    if allowed:
        f=solve(A,rhs)
        assert f is not None
        assert all(sum(a*b for a,b in zip(row,f))%5==r for row,r in zip(A,rhs))
    else:
        rows=list(zip(*A))+[rhs]
        w=solve(rows,[0]*len(MONS)+[1])
        assert w is not None, (s,u)
        # Explicit dual certificate: annihilate every monomial, not the prescribed values.
        assert all(sum(a*b for a,b in zip(row,w))%5==r for row,r in zip(rows,[0]*len(MONS)+[1]))
    return allowed

if __name__=='__main__':
    for s in range(len(SHAPES)):
        n=sum(check(s,u) for u in POINTS)
        assert n==24+len(LAM2[s])
        print('shape',SHAPES[s],':',n,'relaxation survivors;',125-n,'verified dual obstructions',flush=True)

#!/usr/bin/env python3
"""Exact weighted subhistogram packing certificates; no solver dependency."""
from collections import Counter
from functools import lru_cache
from itertools import product

@lru_cache(None)
def comps(n, m):
    if m == 1:
        return ((n,),)
    return tuple((x,) + t for x in range(n + 1) for t in comps(n-x,m-1))

# n: (minimum charge per row, positive shape weights)
CERTS = {
    17: (50, {(0,0,0,0,9):50, (0,0,0,1,8):3, (0,0,0,2,7):3,
              (0,0,0,3,6):5, (0,0,0,4,5):10, (0,0,1,1,7):1,
              (0,0,3,3,3):2, (0,1,2,2,4):1, (0,2,2,2,3):1,
              (1,1,1,2,4):1, (1,1,1,3,3):1}),
    19: (20, {(0,0,0,0,10):20, (0,0,0,1,9):1, (0,0,0,2,8):2,
              (0,0,0,3,7):2, (0,0,0,4,6):2, (0,0,0,5,5):4,
              (0,1,1,4,4):1, (0,2,2,3,3):1, (1,1,1,1,6):2}),
    21: (20, {(0,0,0,0,11):20, (0,0,0,1,10):1, (0,0,0,2,9):1,
              (0,0,0,3,8):2, (0,0,0,4,7):2, (0,0,0,5,6):3,
              (0,0,1,5,5):1, (0,2,2,2,5):1, (0,2,3,3,3):1,
              (1,1,1,4,4):1}),
    23: (20, {(0,0,0,0,12):20, (0,0,0,1,11):1, (0,0,0,2,10):1,
              (0,0,0,3,9):1, (0,0,0,4,8):2, (0,0,0,5,7):3,
              (0,0,0,6,6):4, (0,0,4,4,4):1, (0,2,2,2,6):1,
              (0,3,3,3,3):2, (1,1,1,4,5):1}),
    25: (20, {(0,0,0,0,13):20, (0,0,0,1,12):1, (0,0,0,2,11):1,
              (0,0,0,3,10):1, (0,0,0,4,9):1, (0,0,0,5,8):3,
              (0,0,0,6,7):2, (0,0,1,6,6):1, (0,2,2,2,7):1,
              (0,3,3,3,4):1, (1,1,1,5,5):1, (1,3,3,3,3):2}),
}
EXPECTED = {17:830,19:350,21:360,23:360,25:370}

def check(n):
    D, w = CERTS[n]
    t = n//2 + 1
    sub = comps(t,5)
    shapes = sorted(set(tuple(sorted(h)) for h in comps(n,5)))
    assert all(len(s)==5 and tuple(sorted(s))==s and sum(s)==t and v>=0 for s,v in w.items())
    total = sum(w.get(tuple(sorted(u)),0) for u in sub)
    assert total == EXPECTED[n]
    # Coordinate-permutation invariance permits one nondecreasing representative.
    positive = [(u,w[tuple(sorted(u))]) for u in sub if tuple(sorted(u)) in w]
    vals = [sum(v for u,v in positive if all(x<=y for x,y in zip(u,h))) for h in shapes]
    assert min(vals) >= D and total < n*D
    print(f'n={n}: {len(shapes)} row shapes, {len(sub)} subhistograms, minimum={min(vals)}, total={total}, cap={total//D}')

if __name__ == '__main__':
    for n in CERTS: check(n)

#!/usr/bin/env python3
"""Exact independent finite Cartesian-tree recursion for weak coloring of paths.

An interval's earlier weak-reachable vertices are exactly its Cartesian-tree
ancestors; a radius cutoff means only those within r of the interval matter.
Coordinates are translated relative to each child interval. All choices of the
earliest vertex are examined. No external dependencies.

python path-cartesian-agent3.py              # r=2..7, exact n_max
python path-cartesian-agent3.py 5 4 120       # custom radius, width, n limit
"""
import sys
from functools import lru_cache

def max_length(r, h, limit):
    @lru_cache(None)
    def feasible(n, ancestors=()):
        if n <= 0:
            return True
        for x in sorted(range(n), key=lambda x: abs(2*x-(n-1))):
            if sum(abs(x-a) <= r for a in ancestors) >= h:
                continue
            extended = ancestors + (x,)
            left = tuple(sorted(a for a in extended if -r <= a <= x-1+r))
            right = tuple(sorted(a-x-1 for a in extended if x+1-r <= a <= n-1+r))
            if feasible(x, left) and feasible(n-1-x, right):
                return True
        return False

    for n in range(1, limit+1):
        if not feasible(n):
            return n-1
    return None

if __name__ == "__main__":
    if len(sys.argv) > 1:
        r,h,limit = map(int,sys.argv[1:])
        print(r,h,max_length(r,h,limit))
    else:
        expected = [3,9,7,27,19,17]
        for r,want in zip(range(2,8),expected):
            h=(r-1).bit_length()+1
            got=max_length(r,h,120)
            print(r,h,got)
            assert got==want

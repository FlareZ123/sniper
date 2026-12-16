#!/usr/bin/env python3
"""Exact finite check of the inclusion-minimal nonrectangular five-letter NFA."""
from itertools import combinations

E = {(0,1,1),(0,1,3),(0,2,2),(0,2,3),(1,2,2),(1,2,4),
     (0,3,3),(1,3,3),(2,3,3),(0,4,4),(2,4,4),(3,4,4),
     (0,5,5),(3,5,5),(4,5,5)}

def valid(edges):
    for k in range(6):
        for w in combinations(range(1,6), k):
            R={0}
            for i in w:
                R={q for p,j,q in edges if j==i and p in R}
            if not R:
                return False
    return True

assert all(0<=p<i<=q<=5 for p,i,q in E)
assert valid(E)
assert all(not valid(E-{e}) for e in E)
assert (0,2,4) not in E and (1,2,3) not in E
print("PASS: all 32 words; all 15 edges essential; label 2 nonrectangular")

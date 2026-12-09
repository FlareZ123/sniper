#!/usr/bin/env python3
"""Exhaustive exact tip/residue table for the four templates in the proof."""
def good(t):
    return t in (0, 2) or t >= 4
def ok(z):
    return z <= 1 and z != 0
def covered(a, b, s):
    if good(a) and good(b) and s != 0:
        return True
    for i, j in ((a,b),(b,a)):
        for k in range(1,10):
            if (s-k)%3 != 0 and good(j+k) and ok(2*k-i):
                return True
        for f in (1,2):
            if f == s and good(j) and ok(f-i):
                return True
            for p in range(1,10):
                for q in range(10):
                    if (f+p+q-s)%3 == 0 and ok(f-i-p+2*q) and ok(2*p-q-j):
                        return True
    return False
missing = [(a,b,s) for a in range(9) for b in range(a+1) for s in range(3) if not covered(a,b,s)]
expected = [(0,0,0),(1,0,1),(1,1,1),(2,0,0),(2,1,1),(2,2,0),(4,1,1)]
assert missing == expected, missing
print("135 triples; 128 covered; exceptions:", missing)

#!/usr/bin/env python3
"""Exhaustive integer cut-profile certificate for the 59-edge equality graph."""
from itertools import product, combinations

pairs = tuple(combinations(range(4), 2))
inc = tuple(tuple(k for k, (i, j) in enumerate(pairs) if v in (i, j))
            for v in range(4))

def verify():
    min_h = min_x = 999
    nprofiles = states = 0
    for outside in product(range(3), repeat=7):
        q, h = outside[:6], outside[6]
        s = sum(outside)
        if s > 15:
            continue
        nprofiles += 1
        c = sum(z*(2-z) for z in outside) + sum(abs(z-h) for z in q)
        dp = [c]
        for I in inc:
            local = [
                min(2*(a+b)-2*a*b + sum(abs(a-q[k]) for k in I)
                    for a in range(3) for b in range(3) if a+b == z)
                for z in range(5)
            ]
            dp = [
                min(dp[j]+local[z-j]
                    for j in range(max(0,z-4), min(z,len(dp)-1)+1))
                for z in range(min(15-s,len(dp)+3)+1)
            ]
        for z, cut in enumerate(dp):
            states += 1
            if s+z:
                min_h = min(min_h, cut-s-z)
            min_x = min(min_x, cut-6*h)
            if cut < max(s+z, 6*h):
                raise ValueError((outside, z, cut, max(s+z,6*h)))
    if (nprofiles, states, min_h, min_x) != (2187,19683,0,0):
        raise ValueError((nprofiles, states, min_h, min_x))
    print("PASS", nprofiles, states, min_h, min_x)

if __name__ == "__main__":
    verify()

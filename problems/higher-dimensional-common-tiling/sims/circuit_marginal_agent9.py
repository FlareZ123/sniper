#!/usr/bin/env python3
"""Exhaustive integer marginal profiles for equal-length unit circuits."""
from itertools import product

def compositions(total, n):
    if n == 0:
        if total == 0:
            yield ()
    elif n == 1:
        yield (total,)
    else:
        for x in range(total + 1):
            for tail in compositions(total-x, n-1):
                yield (x,) + tail

def profiles(m, r, N):
    L = N-m+1
    if L < m:
        return
    positions = [list(range(u, L, m)) for u in range(m)]
    for values in product(*(list(compositions(r, len(p))) for p in positions)):
        c = [0]*L
        for p, v in zip(positions, values):
            for j, x in zip(p, v):
                c[j] = x
        if not c[0] or not c[-1]:
            continue
        a = [sum(c[max(0,j-m+1):j+1]) for j in range(N)]
        if min(a) == 0:
            continue
        if any(a[j] < max(3, a[0]+1) or
               a[-1-j] < max(3, a[-1]+1) for j in range(1,m)):
            continue
        yield tuple(a)

def check():
    for m, r, expect in [(2,3,6), (2,4,10), (3,3,15)]:
        upper = r*m*m-4*(m-1)
        for N in range(upper,expect,-1):
            assert not any(profiles(m,r,N)), (m,r,N)
            print(m,r,N,"infeasible")
        surviving = sum(1 for _ in profiles(m,r,expect))
        assert surviving > 0
        print(m,r,expect,surviving,"surviving profiles")
    print("PASS: all three unrestricted span reductions.")

if __name__ == "__main__":
    check()

#!/usr/bin/env python3
"""Exact labeled-multiset DP diagnostics for isolated maximal order-p quotients.
No bound or finite search is used in the theorem; this tests the coefficient
identities, profile classification and equality of hole-spike constraints.
"""
from collections import defaultdict
from math import comb


def C(n, r):
    return comb(n, r) if 0 <= r <= n else 0


def projection(p, g, B):
    n, m = 2*p, p*g
    a = next(y for y in range(n) if y % 2 == 1 and y % p == B)
    arr = [[0]*n for _ in range(m)]
    arr[0][0] = 1
    count = 0
    for y in range(n):
        for _ in range(g-(y == 0)-(y == a)):
            count += 1
            for k in range(min(count, m-1), 0, -1):
                prev, cur = arr[k-1], arr[k]
                for x in range(n):
                    cur[x] += prev[(x-y) % n]
    # CRT: y mod 2 is parity; y mod p is the quotient coordinate.
    # Each coset has at least two copies, even the deleted cosets.
    # r_y(k,x) = N(k-1,x-y) - r_y(k-1,x-y).
    rp = [[0]*n for _ in range(n)]
    out = defaultdict(list)
    tested = 0
    for k in range(1, m):
        for y in range(n):
            prev, old = arr[k-1], rp[y]
            rp[y] = [prev[(x-y) % n]-old[(x-y) % n] for x in range(n)]
        if k < 4 or k % 2:
            continue
        for x in range(n):
            tested += 1
            full0 = {rp[y][x] for y in range(2, n, 2)}
            full1 = {rp[y][x] for y in range(1, n, 2) if y != a}
            if len(full0) == len(full1) == 1:
                d0 = rp[0][x]-next(iter(full0))
                d1 = rp[a][x]-next(iter(full1))
                out[k].append((x % p, x % 2, d0, d1))
    return out, tested


def audit(p, g):
    active, n1 = projection(p, g, 1)
    inactive, n2 = projection(p, g, 0)
    h = (p-1)//2
    z = (p-1)//4 if p % 4 == 1 else -(p+1)//4
    joint = []
    spikes = 0
    for k, cases in active.items():
        for T, parity, d0, d1 in cases:
            assert k % p == p-1 and T == h, (p, g, k, T, parity)
            j = ((k+1)//p-1)//2
            A = C(g-2, j)-C(g-2, j-1)
            e = (-1)**parity
            assert d0 == d1 == -e*z*(-1)**j*A
            spikes += 2
            for U, par, f0, f1 in inactive.get(k, []):
                assert U == 0
                if par != parity:
                    continue
                O = p*h*(C(2*g-3, 2*j)-C(2*g-3, 2*j-1))
                E = (-1)**j*h*A
                assert 2*f0 == 2*f1 == -O-e*E
                spikes += 2
                if (d0,d1) == (f0,f1):
                    joint.append((k,T,U,parity))
    for k, cases in inactive.items():
        for T, _, _, _ in cases:
            assert T == 0, (p,g,k,T)
    assert sorted(joint) == [(p*g-1,h,0,0),(p*g-1,h,0,1)]
    return n1+n2, spikes, len(joint)


if __name__ == '__main__':
    cells = [(p,g) for p in (3,5,7,11,13,17,19) for g in (3,5,7,9)]
    cells += [(3,27),(3,81),(5,25),(7,49),(11,11),(13,13),(17,17)]
    totals = [0,0,0]
    for p,g in cells:
        v = audit(p,g)
        totals = [x+y for x,y in zip(totals,v)]
    print('PASS', len(cells), 'cells;', totals[0], 'projected target-size profiles;',
          totals[1], 'hole-spike identities;', totals[2], 'joint centered middle profiles')

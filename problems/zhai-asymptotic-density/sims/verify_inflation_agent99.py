#!/usr/bin/env python3
"""Exact independent Apery-Dijkstra and interval membership checks."""
from heapq import heappop, heappush
from fractions import Fraction

def apery(m, gens):
    ds = [None] * m
    ds[0] = 0
    heap = [(0, 0)]
    while heap:
        cost, r = heappop(heap)
        if ds[r] != cost:
            continue
        for a in gens:
            t = (r + a) % m
            v = cost + a
            if ds[t] is None or v < ds[t]:
                ds[t] = v
                heappush(heap, (v, t))
    assert all(v is not None for v in ds)
    return ds

def verify(q, n, t, membership=False):
    m, a = q*n, q*(n+1)
    b = [0] + [m*t+j for j in range(1, q)]
    gens = [a] + b[1:]
    ds = apery(m, gens)
    assert ds == [b[r % q] + (r//q)*a for r in range(m)]
    c = max(ds) - m + 1
    assert c == q*n*(n+t-1)
    genus = sum((v-r)//m for r,v in enumerate(ds))
    assert genus == q*n*(n-1)//2 + (q-1)*n*t
    L = c - genus
    assert L == q*n*(n-1)//2 + n*t
    for g in [m]+gens:
        others = [x for x in [m]+gens if x != g and x < g]
        if membership:
            reachable = bytearray(g+1)
            reachable[0] = 1
            for i in range(g+1):
                if reachable[i]:
                    for h in others:
                        if i+h <= g:
                            reachable[i+h] = 1
            assert not reachable[g]
    if membership:
        reachable = bytearray(c+m+1)
        reachable[0] = 1
        for i in range(c+m+1):
            if reachable[i]:
                for h in [m]+gens:
                    if i+h <= c+m:
                        reachable[i+h] = 1
        assert not reachable[c-1]
        assert all(reachable[c:])
        assert sum(reachable[:c]) == L
    assert Fraction(L,c) == (Fraction(n-1,2)+Fraction(t,q))/(n+t-1)
    return m

def main():
    cases = residues = membership_cases = 0
    for q in range(2, 13):
        for n in range(2, 36):
            for t in (1, 2, 3, n-1, n, n+1, 3*n, n*n):
                small = q <= 6 and n <= 8 and t <= 12
                residues += verify(q,n,t,small)
                cases += 1
                membership_cases += small
    for q in (3,4,8):
        for n in (100, 300, 1000):
            residues += verify(q,n,n*n)
            cases += 1
    print(f"PASS: {cases} Apery arrays, {residues} residues, {membership_cases} literal membership/minimality cases")

if __name__ == '__main__':
    main()

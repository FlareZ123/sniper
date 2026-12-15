#!/usr/bin/env python3
"""Independent integer-grid replay for equal-cost aligned circle metrics.
The grid is exact for rational parameters: every hybrid distance is grid
shortest distance plus the continuous remainder in [0,1/L).
No finite regression is claimed as a substitute for the analytic theorem.
"""
from fractions import Fraction as F
from math import lcm
from heapq import heappush, heappop
from random import Random


def dijkstra(q, p, edges):
    n = q * p
    dist = [10**30] * n
    dist[0] = 0
    heap = [(0, 0)]
    while heap:
        d, w = heappop(heap)
        if d != dist[w]:
            continue
        r, s = divmod(w, p)
        for dr, ds, c in edges:
            v = ((r + dr) % q) * p + (s + ds) % p
            nd = d + c
            if nd < dist[v]:
                dist[v] = nd
                heappush(heap, (nd, v))
    assert all(v < 10**30 for v in dist)
    return dist


def check(q, x, u):
    # Circumference q, common residue 1, phases u and u+1, equal cost x.
    L = lcm(x.denominator, u.denominator)
    p = q * L
    c = int(x * L)
    U = int(u * L) % p
    dist = dijkstra(q, p, [(0, 1, 1), (1, U, c), (1, U + L, c)])
    # Independent factorization of extra-cycle anchors onto a unit subcircle.
    phi = (q * U) % L
    a = q * c
    f = dijkstra(1, L, [(0, 1, 1), (0, phi, a)])
    b = [a + f[(s - phi) % L] for s in range(L)]
    for n in range(q):
        for ell in range(q):
            for s in range(L):
                z = ell * L + s
                want = n * c + min(s + max(ell - n, 0) * L, b[s])
                assert dist[n * p + (n * U + z) % p] == want, (q, x, u, n, ell, s)
    mu = F(sum(dist), len(dist) * L) + F(1, 2 * L)
    D = F(max(dist) + 1, L)
    ratio = mu / D
    if q >= 3:
        R = F(2, 3) - F(1, 6 * q * q)
        assert ratio <= R, (q, x, u, ratio, R)
        if x != 1:
            assert ratio < R
        else:
            assert ratio == R
    else:
        # ratio <= (3-sqrt(3))/2, checked without floating point.
        assert 3 - 2 * ratio > 0 and (3 - 2 * ratio)**2 >= 3
    return mu, D, len(dist)


def main():
    assert check(2, F(3, 4), F(3, 8))[:2] == (F(71, 64), F(7, 4))
    ncases = nvertices = 0
    for q in range(2, 8):
        for den in (2, 3, 4, 5, 6, 8):
            for i in range(1, den + 2):
                x = F(i, den)
                for j in range(den):
                    # Gauge representative of q*u mod 1.
                    u = F(j, q * den)
                    _, _, n = check(q, x, u)
                    ncases += 1
                    nvertices += n
    rng = Random(1806081)
    for _ in range(180):
        q = rng.randrange(2, 21)
        den = rng.randrange(2, 15)
        x = F(rng.randrange(1, den + 1), den)
        u = F(rng.randrange(den), den * q)
        _, _, n = check(q, x, u)
        ncases += 1
        nvertices += n
    print(f"PASS aligned metrics: {ncases} exact rational cases; {nvertices} grid-state comparisons")
    print("PASS q=2 strict obstruction: mu=71/64, D=7/4, ratio=71/112")


if __name__ == '__main__':
    main()

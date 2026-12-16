#!/usr/bin/env python3
"""Exact finite diagnostic for the periodic-patch theorem (not its proof).

Literal greedy run endpoints, no automaton or assumed denesting formula.
Checks every candidate value interval by its endpoints and transition points.
"""
from bisect import bisect_right
from math import gcd
import argparse
import time


def golomb(r):
    g = [0, 1, 2, 2]
    v = 3
    while len(g) <= r:
        g.extend([v] * g[v])
        v += 1
    return g


class GreedyRuns:
    def __init__(self, r):
        assert r >= 3
        self.r = r
        self.starts = [0, 1, 2, 5]

    def a(self, x):
        if x <= 0:
            return 0
        assert x < self.starts[-1], (x, len(self.starts))
        return bisect_right(self.starts, x) - 1

    def next(self):
        v = len(self.starts) - 1
        length = self.a(v + 1) - self.a(v + 1 - self.r)
        assert length > 0
        self.starts.append(self.starts[-1] + length)

    def through_value(self, v):
        while len(self.starts) <= v + 1:
            self.next()

    def through_index(self, n):
        while self.starts[-1] <= n:
            self.next()

    def L(self, v):
        return self.starts[v + 1] - self.starts[v]


def test(r):
    G = golomb(r)
    M = G[r - 1]
    a = GreedyRuns(r)
    a.through_value(r)
    assert all(a.L(v) == G[v] for v in range(3, r))
    cases = []
    for g in range((7 * M + 7) // 8, 15 * M // 16 + 1):
        vs = [v for v in range(3, r - 1) if G[v] == g]
        if not vs:
            continue
        assert vs == list(range(vs[0], vs[-1] + 1))
        assert len(vs) == G[g]
        A, B = a.starts[vs[0]], a.starts[vs[-1] + 1] - 1
        assert B - A + 1 == g * G[g]
        lo, hi = A + r + g, B - 2 * g
        if hi - lo + 1 >= g:
            cases.append((g, A, B, lo, hi))
    if not cases:
        return M, 0, 0, 0, 0
    a.through_index(max(r * (hi + 1) for _, _, _, _, hi in cases))
    samples = phases = shifts = 0
    for g, A, B, lo, hi in cases:
        m, s = divmod(r, g)
        cs, residues = set(), set()
        for n in range(lo, lo + g):
            C = sum(j * a.L(n - j) for j in range(1, g + 1)) - g
            Cnext = sum(j * a.L(n + 1 - j) for j in range(1, g + 1)) - g
            assert Cnext - C == r - g * a.L(n)
            cs.add(C)
            residues.add(C % g)
            # Checking every constant-piece endpoint proves the whole block by monotonicity.
            indices = {0, r}
            i0 = (-C) % g
            for i in range(i0, r + 1, g):
                indices.add(i)
                if i:
                    indices.add(i - 1)
            for i in indices:
                assert a.a(r * n + i) == a.starts[n] + (i + C) // g, (r,g,n,i)
                samples += 1
            phases += 1
        assert len(cs) == g + 1 - gcd(r, g), (r,g,len(cs))
        assert len(residues) == g // gcd(r, g)
        # Whole child patch is a single arithmetic progression of run boundaries.
        child_lo, child_hi = r * lo, r * (hi + 1) - 1
        C0 = sum(j * a.L(lo - j) for j in range(1, g + 1)) - g
        first = child_lo + (-C0 - 1) % g
        # a(k+1)-a(k)=1 precisely at starts of subsequent runs minus one.
        v0 = a.a(child_lo)
        v1 = a.a(child_hi + 1)
        actual = [a.starts[v] - 1 for v in range(v0 + 1, v1 + 1)]
        assert actual == list(range(first, child_hi + 1, g)), (r,g,lo,hi)
        # Direct shifted alphabet checks whenever a full cycle plus both margins fits.
        for u in (-g-1, -3, 0, 2, g+1):
            base = max(lo, lo - u)
            end = min(hi, hi - u)
            if end - base + 1 < g + 1:
                continue
            for i in (0, r//2, r-1):
                vals = [a.a(r*n+i) - a.starts[n+u] for n in range(base, base+g+1)]
                assert g * len(set(vals)) >= s*(g-s)
                shifts += 1
    return M, len(cases), phases, samples, shifts


if __name__ == '__main__':
    p = argparse.ArgumentParser()
    p.add_argument('orders', type=int, nargs='*', default=[127, 257, 509, 997, 1024, 1601, 2048])
    ns = p.parse_args()
    for r in ns.orders:
        t = time.monotonic()
        print(r, *test(r), f'{time.monotonic()-t:.3f}s', flush=True)

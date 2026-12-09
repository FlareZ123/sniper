#!/usr/bin/env python3
"""Exact rational certificate and small-instance decoder diagnostic."""
from fractions import Fraction as Q
from functools import lru_cache
from itertools import combinations
from math import comb
import random


def parameters(D, b, q):
    p, d = 1 - b, D - 2
    assert 0 < p <= q <= b < 1 and d >= 1
    delta = {1: 1 - p / b, 2: 1 - (p / b)**2}
    A = max(delta[2] * comb(D, 2) * b**D,
            delta[1] * (D - 1) * b**(D - 1))
    lam = 1 / (1 + A)
    assert (D + 1) * b <= D - 1 and D * b <= D - 1
    assert q*q <= p*p + 2*p*b/d and q*q >= lam*b*b
    return p, d, delta, A, lam


def exact_minimal_supports(n, rows):
    def valid(S):
        return all(sum(w for v, w in row if S >> v & 1) != 1 for row in rows)
    mins = []
    for S in sorted(range(1, 1 << n), key=lambda x: (x.bit_count(), x)):
        if valid(S) and not any(S & T == T for T in mins):
            mins.append(S)
    return [S for S in mins if S.bit_count() >= 2]


def diagnostic(n, rows, D, b, q):
    p, d, delta, A, lam = parameters(D, b, q)
    masks = tuple(sum(1 << v for v, _ in row) for row in rows)
    weights = tuple(dict(row) for row in rows)
    totals = [0, 0, 0, 0]
    for F in exact_minimal_supports(n, rows):
        @lru_cache(None)
        def finish(S, B):
            if not S:
                return Q(0)
            if S == F:
                return Q(1)
            violated = [m & ~(S | B) for m, row in zip(masks, rows)
                        if sum(w for v, w in row if S >> v & 1) == 1]
            assert violated, (n, F, S)
            candidates = min(violated, key=int.bit_count)
            if not candidates:
                return Q(0)
            return sum((finish(S | (1 << v), B) for v in range(n)
                        if candidates & F & (1 << v)), Q(0)) / candidates.bit_count()

        @lru_cache(None)
        def scan(i, K, B):
            if i == len(rows):
                totals[3] += 1
                H = F & ~K
                N = n - (K | B).bit_count()
                U = H
                prob = Q(0)
                while True:
                    j = U.bit_count()
                    prob += p**j * b**(N-j) * finish(K | U, B)
                    if not U:
                        break
                    U = (U-1) & H
                return prob
            row, mask, w = rows[i], masks[i], weights[i]
            s = sum(a for v, a in row if K >> v & 1)
            free = mask & ~(K | B)
            k = free.bit_count()
            t = 2 if s == 0 and k >= D else (1 if s == 1 and k >= D-1 else 0)
            if not t:
                return scan(i+1, K, B)
            ids = [v for v in range(n) if free >> v & 1]
            candidates = [sum(1 << v for v in pair) for pair in combinations(ids, t)
                          if t == 1 or any(w[v] == 1 for v in pair)]
            r = lam * delta[t] * b**k
            assert 0 <= 1 - len(candidates)*r <= 1
            prob = (1 - len(candidates)*r) * scan(i+1, K, B)
            tgt = F & free
            if tgt in candidates:
                totals[t] += 1
                prob += r * scan(i+1, K | tgt, B | (free ^ tgt))
            return prob
        value = scan(0, 0, 0)
        assert value >= b**n * lam**len(rows), (n, D, rows, F, value)
        totals[0] += 1
    return totals


def main():
    D = 11
    b, q = Q(529126, 1000000), Q(526392, 1000000)
    p, d, delta, A, lam = parameters(D, b, q)
    C = (1+A)/b
    assert C < Q(191, 100)
    assert C > Q(19, 10)
    print(f"D={D}, C={float(C):.15f} < 1.910, exact checks PASS")
    rng = random.Random(1901412)
    counts = [0, 0, 0, 0]
    for j in range(150):
        n = rng.randrange(5, 10)
        D0 = 4 if j % 2 == 0 else 5
        b0 = q0 = Q(11, 20)
        rows = [tuple((v, rng.choice((1, 1, 1, 2, 3))) for v in range(n)
                      if rng.random() < rng.choice((0.3, 0.6, 0.9))) for _ in range(n)]
        if j % 4 == 0:
            E = {(u, v) for u in range(n) for v in range(u+1, n) if rng.random() < 0.5}
            rows = [tuple((v, 2 if v == u else 1) for v in range(n)
                          if v == u or (min(u,v), max(u,v)) in E) for u in range(n)]
        out = diagnostic(n, rows, D0, b0, q0)
        counts = [a + z for a, z in zip(counts, out)]
    rows = [tuple((v, 1) for v in range(11)), tuple((v, 1) for v in range(1, 12))]
    out = diagnostic(12, rows, D, b, q)
    counts = [a + z for a, z in zip(counts, out)]
    assert counts[1] and counts[2]
    print("targets=%d compatible-single=%d compatible-pair=%d terminal-states=%d PASS" % tuple(counts))


if __name__ == '__main__':
    main()

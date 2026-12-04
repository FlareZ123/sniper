#!/usr/bin/env python3
"""Exact checks for Agent57's sparse degree/outer-block classification.

No numerical or finite-prefix acceptance is used.  The manuscript proves
the identities for all parameters; this script checks polynomial identities,
explicit invariant-cone decompositions, binary realization and exact negative
coefficients over bounded ranges, using only integer arithmetic.
"""

from collections import Counter
from functools import lru_cache
import json


def clean(p):
    return {i: v for i, v in p.items() if v}


def add(*polys):
    p = Counter()
    for q in polys:
        for i, v in q.items():
            p[i] += v
    return clean(p)


def scale(p, c):
    return clean({i: c * v for i, v in p.items()})


def mul(p, q):
    a = Counter()
    for i, v in p.items():
        for j, w in q.items():
            a[i + j] += v * w
    return clean(a)


def shift(p, k):
    return {i + k: v for i, v in p.items()}


def sec(p, L, r):
    return {(i - r) // L: v for i, v in p.items() if i % L == r}


def dilate(p, L):
    return {L * i: v for i, v in p.items()}


def nonnegative(p):
    return all(v >= 0 for v in p.values())


def interval(k):
    return {i: 1 for i in range(k)}


ONE = {0: 1}
F = {0: 1, 1: -1, 2: 1}


def construct(L, a, b, delta):
    S = add(interval(a), {L: -1}, shift(interval(b), 2 * L - b + 1))
    T = {L - 1: 1, L: 1}
    U = add(dilate(S, L), shift(dilate(T, L), L - delta))
    return S, T, U


def coefficient(U, L, n):
    by_residue = [[] for _ in range(L)]
    for j, v in sorted(U.items()):
        by_residue[j % L].append((j, v))

    @lru_cache(None)
    def b(k):
        if k == 0:
            return 1
        return sum(v * b((k - j) // L)
                   for j, v in by_residue[k % L] if j <= k)
    return b(n)


def check_mask(L, a, b, delta, U):
    e = L * L
    mask = mul(interval(L), U)
    assert set(mask.values()) == {1}, (L, a, b, delta, "binary")
    assert sum(mask.values()) == (a + b + 1) * L
    assert max(mask) == 2 * e + L - 1
    expected = {}
    for lo, hi in [(0, a * L - 1), (e - delta, e - 1),
                   (e + L, e + 2 * L - delta - 1),
                   (2 * e - (b - 1) * L, 2 * e + L - 1)]:
        assert lo <= hi
        for i in range(lo, hi + 1):
            assert i not in expected
            expected[i] = 1
    assert mask == expected
    assert {2 * e - i: v for i, v in U.items()} == construct(L, b, a, L - delta)[2]


def check_cone(L, a, b, delta, S, T, U):
    both_long = a >= 3 and b >= 3
    assert both_long or (a >= 3 and b == 2 and
                        (delta <= a - 3 or delta == a - 1))
    G = mul(F, S) if both_long else add(mul(F, S), shift(T, 1))
    R = L - delta
    count = 0
    for P in [ONE, S, G]:
        assert P.get(0, 0) == 1
        for r in range(L):
            transition = sec(mul(P, U), L, r)
            q = sec(P, L, r)
            s = (r - R) % L
            explicit = add(mul(S, q), shift(mul(T, sec(P, L, s)), int(r < R)))
            assert transition == explicit
            if q == F:
                # The only signed first section is absorbed by the second
                # generator.  Its remaining polynomial is nonnegative.
                remainder = add(transition, scale(G, -1))
            else:
                assert nonnegative(q)
                remainder = add(transition, scale(mul(S, q), -1))
            assert nonnegative(remainder), (L, a, b, delta, r, P, remainder)
            count += 1
    # Exact module compatibility, including a shift crossing two radix places.
    for k in [0, 1, L - 1, L, 2 * L + 1]:
        for r in range(L):
            s = (r - k) % L
            h = (k + s - r) // L
            assert h >= 0
            assert sec(mul(shift(G, k), U), L, r) == shift(sec(mul(G, U), L, s), h)
    return count


def run():
    counts = Counter()
    for L in range(6, 20):
        for a in range(2, L):
            for b in range(2, L - a - 1):
                assert a + b + 1 < L
                for delta in range(1, L):
                    S, T, U = construct(L, a, b, delta)
                    check_mask(L, a, b, delta, U)
                    counts["binary_masks_and_reversals"] += 1
                    if a >= 3 and (b >= 3 or delta <= a - 3 or delta == a - 1):
                        counts["cone_transitions"] += check_cone(L, a, b, delta, S, T, U)
                        counts["accepted_cones"] += 1
    for L in range(7, 31):
        for a in range(3, L - 3):
            for delta in range(1, L):
                if delta <= a - 3 or delta == a - 1:
                    continue
                S, T, U = construct(L, a, 2, delta)
                n = a * L**3 if delta >= a else a * L**4 + 2 * L**2
                assert coefficient(U, L, n) == -1, (L, a, delta, n)
                counts["exact_negative_coefficients"] += 1
    print(json.dumps({"status": "PASS", **counts}, indent=2, sort_keys=True))


if __name__ == "__main__":
    run()

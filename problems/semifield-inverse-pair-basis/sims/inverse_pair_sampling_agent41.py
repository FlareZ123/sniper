#!/usr/bin/env python3
"""Exact diagnostics for the inverse-pair sampling proof.

The theorem is analytic; these checks replay the binary quotient incidence
identity and actual inverse matchings in finite fields and Knuth's binary
commutative presemifields. All arithmetic is exact.
"""
from collections import Counter
from itertools import combinations
from random import Random

# Irreducible monic binary polynomials, low to high bits.
MOD = {2: 0b111, 3: 0b1011, 4: 0b10011, 5: 0b100101,
       6: 0b1000011, 7: 0b10000011, 8: 0b100011011,
       9: 0b1000010001, 10: 0b10000001001,
       11: 0b100000000101}


def mul(x, y, n):
    z = 0
    while y:
        if y & 1:
            z ^= x
        y >>= 1
        x <<= 1
        if x >> n:
            x ^= MOD[n]
    return z


def trace(x, n):
    t, y = 0, x
    for _ in range(n):
        t ^= y
        y = mul(y, y, n)
    assert t in (0, 1)
    return t


def product(x, y, n, knuth=False):
    z = mul(x, y, n)
    if knuth:
        w = (x if trace(y, n) else 0) ^ (y if trace(x, n) else 0)
        z ^= mul(w, w, n)
    return z


def solve(columns, target):
    pivots = {}
    for i, x in enumerate(columns):
        a = 1 << i
        while x:
            p = x.bit_length() - 1
            if p not in pivots:
                pivots[p] = x, a
                break
            x ^= pivots[p][0]
            a ^= pivots[p][1]
        else:
            raise AssertionError('not a division multiplication')
    a = 0
    while target:
        p = target.bit_length() - 1
        x, y = pivots[p]
        target ^= x
        a ^= y
    return a


def inverse_matching(n, e, knuth=False):
    pairs, fixed, differences = [], [], set()
    inv = [0] * (1 << n)
    for x in range(1, 1 << n):
        inv[x] = solve([product(x, 1 << j, n, knuth) for j in range(n)], e)
    for x in range(1, 1 << n):
        y = inv[x]
        assert y and inv[y] == x and product(x, y, n, knuth) == e
        if x == y:
            fixed.append(x)
        elif x < y:
            assert x ^ y not in differences
            differences.add(x ^ y)
            pairs.append((x, y))
    assert len(fixed) == 1 and len(pairs) == ((1 << n) - 2) // 2
    return pairs


LINES = sorted({tuple(sorted((x, y, x ^ y)))
                for x, y in combinations(range(1, 16), 2)})
assert len(LINES) == 35


def rank(xs):
    pivots = {}
    for x in xs:
        while x:
            p = x.bit_length() - 1
            if p not in pivots:
                pivots[p] = x
                break
            x ^= pivots[p]
    return len(pivots)


def random_projection(n, k, rng):
    while True:
        rows = [rng.randrange(1 << n) for _ in range(k)]
        if rank(rows) == k:
            return [sum(((x & a).bit_count() & 1) << j
                        for j, a in enumerate(rows)) for x in range(1 << n)]


def check_geometry():
    # Coefficientwise exact incidence identity, including L itself.
    for L in LINES:
        assert sum(not set(L).intersection(M) for M in LINES) == 16
        for M in LINES:
            expected = 1 - len(set(L).intersection(M)) + 2 * (L == M)
            assert expected == int(not set(L).intersection(M))
    return len(LINES) ** 2


def check_projection(pairs, n, projection, k):
    r = 1 << (n - k)
    good = [(projection[x], projection[y]) for x, y in pairs
            if projection[x] and projection[y] and projection[x] != projection[y]]
    G = len(good)
    assert 2 * G >= (1 << n) - 4 * r + 2
    if k != 4:
        return None
    weights = Counter(tuple(sorted((x, y, x ^ y))) for x, y in good)
    inc = {p: sum(weights[L] for L in LINES if p in L) for p in range(1, 16)}
    assert max(inc.values()) <= 2 * r
    ordered_disjoint = 0
    for L in LINES:
        D = sum(weights[M] for M in LINES if not set(L).intersection(M))
        assert D == G - sum(inc[p] for p in L) + 2 * weights[L]
        assert D >= 2 * weights[L] + 1
        ordered_disjoint += weights[L] * D
    assert 35 * ordered_disjoint >= 2 * G * G
    # Every pair has two possible uniformly sampled endpoints.
    assert 4 * ordered_disjoint * 280 >= 9 * ((1 << n) - 1) ** 2
    return 4 * ordered_disjoint, ((1 << n) - 1) ** 2


def main():
    rng = Random(413102)
    checks = 0
    minimum = (1, 1, None)
    for n in range(2, 12):
        for knuth in (False, True) if n >= 3 and n % 2 else (False,):
            targets = list(range(1, 1 << n)) if n <= 5 else [1, rng.randrange(1, 1 << n)]
            for e in targets:
                pairs = inverse_matching(n, e, knuth)
                for k in (2, 4, 6):
                    if k > n:
                        continue
                    for _ in range(8):
                        p = random_projection(n, k, rng)
                        res = check_projection(pairs, n, p, k)
                        checks += 1
                        if res and res[0] * minimum[1] < res[1] * minimum[0]:
                            minimum = (*res, (n, knuth, e))
    print('geometry identities:', check_geometry())
    print('actual matching/projection checks:', checks)
    print('least sampled two-pair probability:', minimum)
    print('PASS (finite diagnostics; no computational theorem dependency)')


if __name__ == '__main__':
    main()

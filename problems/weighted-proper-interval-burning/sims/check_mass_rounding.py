#!/usr/bin/env python3
"""Exact diagnostics for segment-mass rounding. Requires SymPy and the sibling
check_interval_rounding.py (Agent23, blob 91c0ef64dd72c82d7111add92082b23c28d14191).
"""
from collections import defaultdict
from fractions import Fraction as Q
from math import ceil, isqrt
from random import Random
from check_interval_rounding import loads, restrict, sparsify, path_demands


def mean_count(dist):
    return sum(p * len(part) for part, p in dist.items())


def clip(part, a, b):
    return tuple((max(i, a), min(j, b)) for i, j in part if max(i, a) < min(j, b))


def balance(a, b, dist, B, demand):
    M = mean_count(dist)
    K = ceil(M) + 5
    old = loads([(a, b, dist)], B, demand)
    fixed = defaultdict(Q, {p: w for p, w in dist.items() if len(p) == K})
    work = {p: w for p, w in dist.items() if len(p) != K}
    spent = Q(0)
    steps = 0
    s = len(work)
    while work and max(map(len, work)) > K:
        lo, hi = min(work, key=len), max(work, key=len)
        p, q = len(lo), len(hi)
        assert p <= K - 3 and q > K
        for x in range(a + 1, b):
            first = clip(lo, a, x) + clip(hi, x, b)
            if len(first) == K:
                second = clip(hi, a, x) + clip(lo, x, b)
                break
        else:
            raise AssertionError('no discrete intermediate cut')
        assert p < len(second) < q
        delta = len(first) + len(second) - p - q
        assert 0 <= delta <= 2
        w = min(work[lo], work[hi])
        for part in (lo, hi):
            work[part] -= w
            if not work[part]:
                del work[part]
        fixed[first] += w
        if len(second) == K:
            fixed[second] += w
        else:
            work[second] = work.get(second, Q(0)) + w
        spent += w
        steps += 1
        assert spent <= sum(fixed.values()) <= 1
        assert len(work) <= s and steps <= (2 * (b - a) + 1) * max(1, s)
        assert mean_count(fixed) + mean_count(work) <= M + 2 * spent
    for part, w in work.items():
        fixed[part] += w
    ans = dict(fixed)
    assert max(map(len, ans)) <= K
    new = loads([(a, b, ans)], B, demand)
    assert all(v <= u + 2 for u, v in zip(old, new))
    return ans, steps


def mass_chunks(a, b, dist, k):
    mass = [Q(0)] * (b - a)
    for part, w in dist.items():
        for i, j in part:
            mass[i - a] += w
    assert sum(mass) == mean_count(dist)
    left, sofar = a, Q(0)
    for i, value in enumerate(mass, a):
        assert 0 <= value <= 1
        if sofar + value > k:
            assert sofar > k - 1 and left < i
            yield left, i
            left, sofar = i, Q(0)
        sofar += value
    yield left, b


def ceil_sqrt(x):
    z = isqrt(x.numerator // x.denominator)
    return z + (z * z < x)


def round_mass(n, B, initial, demand):
    fixed, fractional = [], [(0, n, dict(initial))]
    start = loads(fractional, B, demand)
    M0 = start[0]
    phases = pivots = balance_steps = 0
    while fractional:
        fixed.extend(b for b in fractional if len(b[2]) == 1)
        fractional = [b for b in fractional if len(b[2]) > 1]
        P = len(fractional)
        M = sum(mean_count(dist) for _, _, dist in fractional)
        if M < 256:
            fixed.extend((a, b, {min(dist, key=len): Q(1)}) for a, b, dist in fractional)
            break
        old = loads(fractional, B, demand)
        k, q = isqrt(M.numerator // (16 * M.denominator)), ceil_sqrt(64 * M)
        children = []
        for a, b, dist in fractional:
            for i, j in mass_chunks(a, b, dist, k):
                sub = restrict(dist, i, j)
                assert mean_count(sub) <= k + 1
                children.append((i, j, sub))
        cuts = len(children) - P
        assert cuts * (k - 1) <= M
        split = loads(children, B, demand)
        assert all(v <= u + cuts for u, v in zip(old, split))
        balanced = []
        for a, b, dist in children:
            new, steps = balance(a, b, dist, B, demand)
            assert max(map(len, new)) <= k + 6
            balanced.append((a, b, new))
            balance_steps += steps
        f = loads(balanced, B, demand)
        assert all(v <= u + 2 * len(children) for u, v in zip(split, f))
        assert f[0] <= 4 * M
        bins = {}
        for r, v in enumerate(f):
            bins.setdefault(v // q, r)
        reps = list(bins.values())
        pivots += sparsify(balanced, reps, demand)
        g = loads(balanced, B, demand)
        assert all(g[r] == f[r] for r in reps)
        assert all(v <= u + q for u, v in zip(f, g))
        next_frac = [dist for _, _, dist in balanced if len(dist) > 1]
        next_M = sum(mean_count(dist) for dist in next_frac)
        assert len(next_frac) <= len(reps)
        assert 128 * next_M <= 45 * M
        assert 256 * len(next_frac)**2 <= 81 * M
        assert (3 * cuts + q)**2 <= 33**2 * M
        fractional = balanced
        phases += 1
    end = loads(fixed, B, demand)
    increase = max(Q(0), max(v - u for u, v in zip(start, end)))
    assert increase**2 <= 88**2 * M0
    part = tuple(seg for a, b, dist in sorted(fixed) for seg in next(iter(dist)))
    assert part[0][0] == 0 and part[-1][1] == n
    assert all(j == k for (_, j), (k, _) in zip(part, part[1:]))
    return phases, pivots, balance_steps, increase


def random_part(rng, n, maxlen):
    a, part = 0, []
    while a < n:
        b = min(n, a + rng.randrange(1, maxlen + 1))
        part.append((a, b))
        a = b
    return tuple(part)


def random_dist(rng, n, lens):
    weights = [rng.randrange(1, 100000) for _ in lens]
    total = sum(weights)
    ans = defaultdict(Q)
    for maxlen, w in zip(lens, weights):
        ans[random_part(rng, n, maxlen)] += Q(w, total)
    return dict(ans)


def main():
    rng = Random(2313)
    direct_steps = 0
    for _ in range(100):
        n = rng.randrange(20, 350)
        demand = path_demands([rng.randrange(1, 5) for _ in range(n)])
        init = random_dist(rng, n, [1, 2, 3, 5, 9, 17, n // 2, n])
        B = 1 + max(demand(a, b) for p in init for a, b in p)
        _, s = balance(0, n, init, B, demand)
        direct_steps += s
    phases = pivots = balance_steps = 0
    largest = Q(0)
    trials = 0
    for n in (63, 256, 511, 1024, 2048):
        for _ in range(6):
            demand = path_demands([rng.randrange(1, 5) for _ in range(n)])
            init = random_dist(rng, n, [1, 1, 2, 2, 3, 8, 24, 80])
            B = 1 + max(demand(a, b) for p in init for a, b in p)
            a, b, c, inc = round_mass(n, B, init, demand)
            phases += a
            pivots += b
            balance_steps += c
            largest = max(largest, inc)
            trials += 1
    print(f'PASS 100 direct balance trials, {direct_steps} pair splices; {trials} mass-rounding trials, {phases} phases, {pivots} pivots, {balance_steps} pair splices; max load increase {largest}')

if __name__ == '__main__':
    main()

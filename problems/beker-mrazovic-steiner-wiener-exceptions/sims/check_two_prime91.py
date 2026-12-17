#!/usr/bin/env python3
"""Exact regression for the two-prime Steiner--Wiener obstruction.
The finite checks are not a substitute for the unbounded manuscript.
"""
from itertools import product
from math import comb, isqrt
from random import Random


def choose(n, k):
    return comb(n, k) if 0 <= k <= n else 0


def check_forest(parents):
    n = len(parents) + 1
    size = [1] * n
    for v in range(n - 1, 0, -1):
        size[parents[v - 1]] += size[v]
    checks = 0
    for q in range(2, n + 2):
        for r in range(1, q):
            selected = {v for v in range(1, n) if size[v] % q == r}
            # Independently build the inclusion forest of selected subtrees.
            children = {v: [] for v in selected}
            roots = []
            for v in selected:
                u = parents[v - 1]
                while u and u not in selected:
                    u = parents[u - 1]
                if u in selected:
                    children[u].append(v)
                else:
                    roots.append(v)
            residual = {v: size[v] - sum(size[u] for u in children[v])
                        for v in selected}
            total_charge = 0
            for v in selected:
                d = len(children[v]); t = residual[v]
                charge = t + (d - 1) * r
                assert t > 0 and charge % q == 0
                assert charge >= (q if d else 0)
                if not d:
                    assert t >= r
                total_charge += charge
            mass = sum(residual.values())
            assert mass == sum(size[v] for v in roots) <= n
            assert total_charge == mass - r * len(roots)
            assert len(selected) * r * q <= n * (r + q)
            checks += 1
    return checks


def check_lucas(p, q):
    D = q - p
    k = p - 1
    count = 0
    for x in range(4 * q + 1):
        assert choose(x, k) % p == int(x % p == p - 1)
        j = q - 1 - x % q
        lift = (-1) ** (D - j) * comb(D, j) if j <= D else 0
        assert choose(x, k) % q == lift % q
        count += 1
    assert sum(comb(D, j) for j in range(D + 1)) == 2 ** D
    return count


def check_order(p, D, n):
    q = p + D
    m, h = divmod(n, p)
    assert p >= 4 * (D + 1) and m >= max(20, 2 * (D + 2))
    assert 128 * (2 ** D) * n <= p * p
    if h != p - 1 and 2 * (h + 1) > 3 * m:
        r = h + 1
        # Exact rational upper bound n/r+n/(p-1)+2n/p <= 3p/4.
        num = n * ((p - 1) * p + r * p + 2 * r * (p - 1))
        den = r * (p - 1) * p
        assert 4 * num <= 3 * p * den
        return 0
    H = n % q
    s = D * m
    assert 4 * s <= p and 2 * m <= s
    if h == p - 1:
        assert H == h - s
    else:
        assert H == q + h - s
    assert q <= 2 * H and H <= p - 2
    for j in {0, D, D // 2}:
        assert q <= 2 * (H + 1 + j) < 2 * q
        assert q <= 2 * (q - 1 - j) < 2 * q
    # 8*n*2**D/q <= q/16.
    assert 128 * n * (2 ** D) <= q * q
    return 1


def is_prime(n):
    return n >= 2 and all(n % d for d in range(2, isqrt(n) + 1))


def main():
    forest_checks = 0
    forest_count = 0
    for n in range(1, 9):
        for parents in product(*(range(v) for v in range(1, n))):
            forest_checks += check_forest(parents)
            forest_count += 1
    rng = Random(910127)
    for _ in range(100):
        n = rng.randrange(9, 45)
        forest_checks += check_forest(tuple(rng.randrange(v) for v in range(1, n)))
        forest_count += 1
    lucas_checks = 0
    primes = [p for p in range(5, 151) if is_prime(p)]
    for i, p in enumerate(primes):
        for q in primes[i + 1:]:
            lucas_checks += check_lucas(p, q)
    cases = [0, 0]
    # Synthetic large parameters test only the integer coverage inequalities,
    # for which primality is irrelevant. Include the full published gap 246.
    for D in (2, 4, 6, 10, 20, 80, 246):
        p = 128 * (2 ** D) * max(100, 8 * (D + 2)) + 1
        cap = p * p // (128 * 2 ** D)
        lo = cap // 2 + 1
        ms = {lo // p, lo // p + 1, cap // p - 1, cap // p}
        ms.update(rng.randrange(lo // p, cap // p + 1) for _ in range(30))
        for m in ms:
            h0 = (3 * m - 2) // 2
            hs = {0, 1, p - 2, p - 1, h0 - 1, h0, h0 + 1,
                  h0 + 2, lo % p, cap % p}
            hs.update(rng.randrange(p) for _ in range(30))
            for h in hs:
                n = m * p + h
                if 0 <= h < p and lo <= n <= cap:
                    cases[check_order(p, D, n)] += 1
    # A real bounded-gap pair: exhaust every feasible order in its half-window.
    # p is chosen at runtime, rather than assuming a conjectural twin prime.
    p = next(p for p in range(50001, 52000, 2)
             if is_prime(p) and is_prime(p + 2))
    cap = p * p // 512
    for n in range(cap // 2 + 1, cap + 1):
        cases[check_order(p, 2, n)] += 1
    assert all(cases)
    print(f"PASS: {forest_count} rooted trees, {forest_checks} laminar checks, "
          f"{lucas_checks} exact Lucas checks, {cases[0]} primary and "
          f"{cases[1]} secondary order checks; real pair ({p},{p+2})")


if __name__ == '__main__':
    main()

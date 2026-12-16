"""Exact finite remainder for the intermediate-direction C_(p^E) theorem.

No numerical approximations. The manuscript proves all parameter ranges
outside the explicitly generated finite profile set. The only failed
sufficient margins have n=27; the literal subset DP settles all of them.
"""
from math import comb


def C(n, k):
    return comb(n, k) if 0 <= k <= n else 0


def residues(p, s):
    for r in range(p):
        if r == 0 or (r == 1 and p >= 5):
            good = s % p in (0, 2)
        elif r == p - 2 or (r == p - 3 and p >= 5):
            good = s % p in (p - 1, (p - 3) % p)
        elif r == p - 1:
            good = s % p == p - 1
        else:
            good = False
        if good:
            yield r


def low(p, h, s, r):
    b0 = r * (r + 1) // 2
    b2 = (p - 2 - r) * (p - 1 - r) // 2
    b1 = p * (p - 1) - b0 - b2
    return b0 * C(h - 3, s) - b1 * C(h - 3, s - 1) + b2 * C(h - 3, s - 2)


def higher(p, h, s, r):
    n, k = p * h, p * s + r
    q, total = p * p, 0
    while q <= n and q // p <= k:
        m, g = n // q, q // p
        for u in range(1, min(p - 1, k // g) + 1):
            d = k - u * g
            co = d + 1 if m == 1 else min(q, d + 1) * C(m - 2, d // q)
            total += g * co
        q *= p
    return total


def scan_margins():
    fails, count, by = [], 0, {}
    for p in (3, 5, 7, 11):
        h = p * p
        while h < 2048:
            for s in range(2, (h - 1) // 2 + 1):
                if (p >= 5 and h >= 140 and s >= 10) or (p == 3 and h >= 243 and s >= 12):
                    continue
                for r in residues(p, s):
                    k = p * s + r
                    if k > (p * h - 3) // 2:
                        continue
                    margin = 15 * (abs(low(p, h, s, r)) - higher(p, h, s, r)) - 8 * k * (k + 1)
                    count += 1
                    by[p, h] = by.get((p, h), 0) + 1
                    if margin <= 0:
                        fails.append((p, h, s, r))
            h *= p
    assert count == 363
    assert fails == [(3, 9, 2, 0), (3, 9, 2, 1), (3, 9, 2, 2), (3, 9, 3, 0), (3, 9, 3, 1)]
    print('PASS margins:', count, 'profiles; remaining', fails, 'per-order counts', by)


def triangle(q, k, x, y, a=3):
    return sum((t * y + (k - t - 2 * j) * a - x) % q == 0
               for t in range(1, k + 1) for j in range(k - t + 1))


def character_contrast(k, x, y):
    return sum((-1) ** l * C(27 // q, l) *
               (q * triangle(q, k - q * l, x, y) -
                (q // 3) * triangle(q // 3, k - q * l, x, y))
               for q in (3, 9, 27) for l in range(k // q + 1))


def exact_tail():
    n, a = 27, 3
    universe = [y for y in range(n) if y not in (a, n - a)]
    ks = range(6, 11)
    maxk = max(ks)
    dp = [[0] * n for _ in range(maxk + 1)]
    dp[0][0] = 1
    for y in universe:
        for k in range(maxk, 0, -1):
            for x in range(n):
                dp[k][x] += dp[k - 1][(x - y) % n]
    for k in range(maxk + 1):
        assert sum(dp[k]) == comb(n - 2, k)
    incid = {}
    for y in universe:
        minus = [[0] * n for _ in range(maxk)]
        minus[0][0] = 1
        for k in range(1, maxk):
            for x in range(n):
                minus[k][x] = dp[k][x] - minus[k - 1][(x - y) % n]
                assert minus[k][x] >= 0
        incid[y] = {(k, x): minus[k - 1][(x - y) % n] for k in ks for x in range(0, n, a)}
    checks = 0
    for k in ks:
        for x in range(0, n, a):
            cs = [incid[y][k, x] for y in universe]
            assert sum(cs) == k * dp[k][x]
            assert min(cs) < max(cs), (k, x, cs)
            f0 = character_contrast(k, x, 0)
            assert any(character_contrast(k, x, y) != f0 for y in (1, 2))
            for y in universe:
                assert character_contrast(k, x, y) - f0 == n * (-1) ** (k - 1) * (incid[y][k, x] - incid[0][k, x])
                checks += 1
    print('PASS C27:', len(ks) * len(range(0, n, a)), 'literal singleton profiles;', checks, 'exact character/DP contrasts')


if __name__ == '__main__':
    scan_margins()
    exact_tail()

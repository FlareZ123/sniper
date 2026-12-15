#!/usr/bin/env python3
"""Exact regressions for the Pell/conjugate-orbit reduction of B(a)+B(b)=D."""
from collections import defaultdict


def binom4(n: int) -> int:
    return (n + 1) * (n + 2) * (n + 3) * (n + 4) // 24


def pell_coordinates(a: int, b: int):
    assert 0 <= a <= b
    t = a + b + 5
    v = b - a
    x = 4 * t * t - 5
    y_num = 3 * t * t + v * v - 5
    assert y_num % 2 == 0
    y = y_num // 2
    d = binom4(a) + binom4(b)
    assert x * x - 8 * y * y == -(384 * d + 7)
    assert x % 8 in (3, 7)
    return d, t, v, x, y


def factorization(n: int):
    out = {}
    d = 2
    while d * d <= n:
        while n % d == 0:
            out[d] = out.get(d, 0) + 1
            n //= d
        d += 1
    if n > 1:
        out[n] = out.get(n, 0) + 1
    return out


def pell_ideal_bound(n: int) -> int:
    assert n > 0 and n % 2 == 1
    count = 1
    for p, exponent in factorization(n).items():
        if p % 8 in (3, 5):
            if exponent % 2:
                return 0
        else:
            assert p % 8 in (1, 7)
            count *= exponent + 1
    return count


def same_unit_orbit(x1: int, y1: int, x2: int, y2: int) -> bool:
    norm = x1 * x1 - 8 * y1 * y1
    assert norm < 0
    na = x2 * x1 - 8 * y2 * y1
    nb = y2 * x1 - x2 * y1
    if na % norm or nb % norm:
        return False
    a, b = na // norm, nb // norm
    return a * a - 8 * b * b == 1 and a > 0


def same_conjugate_orbit(x1: int, y1: int, x2: int, y2: int) -> bool:
    n = -(x1 * x1 - 8 * y1 * y1)
    na = x2 * x1 + 8 * y2 * y1
    nb = x2 * y1 + y2 * x1
    if na % n or nb % n:
        return False
    a, b = na // n, nb // n
    return a * a - 8 * b * b == 1 and a > 0


def check_same_orbit_step():
    aa, bb = 17, 6
    for _ in range(1, 25):
        assert aa * aa - 8 * bb * bb == 1
        assert bb >= 6 and aa < 3 * bb
        assert (5 * (4 * bb - aa + 1)) % 4 == 0
        for t in range(5, 25):
            for v in range(0, t - 4):
                v2_sq = (-bb * t * t + (aa - 3 * bb) * v * v
                         + 5 * (4 * bb - aa + 1) // 4)
                assert v2_sq < 0
        aa, bb = 17 * aa + 48 * bb, 6 * aa + 17 * bb


def check_conjugate_orbit_steps():
    aa, bb = 3, 1
    for n in range(1, 25):
        assert aa * aa - 8 * bb * bb == 1
        for t in range(5, 25):
            for v in range(0, t - 4):
                t2_sq_num = 4 * ((-aa + 3 * bb) * t * t + bb * v * v) + 5 * (aa - 4 * bb + 1)
                v2_sq_num = 4 * ((6 * aa - 17 * bb) * t * t + (aa - 3 * bb) * v * v) + 5 * (20 * bb - 7 * aa + 1)
                if n == 1:
                    assert t2_sq_num == 4 * v * v
                    assert v2_sq_num == 4 * t * t
                    assert t >= v + 5
                elif n == 2:
                    assert t2_sq_num % 4 == 2
                else:
                    assert v2_sq_num < 0
        aa, bb = 3 * aa + 8 * bb, aa + 3 * bb


def check_bounded_orbit_uniqueness(limit: int = 200):
    by_d = defaultdict(list)
    for a in range(limit + 1):
        for b in range(a, limit + 1):
            d, t, v, x, y = pell_coordinates(a, b)
            by_d[d].append((a, b, t, v, x, y))
    comparisons = 0
    for entries in by_d.values():
        for i in range(len(entries)):
            for j in range(i):
                comparisons += 1
                e1, e2 = entries[j], entries[i]
                assert not same_unit_orbit(e1[4], e1[5], e2[4], e2[5])
                assert not same_unit_orbit(e2[4], e2[5], e1[4], e1[5])
                assert not same_conjugate_orbit(e1[4], e1[5], e2[4], e2[5])
                assert not same_conjugate_orbit(e2[4], e2[5], e1[4], e1[5])
    return len(by_d), comparisons


def main():
    for n in range(500):
        q = n * n + 5 * n + 5
        assert 24 * binom4(n) == q * q - 1
    check_same_orbit_step()
    check_conjugate_orbit_steps()
    levels, comparisons = check_bounded_orbit_uniqueness()
    d = 1821
    n = 384 * d + 7
    assert n == 699271 and n % 8 == 7
    assert pell_ideal_bound(n) == 2
    assert pell_ideal_bound(175) == 2  # 5^2 is inert; 7 splits.
    assert pell_ideal_bound(35) == 0   # inert 5 has odd valuation.
    for d_bad in (7, 12, 17, 22):
        n_bad = 384 * d_bad + 7
        assert factorization(n_bad).get(5) == 1
        assert pell_ideal_bound(n_bad) == 0
    assert all(n % p for p in range(2, 837))
    assert binom4(0) + binom4(12) == d
    assert pell_coordinates(0, 12)[3:] == (1151, 503)
    m = 12 * d + 1
    assert m == 21853 == 13 * 41 * 41
    gaussian_P = (1 + 1) * (2 + 1)
    assert (gaussian_P + 1) // 2 == 3
    print(f"PASS: binomial identities; 24 same-orbit and 24 conjugate-unit powers; "
          f"{levels} levels; {comparisons} exact same-level orbit comparisons; ideal counts; D=1821")


if __name__ == "__main__":
    main()

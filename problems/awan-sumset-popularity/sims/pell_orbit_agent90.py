#!/usr/bin/env python3
"""Exact regressions for the Pell-orbit reduction of B(a)+B(b)=D."""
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


def same_pell_orbit(x1: int, y1: int, x2: int, y2: int) -> bool:
    """Exact test whether (x2,y2)/(x1,y1) is a norm-one unit."""
    norm = x1 * x1 - 8 * y1 * y1
    assert norm < 0
    na = x2 * x1 - 8 * y2 * y1
    nb = y2 * x1 - x2 * y1
    if na % norm or nb % norm:
        return False
    a, b = na // norm, nb // norm
    return a * a - 8 * b * b == 1 and a > 0


def check_unit_step_formula():
    # (17+6 sqrt(8))^k = A+B sqrt(8), k>=1.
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


def check_bounded_orbit_uniqueness(limit: int = 120):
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
                assert not same_pell_orbit(e1[4], e1[5], e2[4], e2[5])
                assert not same_pell_orbit(e2[4], e2[5], e1[4], e1[5])
    return len(by_d), comparisons


def main():
    for n in range(500):
        q = n * n + 5 * n + 5
        assert 24 * binom4(n) == q * q - 1
    check_unit_step_formula()
    levels, comparisons = check_bounded_orbit_uniqueness()

    # D=1821: N=384D+7 is prime and 7 mod 8; the Pell ideal bound is 2.
    d = 1821
    n = 384 * d + 7
    assert n == 699271 and n % 8 == 7
    assert all(n % p for p in range(2, 837))
    assert binom4(0) + binom4(12) == d
    assert pell_coordinates(0, 12)[3:] == (1151, 503)

    # 12D+1 = 13*41^2, so the existing Gaussian divisor bound is 3.
    m = 12 * d + 1
    assert m == 21853 == 13 * 41 * 41
    gaussian_P = (1 + 1) * (2 + 1)
    assert (gaussian_P + 1) // 2 == 3

    print(f"PASS: binomial identities; 24 Pell-unit powers; {levels} levels; "
          f"{comparisons} exact orbit comparisons; D=1821 comparison")


if __name__ == "__main__":
    main()

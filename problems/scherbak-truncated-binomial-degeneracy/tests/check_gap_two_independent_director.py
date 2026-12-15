"Independent exact audit of the defect-two divisor parametrization.

This checker uses prime-factor exponent expansion for divisors, then compares
that parametrization against a direct scan of all omitted-index pairs using
only the reduced run equation. It is not a proof of the general divisor bound.
"""
from itertools import product
from math import isqrt


def factor(n):
    out = []
    p = 2
    while p * p <= n:
        if n % p == 0:
            e = 0
            while n % p == 0:
                n //= p
                e += 1
            out.append((p, e))
        p = 3 if p == 2 else p + 2
    if n > 1:
        out.append((n, 1))
    return out


def square_divisors(n):
    powers = [(p, 2 * e) for p, e in factor(n)]
    ds = [1]
    for p, e in powers:
        old = ds
        ds = []
        q = 1
        for _ in range(e + 1):
            ds.extend(x * q for x in old)
            q *= p
    return ds


def divisor_flags(d):
    flags = set()
    for r in range(3, d - 2):
        n = r * (r + 2)
        K = n * n
        for h in square_divisors(n):
            if h > r * r - 4 or (r * r - h) % 4:
                continue
            ell = (r * r - h) // 4
            if ell < 1:
                continue
            q, rem = divmod(K // h - r * r, 4)
            if rem or not (r + ell + 2 <= q <= d):
                continue
            assert h * (4 * q + r * r) == K
            assert r * r * (q - r - 1) == ell * (r * r + 4 * q)
            holes = (d - q, d - q + r + 1)
            assert 0 <= holes[0] < holes[1] < d
            assert holes not in flags
            flags.add(holes)
    return flags


def direct_run_flags(d):
    flags = set()
    for u in range(d):
        for v in range(u + 1, d):
            r = v - u - 1
            if r < 3:
                continue
            D = d - u
            numerator = r * r * (D - r - 1)
            denominator = r * r + 4 * D
            ell, rem = divmod(numerator, denominator)
            if rem == 0 and 1 <= ell <= D - r - 2:
                flags.add((u, v))
    return flags


def ceil_cube_root(g):
    s = 2
    while s ** 3 < g:
        s += 1
    return s


def check_cubic_witness(g):
    s = ceil_cube_root(g)
    r, ell = 2 * s, s * (s - 1)
    k, d0 = s * s + s, s ** 3 + s * s + s
    N0 = d0 - g
    assert (s - 1) ** 3 < g <= s ** 3
    assert k <= N0 <= d0 - 2
    assert N0 <= 4 * s * s - 2 * s
    A, B, delta = s * s + s + 1, s * s - s, s ** 3
    assert A + B - 1 == 2 * s * s
    assert A * B == s * (s ** 3 - 1)
    # The normalized residual is (1+t/s)^2: both value and derivative vanish.
    assert delta * (delta - 1) - 2 * s * s * s * (delta - 1) + A * B * s * s == 0
    assert 2 * s * s * (delta - 1) - 2 * A * B * s == 0
    assert r * r * (d0 - r - 1) == ell * (r * r + 4 * d0)


if __name__ == "__main__":
    comparisons = 0
    for d in range(8, 501):
        direct = direct_run_flags(d)
        if d in {8, 9, 10, 20, 40, 60, 100, 150, 200, 300, 400, 500}:
            via_divisors = divisor_flags(d)
            assert direct == via_divisors, (d, sorted(direct ^ via_divisors)[:10])
            print(f"d={d}: exact direct/divisor agreement, C(d)={len(direct)}")
        comparisons += d * (d - 1) // 2
    print(f"direct omitted-pair scan: {comparisons} pairs across d=8..500")
    for g in range(2, 100001):
        check_cubic_witness(g)
    print("cubic-gap exact identities and threshold: 99,999 defects PASS")

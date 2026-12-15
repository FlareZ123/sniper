#!/usr/bin/env python3
"""Finite regression for the exact bounded-gap divisor selector (not the compactness proof)."""
from math import gcd, lcm, isqrt


def smooth_part(D, M):
    s, u = 1, D
    while (g := gcd(u, M)) > 1:
        s, u = s * g, u // g
    assert s * u == D and gcd(u, M) == 1
    return s


def selector(A, B, D):
    M = 2 * A
    units = [t for t in range(1, M + 1) if gcd(t, M) == 1]
    L = lcm(*units)
    assert D > 0 and D % (2 * M * L) == 0
    g = gcd(B, M)
    s = smooth_part(D, M)
    assert s % g == 0
    d0 = s // g
    assert d0 % 2 == 0 and D % d0 == 0
    q = D // d0
    assert gcd(q, M) == g
    t = next(t for t in units if (B * t - q) % M == 0)
    assert q % t == 0
    d = d0 * t
    assert D % d == 0 and d % 2 == 0
    assert (D // d - B - A * d) % M == 0
    m = (D // d - B - A * d) // M
    assert D == d * (2 * A * m + A * d + B)
    assert d <= M * s // g
    return d, m


def main():
    total = 0
    for A in range(1, 41):
        M = 2 * A
        L = lcm(*(t for t in range(1, M + 1) if gcd(t, M) == 1))
        for B in range(-2 * A - 2, 2 * A + 3):
            for k in (1, 2, 3, 5, 6, 11, M, M*M, M*M+1):
                D = 2*M*L*k
                d, m = selector(A, B, D)
                # Direct identity independent of the factored expression.
                P = lambda n: A*n*n + B*n - 17
                assert P(m+d) - P(m) == D
                # Enlarge only the M-coprime part: the gap remains bounded.
                S = smooth_part(D, M)
                factor = 1 + M * (M*S+abs(B)+100)**4
                DD = D * factor
                dd, mm = selector(A, B, DD)
                assert smooth_part(DD, M) == S
                assert dd <= M*S//gcd(B, M)
                F = isqrt(DD) + 10
                assert mm >= F and P(mm+dd)-P(mm) == DD
                total += 1
    print(f"PASS: {total} exact selector cases and {total} fixed-smooth-part cutoff enlargements")


if __name__ == '__main__':
    main()

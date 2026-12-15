#!/usr/bin/env python3
"""Independent hole-discriminant versus CRT-lane cross-check (no factor-ratio code)."""
from collections import Counter
from fractions import Fraction
from math import gcd, isqrt

D_MAX = 500
P_MAX = 50

def direct_holes():
    rows = Counter()
    for D in range(1, D_MAX + 1):
        for r in range(1, D - 2):
            numerator = r * r * (D - r - 1)
            denominator = r * r + 4 * D
            if numerator % denominator:
                continue
            ell = numerator // denominator
            if not (1 <= ell <= D - r - 2):
                continue
            delta = D - r - ell
            assert delta >= 2
            assert (r * r - 4 * ell) * (4 * D + r * r) == r * r * (r + 2) ** 2
            root = Fraction(r + 2 * ell, r + 2 * ell + 2 * delta)
            if root.denominator <= P_MAX:
                rows[(D, r, ell, root)] += 1
    return rows

def crt_lanes():
    rows = Counter()
    for p in range(2, P_MAX + 1):
        for q in range(1, p):
            if gcd(p, q) != 1:
                continue
            h, n = p - q, p * q
            for e in (1, 2):
                if e == 2 and (p % 2 == 0 or q % 2 == 0 or (p + q) % 4 != 0):
                    continue
                lo = (q * e) // h + 1
                radicand = e * e * (p * p + 4 * q * h * D_MAX)
                hi = (isqrt(radicand) - p * e) // (2 * h)
                for a in range(lo, hi + 1):
                    if e == 2 and a % 2 == 0:
                        continue
                    if (a * (a + e)) % n:
                        continue
                    d_num = h * a * a + p * e * a
                    d_den = q * e * e
                    ell_num = h * a * a - q * e * a
                    ell_den = p * e * e
                    assert d_num % d_den == 0
                    assert ell_num % ell_den == 0
                    D, ell = d_num // d_den, ell_num // ell_den
                    r = 2 * a // e
                    delta = D - r - ell
                    assert D <= D_MAX and ell >= 1 and delta >= 2
                    root = Fraction(q, p)
                    rows[(D, r, ell, root)] += 1
    return rows

def main():
    direct = direct_holes()
    crt = crt_lanes()
    if direct != crt:
        missing = direct - crt
        extra = crt - direct
        raise AssertionError(f"direct/CRT mismatch: missing={list(missing.items())[:10]}, extra={list(extra.items())[:10]}")
    print(f"PASS: independent direct-hole and CRT-lane multisets agree for {sum(direct.values())} flags")
    print(f"PASS: D <= {D_MAX}, reduced root denominator <= {P_MAX}, both parity lanes and all admissible residues")
    print(f"Distinct roots: {len({key[3] for key in direct})}; largest checked D: {max((key[0] for key in direct), default=0)}")

if __name__ == "__main__":
    main()

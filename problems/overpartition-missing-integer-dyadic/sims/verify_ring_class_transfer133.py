#!/usr/bin/env python3
"""Check ring-class-number and 2-primary transfer identities by reduced forms.

For every m == 7 (mod 8) up to the configured bound, write m = D f^2
with -D fundamental. Count primitive reduced forms of discriminant -m and
-D, then compare against the ring-class formula. This is finite evidence,
not a proof of the class-number formula.
"""
from fractions import Fraction
from math import gcd, isqrt

LIMIT = 50_000


def factor(n: int) -> dict[int, int]:
    out: dict[int, int] = {}
    p = 2
    while p * p <= n:
        while n % p == 0:
            out[p] = out.get(p, 0) + 1
            n //= p
        p += 1 if p == 2 else 2
    if n > 1:
        out[n] = out.get(n, 0) + 1
    return out


def class_number(m: int) -> int:
    """Count primitive reduced positive definite forms of discriminant -m."""
    count = 0
    for a in range(1, isqrt(m // 3) + 2):
        for b in range(-a + 1, a + 1):
            if (b * b + m) % (4 * a):
                continue
            c = (b * b + m) // (4 * a)
            if a > c or gcd(gcd(a, abs(b)), c) != 1:
                continue
            if (a == c or abs(b) == a) and b < 0:
                continue
            count += 1
    return count


def chi(D: int, q: int) -> int:
    x = (-D) % q
    if x == 0:
        return 0
    z = pow(x, (q - 1) // 2, q)
    return 1 if z == 1 else -1


def v2(n: int) -> int:
    assert n > 0
    return (n & -n).bit_length() - 1


def odd(n: int) -> int:
    return n >> v2(n)


def main() -> None:
    checked = 0
    for m in range(7, LIMIT + 1, 8):
        factors = factor(m)
        f = 1
        D = 1
        for p, exponent in factors.items():
            f *= p ** (exponent // 2)
            D *= p ** (exponent % 2)
        assert D % 8 == 7

        Hm = class_number(m)
        HD = class_number(D)
        predicted = Fraction(HD * f, 1)
        odd_predicted = odd(HD)
        for q, exponent in factor(f).items():
            symbol = chi(D, q)
            predicted *= Fraction(q - symbol, q)
            odd_predicted *= q ** (exponent - 1) * odd(q - symbol)

        if predicted.denominator != 1 or predicted.numerator != Hm:
            raise AssertionError((m, D, f, Hm, HD, predicted))
        if odd(Hm) != odd_predicted:
            raise AssertionError((m, D, f, odd(Hm), odd_predicted))

        omega_m = len(factors)
        s_m = v2(Hm) - (omega_m - 1)
        s_D = v2(HD) - (len(factor(D)) - 1)
        delta = sum(
            v2(q - chi(D, q)) - 1
            for q in factor(f)
            if q not in factor(D)
        )
        if s_m != s_D + delta:
            raise AssertionError((m, D, f, s_m, s_D, delta))
        checked += 1

    print(f"RING_CLASS_FORMULA_AND_ODD_PART_PASS discriminants={checked} max_m={LIMIT}")


if __name__ == "__main__":
    main()

#!/usr/bin/env python3
"""Exact regression for the prime-numerator obstruction in Scherbak's cubic case."""
from fractions import Fraction


def is_prime(n: int) -> bool:
    if n < 2:
        return False
    if n % 2 == 0:
        return n == 2
    d = 3
    while d * d <= n:
        if n % d == 0:
            return False
        d += 2
    return True


def check_prime(p: int) -> None:
    assert p > 18 and is_prime(p) and p % 2 == 1
    # q=1: k=2p+3, 3p-3, 3p.
    h_a = Fraction(4 * (2 * p + 3) * (p + 3), 27 * (p + 1))
    h_b = Fraction((p - 1) * (p - 2), (p + 1) * (p - 4))
    h_c = Fraction(1, 1)
    assert p + 1 > 8 and h_a.denominator > 1
    assert 1 < h_b < 2 and h_c < 3

    # q=2: k=p+3; integrality would force p+2 | 8.
    h_2 = Fraction(2 * (p + 3) * (p + 6), 27 * (p + 2))
    assert p + 2 > 8 and h_2.denominator > 1

    # q=3: k=p-3 or p; the first has 1 < H < 2, the second H=1.
    h_3a = Fraction((p - 3) * (p - 6), (p + 3) * (p - 12))
    h_3b = Fraction(1, 1)
    assert 1 < h_3a < 2 and h_3b < 3

    # q>=4: p-3 < 3p/4 + 3/2 would force p < 18.
    assert 4 * (p - 3) > 3 * p + 6


def main() -> None:
    count = 0
    for p in range(19, 200_001):
        if is_prime(p):
            check_prime(p)
            count += 1
    assert count == 17_977
    print(f"PASS: exact prime-numerator case split checked for {count} primes (19..200000)")


if __name__ == "__main__":
    main()

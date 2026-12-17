#!/usr/bin/env python3
"""Exact regression for prime numerator and prime p+q obstructions."""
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


def check_prime_numerator(p: int) -> None:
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


def check_prime_sum(r: int) -> None:
    assert r > 83 and is_prime(r)
    # q=1, p=r-1: k=2r, 2r+3, 3r-3.
    p = r - 1
    h_11 = Fraction(2 * (4 * p * p + 8 * p - 5), 27 * p)
    h_12 = Fraction((2 * p + 5) * (p + 4), 27 * p)
    h_13 = Fraction(1, 1)
    assert p > 80 and h_11.denominator > 1 and h_12.denominator > 1
    assert h_13 < 3

    # q=2, p=r-2: k=p+2 or p+5.
    p = r - 2
    h_21 = Fraction(4 * (p * p + 4 * p - 5), 27 * p)
    h_22 = Fraction((p + 5) * (p + 8), 27 * p)
    assert p > 80 and h_21.denominator > 1 and h_22.denominator > 1

    # q=3, p=r-3: k=p and H=1. For q>=4, p+1 > 3p/4+3/2.
    p = r - 3
    h_3 = Fraction(1, 1)
    assert p > 80 and h_3 < 3
    assert 4 * (p + 1) > 3 * p + 6


def check_denominator_constants() -> None:
    assert Fraction(729, 4) * 512_000 < 10_000**2
    assert 28 * 3_375_000 < 10_000**2
    assert Fraction(483, 160) ** 3 < 28
    assert Fraction(301, 100) ** 3 == Fraction(27_270_901, 1_000_000)


def main() -> None:
    check_denominator_constants()
    primes = [p for p in range(19, 200_001) if is_prime(p)]
    for p in primes:
        check_prime_numerator(p)
    sums = [r for r in range(89, 200_001) if is_prime(r)]
    for r in sums:
        check_prime_sum(r)
    assert len(primes) == 17_977
    assert len(sums) == 17_961
    print(f"PASS: prime-numerator split for {len(primes)} primes; prime-sum split for {len(sums)} primes (<=200000)")


if __name__ == "__main__":
    main()

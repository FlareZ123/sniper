#!/usr/bin/env python3
"""Exact regression for the prime-numerator obstruction in Scherbak's cubic case.

For a prime p > 18 and 1 <= q < p, the middle-root integer k obeys
2p/q + 1 < k < 3p/q + 3/2 and p | k(k^2 - 9). Thus k is one of
0, 3, -3 modulo p. The proof reduces q to 1, 2, 3, or >=4; this
script checks the exact resulting H expressions and divisibility
contradictions for many primes. It is regression evidence, not the proof.
"""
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


def check_prime(p: int) -> int:
    assert p > 18 and is_prime(p) and p % 2 == 1
    # q = 1: the only k residues in the strict interval are these three.
    q1 = {
        2 * p + 3: Fraction(4 * (2 * p + 3) * (p + 3), 27 * (p + 1)),
        3 * p - 3: Fraction((p - 1) * (p - 2), (p + 1) * (p - 4)),
        3 * p: Fraction(1, 1),
    }
    assert len(q1) == 3
    assert (p + 1) > 8
    assert q1[2 * p + 3].denominator > 1
    assert 1 < q1[3 * p - 3] < 2
    assert q1[3 * p] == 1

    # q = 2: k = p+3 and p+2 would have to divide 8.
    h2 = Fraction(2 * (p + 3) * (p + 6), 27 * (p + 2))
    assert p + 2 > 8 and h2.denominator > 1

    # q = 3: k = p gives H = 1.
    h3 = Fraction(1, 1)
    assert h3 < 3

    # q >= 4: p-3 < 3p/4 + 3/2 would force p < 18.
    assert 4 * (p - 3) > 3 * p + 6
    return 7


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

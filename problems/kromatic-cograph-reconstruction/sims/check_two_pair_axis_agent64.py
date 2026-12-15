#!/usr/bin/env python3
"""Exact, dependency-free regression for the repeated-pair clique axis family.

Checks finite arithmetic only. It is not a proof of the p-adic Newton-polygon,
Capelli, norm, or graph-to-axis transfer theorems in the manuscript.
"""
from fractions import Fraction
from math import gcd


def eval_g(x: Fraction, b: int) -> Fraction:
    return 2 * x ** (b + 1) + 2 * x**b - 3


def is_prime(n: int) -> bool:
    if n < 2:
        return False
    return all(n % d for d in range(2, int(n**0.5) + 1))


def poly_compose_y_power(coeffs: dict[int, int], p: int) -> dict[int, int]:
    return {p * exponent: coefficient for exponent, coefficient in coeffs.items()}


def check_b(b: int) -> None:
    candidates = {
        Fraction(sign * num, den)
        for sign in (-1, 1)
        for num in (1, 3)
        for den in (1, 2)
    }
    for root in candidates:
        assert eval_g(root, b) != 0, (b, root)

    # The odd-b exceptional root -3/2 would force 3^(b-1)=2^b.
    assert 3 ** (b - 1) % 2 == 1
    assert 2**b % 2 == 0
    assert 3 ** (b - 1) != 2**b

    g = {b + 1: 2, b: 2, 0: -3}
    for p in (q for q in range(3, 80) if is_prime(q) and q % 2 == 1):
        composed = poly_compose_y_power(g, p)
        direct = {p * (b + 1): 2, p * b: 2, 0: -3}
        assert composed == direct
        assert gcd(p * (b + 1), p * b) == p


def main() -> None:
    for b in range(1, 201):
        check_b(b)
    print("PASS: 200 exponents; rational-root candidates excluded exactly; "
          "odd-prime composition and gcd identities checked.")


if __name__ == "__main__":
    main()

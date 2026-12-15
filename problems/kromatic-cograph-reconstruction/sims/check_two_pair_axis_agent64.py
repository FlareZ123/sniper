#!/usr/bin/env python3
"""Exact, dependency-free regression for repeated-pair clique families.

Checks finite arithmetic only. It is not a proof of the p-adic Newton
polygons, Capelli, norm, or graph-to-axis transfer arguments.
"""
from fractions import Fraction
from math import gcd, isqrt


def eval_g(x: Fraction, p: int, b: int) -> Fraction:
    m = (p + 1) // 2
    return m * x ** (b + 1) + m * x**b - p


def eval_h(x: Fraction, b: int) -> Fraction:
    return 2 * x ** (b + 1) + 3 * x**b - 4


def divisors(n: int) -> list[int]:
    return [d for d in range(1, n + 1) if n % d == 0]


def is_prime(n: int) -> bool:
    return n >= 2 and all(n % d for d in range(2, isqrt(n) + 1))


def poly_compose_y_power(coeffs: dict[int, int], n: int) -> dict[int, int]:
    return {n * exponent: coefficient for exponent, coefficient in coeffs.items()}


def check_general_pair(p: int, b: int) -> None:
    assert p >= 3 and p % 2 == 1 and is_prime(p)
    m = (p + 1) // 2
    candidates = {
        Fraction(sign * u, v)
        for sign in (-1, 1)
        for u in divisors(p)
        for v in divisors(m)
    }
    for root in candidates:
        assert eval_g(root, p, b) != 0, ("general-pair", p, b, root)

    g = {b + 1: m, b: m, 0: -p}
    for n in range(2, 50):
        assert poly_compose_y_power(g, n) == {
            n * (b + 1): m, n * b: m, 0: -p
        }
        assert gcd(n * (b + 1), n * b) == n


def check_five_component(b: int) -> None:
    assert b % 2 == 1
    candidates = {
        Fraction(sign * num, den)
        for sign in (-1, 1)
        for num in (1, 2, 4)
        for den in (1, 2)
    }
    for root in candidates:
        assert eval_h(root, b) != 0, ("five-component", b, root)
    h = {b + 1: 2, b: 3, 0: -4}
    for n in range(2, 50):
        assert poly_compose_y_power(h, n) == {
            n * (b + 1): 2, n * b: 3, 0: -4
        }
        assert gcd(n * (b + 1), n * b) == n


def main() -> None:
    primes = [p for p in range(3, 50, 2) if is_prime(p)]
    for b in range(1, 101):
        for p in primes:
            check_general_pair(p, b)
        if b % 2 == 1:
            check_five_component(b)
    print("PASS: general equal-multiplicity family for 14 odd primes and "
          "b=1..100; five-component family for odd b<=99; all exact "
          "rational-root, composition, and gcd checks passed.")


if __name__ == "__main__":
    main()

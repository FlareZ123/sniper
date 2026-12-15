#!/usr/bin/env python3
"""Exact, dependency-free regression for repeated-pair clique families.

Checks finite arithmetic only. It is not a proof of the p-adic Newton
polygons, Capelli, norm, or graph-to-axis transfer arguments.
"""
from fractions import Fraction
from math import gcd, isqrt


def eval_g(x: Fraction, r: int, s: int, b: int) -> Fraction:
    return r * x ** (b + 1) + s * x**b - (r + s - 1)


def eval_h(x: Fraction, b: int) -> Fraction:
    if b % 2:
        return 2 * x ** (b + 1) + 3 * x**b - 4
    return 3 * x ** (b + 1) + 2 * x**b - 4


def divisors(n: int) -> list[int]:
    return [d for d in range(1, n + 1) if n % d == 0]


def is_prime(n: int) -> bool:
    return n >= 2 and all(n % d for d in range(2, isqrt(n) + 1))


def poly_compose_y_power(coeffs: dict[int, int], n: int) -> dict[int, int]:
    return {n * exponent: coefficient for exponent, coefficient in coeffs.items()}


def check_prime_constant_pair(r: int, s: int, b: int) -> None:
    q = r + s - 1
    assert r >= 2 and s >= 2 and is_prime(q)
    candidates = {
        Fraction(sign * u, v)
        for sign in (-1, 1)
        for u in divisors(q)
        for v in divisors(r)
    }
    for root in candidates:
        assert eval_g(root, r, s, b) != 0, ("prime-constant", r, s, b, root)

    g = {b + 1: r, b: s, 0: -q}
    for n in range(2, 25):
        assert poly_compose_y_power(g, n) == {
            n * (b + 1): r, n * b: s, 0: -q
        }
        assert gcd(n * (b + 1), n * b) == n


def check_five_component(b: int) -> None:
    if b % 2:
        candidates = {
            Fraction(sign * num, den)
            for sign in (-1, 1)
            for num in (1, 2, 4)
            for den in (1, 2)
        }
        h = {b + 1: 2, b: 3, 0: -4}
    else:
        candidates = {
            Fraction(sign * num, den)
            for sign in (-1, 1)
            for num in (1, 2, 4)
            for den in (1, 2, 3)
        }
        h = {b + 1: 3, b: 2, 0: -4}
    for root in candidates:
        assert eval_h(root, b) != 0, ("five-component", b, root)
    for n in range(2, 25):
        assert poly_compose_y_power(h, n) == {
            n * (b + 1): h[b + 1], n * b: h[b], 0: -4
        }
        assert gcd(n * (b + 1), n * b) == n


def main() -> None:
    pairs = [(r, s) for r in range(2, 31) for s in range(2, 31)
             if is_prime(r + s - 1)]
    for b in range(1, 31):
        for r, s in pairs:
            check_prime_constant_pair(r, s, b)
        check_five_component(b)
    print(f"PASS: {len(pairs)} prime-constant multiplicity pairs, b=1..30; "
          "five-component parity-split family for b=1..30; exact "
          "rational-root, composition, and gcd checks passed.")


if __name__ == "__main__":
    main()

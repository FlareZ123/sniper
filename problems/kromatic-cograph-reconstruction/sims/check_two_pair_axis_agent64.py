#!/usr/bin/env python3
"""Exact, dependency-free regression for two repeated-pair clique families.

Checks finite arithmetic only. It is not a proof of either p-adic Newton
polygon, Capelli, norm, or graph-to-axis transfer argument.
"""
from fractions import Fraction
from math import gcd


def eval_g(x: Fraction, b: int) -> Fraction:
    return 2 * x ** (b + 1) + 2 * x**b - 3


def eval_h(x: Fraction, b: int) -> Fraction:
    return 2 * x ** (b + 1) + 3 * x**b - 4


def poly_compose_y_power(coeffs: dict[int, int], n: int) -> dict[int, int]:
    return {n * exponent: coefficient for exponent, coefficient in coeffs.items()}


def check_four_component(b: int) -> None:
    candidates = {
        Fraction(sign * num, den)
        for sign in (-1, 1)
        for num in (1, 3)
        for den in (1, 2)
    }
    for root in candidates:
        assert eval_g(root, b) != 0, ("four-component", b, root)
    assert 3 ** (b - 1) % 2 == 1
    assert 2**b % 2 == 0
    assert 3 ** (b - 1) != 2**b
    g = {b + 1: 2, b: 2, 0: -3}
    for n in range(2, 80):
        assert poly_compose_y_power(g, n) == {
            n * (b + 1): 2, n * b: 2, 0: -3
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
    for n in range(2, 80):
        assert poly_compose_y_power(h, n) == {
            n * (b + 1): 2, n * b: 3, 0: -4
        }
        assert gcd(n * (b + 1), n * b) == n


def main() -> None:
    for b in range(1, 201):
        check_four_component(b)
        if b % 2 == 1:
            check_five_component(b)
    print("PASS: four-component b=1..200; five-component odd b=1..199; "
          "all exact rational-root, composition, and gcd checks passed.")


if __name__ == "__main__":
    main()

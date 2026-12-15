#!/usr/bin/env python3
"""Exact full-cut regression for adjacent two-spike profiles."""
from fractions import Fraction
from math import factorial, comb


def full_cut_coefficient(p: int, s: int, q: int, r: int) -> int:
    profile = [0] * (q + 1)
    profile[r], profile[r + 1] = p, s
    total = p + s + q + 1
    dp = [Fraction(0) for _ in range(q + 2)]
    dp[0] = Fraction(1)
    for j in range(1, q + 2):
        for i in range(1, j + 1):
            mass = sum(profile[i - 1:j])
            length = j - i + 1
            dp[j] += dp[i - 1] * (-1) ** (length - 1) * Fraction(
                factorial(length), factorial(mass + length)
            )
    value = dp[-1] * factorial(total)
    assert value.denominator == 1
    return value.numerator


def mixed_difference(p: int, s: int, a: int, b: int) -> Fraction:
    P = p + s
    return (
        Fraction(p * s * factorial(a) * factorial(b),
                 factorial(p + a + 1) * factorial(s + b + 1))
        - Fraction(P * (P + 1) * factorial(a + b),
                   factorial(P + a + b + 2))
    )


def reduced_coefficient(p: int, s: int, q: int, r: int) -> int:
    a, b = r, q - r - 1
    assert p >= 1 and s >= 1 and q >= 3 and 1 <= r <= q - 2
    value = mixed_difference(p, s, a, b) * factorial(p + s + q + 1)
    assert value.denominator == 1
    return (-1) ** (q - 1) * value.numerator


def main() -> None:
    cases = 0
    for p in range(1, 13):
        for s in range(1, 13):
            P = p + s
            for a in range(1, 13):
                for b in range(1, 13):
                    d = mixed_difference(p, s, a, b)
                    assert d > 0, (p, s, a, b, d)
                    ratio = Fraction(
                        p * s * comb(P + a + b + 2, p + a + 1),
                        P * (P + 1) * comb(a + b, a),
                    )
                    assert ratio > 1, (p, s, a, b, ratio)
            for q in range(3, 13):
                for r in range(1, q - 1):
                    direct = full_cut_coefficient(p, s, q, r)
                    reduced = reduced_coefficient(p, s, q, r)
                    assert direct == reduced, (p, s, q, r, direct, reduced)
                    assert (direct < 0) == (q % 2 == 0)
                    cases += 1
    print(f"PASS: {cases} full cut-DP cases (p,s<=12; 3<=q<=12; interior adjacent positions)")
    print("PASS: 20,736 strict mixed-difference positivity checks (p,s,a,b<=12)")


if __name__ == "__main__":
    main()

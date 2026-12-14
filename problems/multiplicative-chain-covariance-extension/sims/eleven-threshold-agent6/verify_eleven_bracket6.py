#!/usr/bin/env python3
"""Check the literal rank-two obstruction at the analytic upper bracket.

Python standard library only; all mathematical arithmetic is exact.
The check does not depend on the analytic optimum or on the witness recipe.
"""
from fractions import Fraction
from pathlib import Path
import json

EXPECTED_INDICES = [3, 18, 72, 108, 432, 648, 2592, 3888, 15552, 93312, 559872]


def main():
    record = json.loads(Path(__file__).with_name(
        "eleven_bracket_certificate6.json").read_text())
    indices = record["indices"]
    assert indices == EXPECTED_INDICES
    a, b = record["a"], record["b"]
    assert len(a) == len(b) == len(indices)
    assert all(type(z) is int for z in a+b)
    D = sum(z*z for z in a+b)
    E = 0
    free = []
    for i, m in enumerate(indices):
        for j in range(i+1, len(indices)):
            n = indices[j]
            dot = a[i]*a[j]+b[i]*b[j]
            if n % m:
                assert dot == 0
                free.append((m, n))
            elif n//m in (4, 6):
                E += 2*dot
    assert free == [(72, 108), (432, 648), (2592, 3888)]
    assert D == record["diagonal_energy"] > 0
    assert E == record["tau_coefficient"] < 0
    rho = Fraction(D, -E)
    assert rho == Fraction(*record["obstruction_threshold"])
    upper = Fraction(4980344814, 10**10)
    assert upper == Fraction(*record["tau_high"])
    variance = D+E*upper
    assert variance == Fraction(*record["variance_at_high"]) < 0
    assert rho < upper
    print("PASS: literal positive integer quotient classification.")
    print("PASS: all three unspecified coefficients cancel exactly.")
    print("PASS: exact affine variance D+E*tau.")
    print("PASS: negative variance at tau=4980344814/10000000000.")
    print("rho =", rho)
    print("All verification used integers and Fraction.")


if __name__ == "__main__":
    main()


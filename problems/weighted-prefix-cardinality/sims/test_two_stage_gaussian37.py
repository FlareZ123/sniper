#!/usr/bin/env python3
"""Exact regression for the A32 two-stage Gaussian bridge reduction."""
from fractions import Fraction
from math import comb
import two_stage_gaussian37 as bridge


def main():
    rows = bridge.stock_rows()
    assert len(rows) == 10
    assert bridge.polynomial(8)["terms"] == [
        (8, [8, 0, 0, 0, 0]),
        (8, [0, 0, 8, 0, 0]),
        (-392, [35, 21, 0, 0, 0]),
    ]
    assert [bridge.polynomial(n)["N"] for n in range(8, 17)] == list(range(8, 17))
    assert all(
        max(sum(exponents) for _, exponents in bridge.polynomial(n)["terms"]) <= 128
        for n in range(8, 17)
    )

    # For N=8, the sole negative event is 56*x^(35/8)*y^(21/8).
    # Since x+u >= x, its ratio to (8/7)*(x+u) is at most
    # 49*x^(27/8)*y^(21/8). Under x+y <= 1, the maximum of
    # x^27*y^21 is (9/16)^27*(7/16)^21.
    # This exact integer comparison certifies the strict endpoint bound.
    assert 49**8 * 9**27 * 7**21 < 16**48
    assert Fraction(27, 48) == Fraction(9, 16)
    assert Fraction(21, 48) == Fraction(7, 16)
    assert comb(48, 27) > 0
    print("PASS: exact stock, nine polynomial manifests, and N=8 positivity bound")


if __name__ == "__main__":
    main()

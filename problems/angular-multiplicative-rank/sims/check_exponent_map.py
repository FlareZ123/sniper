"""Exact arithmetic regression for the exponent map in arXiv:2612.19107.

This checks rational specializations and monotonicity on a finite rational grid.
It is not a proof of the angular-rank conjecture or of the paper's analytic reduction.
"""
from fractions import Fraction
from math import gcd


def exponent(p: int, q: int) -> Fraction:
    assert q > 0 and q < p < 2 * q
    return Fraction(2 * p - q, 3 * p - 2 * q)


assert exponent(3, 2) == Fraction(4, 5)
assert exponent(7, 5) == Fraction(9, 11)
assert Fraction(2 * 2 - 1, 3 * 2 - 2) == Fraction(3, 4)

betas = sorted({
    Fraction(p, q)
    for q in range(2, 31)
    for p in range(q + 1, 2 * q)
    if gcd(p, q) == 1
})
values = [exponent(beta.numerator, beta.denominator) for beta in betas]

assert all(Fraction(3, 4) < value < 1 for value in values)
assert all(values[i] > values[i + 1] for i in range(len(values) - 1))

# The transformation is strictly decreasing: beta=3/2 gives 4/5,
# while the known endpoint beta=2 gives 3/4.
print(f"PASS: {len(betas)} exact rational beta values; 4/5 at beta=3/2; strict grid monotonicity")

#!/usr/bin/env python3
"""Finite exact certificates for lower_value_classification.md.

No numerical special-function evaluation or real-parameter sampling is used.
The special-function identities and calculus arguments are in the manuscript.
"""

from fractions import Fraction as Q
from math import comb
import json


def log_bounds(x, terms=20):
    y = (Q(x) - 1) / (Q(x) + 1)
    lo = 2 * sum((y ** (2*j+1) / (2*j+1)
                  for j in range(terms)), Q(0))
    hi = lo + 2*y ** (2*terms+1) / ((2*terms+1)*(1-y*y))
    return lo, hi


def multiply(a, b):
    out = [Q(0)] * (len(a)+len(b)-1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            out[i+j] += x*y
    return out


def bernstein_on_quarter(power, j):
    a, b = Q(j, 4), Q(1, 4)
    shifted = [sum((power[k]*comb(k, i)*a**(k-i)*b**i
                    for k in range(i, 5)), Q(0)) for i in range(5)]
    return [sum((shifted[i]*Q(comb(k, i), comb(4, i))
                 for i in range(k+1)), Q(0)) for k in range(5)]


def main():
    # Harmonic-error/logarithm certificates for gamma.
    l2, u2 = log_bounds(2)
    l5, u5 = log_bounds(5)
    harmonic40 = sum((Q(1, n) for n in range(1, 41)), Q(0))
    gamma_lower = harmonic40 - 3*u2 - u5 - Q(1, 80)
    gamma_upper = harmonic40 - 3*l2 - l5 - Q(1, 82)
    assert gamma_lower > Q(577, 1000)
    assert gamma_upper < Q(289, 500)
    assert u2 < Q(347, 500)

    zeta_targets = {
        2: Q(411, 250), 3: Q(601, 500),
        4: Q(541, 500), 5: Q(259, 250),
    }
    for k, target in zeta_targets.items():
        lower = sum((Q(1, n**k) for n in range(1, 41)), Q(0))
        lower += Q(1, (k-1)*41**(k-1))
        assert lower > target
    zeta2_upper = sum((Q(1, n*n) for n in range(1, 6)), Q(0)) + Q(1, 5)
    assert zeta2_upper < Q(5, 3)

    # Bernoulli B6 derivative factorization and endpoint range.
    b6 = [Q(1, 42), Q(0), -Q(1, 2), Q(0), Q(5, 2), -Q(3), Q(1)]
    derivative = [Q(k)*b6[k] for k in range(1, 7)]
    factors = [[Q(0), Q(1)], [-Q(1), Q(1)],
               [-Q(1), Q(2)], [-Q(1), -Q(3), Q(3)]]
    product = [Q(1)]
    for factor in factors:
        product = multiply(product, factor)
    assert derivative == product
    midpoint = sum((coef*Q(1, 2)**k for k, coef in enumerate(b6)), Q(0))
    assert midpoint == -Q(31, 1344)
    assert Q(1, 42) == Q(32, 1344)

    # Quartic coefficients obtained from the one-sided Euler bound.
    polynomial = [
        Q(577, 1000)-Q(1, 2),
        zeta_targets[2]-2+Q(1, 12)-Q(1, 360),
        zeta_targets[3]-1-Q(1, 240),
        zeta_targets[4]-1-Q(1, 720),
        zeta_targets[5]-1,
    ]
    assert polynomial == [Q(77, 1000), -Q(2479, 9000),
                          Q(1187, 6000), Q(1451, 18000), Q(9, 250)]
    expected = [
        [Q(77,1000), Q(8609,144000), Q(8569,192000), Q(146771,4608000), Q(8411,384000)],
        [Q(8411,384000), Q(55093,4608000), Q(223,46080), Q(1163,1152000), Q(17,16000)],
        [Q(17,16000), Q(257,230400), Q(5819,1152000), Q(62051,4608000), Q(2081,76800)],
        [Q(2081,76800), Q(187669,4608000), Q(5719,96000), Q(24299,288000), Q(29,250)],
    ]
    bernstein = [bernstein_on_quarter(polynomial, j) for j in range(4)]
    assert bernstein == expected
    minimum = min(coef for row in bernstein for coef in row)
    assert minimum == Q(1163, 1152000)
    assert minimum-Q(1,1000) == Q(11,1152000)

    # Rigorous upper estimate at s=1/2 and the negative q=101/100 test.
    half = Q(1, 2)
    rising3 = half*(half+1)*(half+2)
    midpoint_zeta = 1/(half-1)+Q(1,2)+half/12-rising3/720
    remainder_zeta = rising3/720
    assert midpoint_zeta == -Q(187,128)
    assert remainder_zeta == Q(1,384)
    assert midpoint_zeta+remainder_zeta == -Q(35,24)
    h_half_upper = -Q(35,24)+Q(289,500)+2*Q(347,500)-Q(1,2)
    assert h_half_upper == Q(23,3000)
    negative_margin = h_half_upper-Q(1,101)
    assert negative_margin == -Q(677,303000)
    assert Q(1,1000)-2*(Q(2001,2000)-1) == 0
    assert Q(101,100) < Q(577,1000)+Q(1,2)
    assert -Q(11,12)+Q(5,3)-1 == -Q(1,4)

    report = {
        "status": "PASS",
        "arithmetic": "fractions.Fraction only",
        "positive_anchor": "H(1,s)>1/1000 for every real 0<=s<=1",
        "bernstein_minimum": str(minimum),
        "bernstein_margin_above_1_over_1000": str(minimum-Q(1,1000)),
        "qL_lower": "2001/2000",
        "qL_upper": "101/100",
        "negative_test_upper_H_101_over_100_at_half": str(negative_margin),
        "bernstein_rows": [[str(x) for x in row] for row in bernstein],
        "scope": "finite exact certificates; analytic proof in manuscript",
    }
    print(json.dumps(report, indent=2))


if __name__ == "__main__":
    main()

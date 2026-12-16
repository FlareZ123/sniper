#!/usr/bin/env python3
"""Exact polynomial-moment checks of the formal GT identity in orders 2,3.

No numerical exponential or integration routine is used.  The theorem's
all-order proof is in exponential-total-positivity-agent73.md.
"""
from fractions import Fraction
from itertools import permutations
from math import factorial, prod
import json


def sign(p):
    return (-1) ** sum(p[i] > p[j] for i in range(len(p))
                      for j in range(i + 1, len(p)))


def det_coefficient(x, y, degree):
    return sum((Fraction(sign(p) * sum(x[i] * y[p[i]]
                                      for i in range(len(x))) ** degree,
                         factorial(degree))
                for p in permutations(range(len(x)))), Fraction(0))


def vandermonde(values):
    return prod(values[j] - values[i] for i in range(len(values))
                for j in range(i + 1, len(values)))


def moment2(m):
    # x=(0,1), y=(0,2); GT variable z in [0,1], ell=2-2z.
    return Fraction(2**m, factorial(m) * (m + 1))


def moment3(m):
    # x=(0,1,2), y=(0,1,3); a in [0,1], b in [1,2], c in [a,b].
    # ell=9-2a-2b-c. Expand ell^m/m! and integrate monomials exactly.
    total = Fraction(0)
    for a in range(m + 1):
        for b in range(m - a + 1):
            for c in range(m - a - b + 1):
                constant = m - a - b - c
                coefficient = Fraction(9**constant * (-2)**(a + b) * (-1)**c,
                                       factorial(constant) * factorial(a)
                                       * factorial(b) * factorial(c))
                upper = Fraction(2**(b + c + 2) - 1,
                                 (c + 1) * (a + 1) * (b + c + 2))
                lower = Fraction(2**(b + 1) - 1,
                                 (c + 1) * (a + c + 2) * (b + 1))
                total += coefficient * (upper - lower)
    return total


def check(x, y, moment, count):
    n = len(x)
    d = n * (n - 1) // 2
    assert all(det_coefficient(x, y, k) == 0 for k in range(d))
    records = []
    for m in range(count):
        lhs = moment(m)
        rhs = det_coefficient(x, y, m + d) / vandermonde(y)
        assert lhs == rhs, (n, m, lhs, rhs)
        records.append([m, str(lhs)])
    return {"order": n, "dimension": d, "x": x, "y": y,
            "checked_moment_coefficients": records, "status": "PASS"}


if __name__ == "__main__":
    print(json.dumps({"formal_gt_checks": [
        check([0, 1], [0, 2], moment2, 10),
        check([0, 1, 2], [0, 1, 3], moment3, 10)
    ]}, indent=2))

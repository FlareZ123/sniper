#!/usr/bin/env python3
"""Exact rational scalar gates for the all-rank-two fair endpoint theorem.

No numerical approximations enter any assertion. The analytic theta majorant
uses k^2 >= 1 + 3(k-1), and exp(t) >= sum_{j=0}^{24} t^j/j!.
"""
from fractions import Fraction as F
from math import comb


def exp_negative_upper(t):
    term = total = F(1)
    for j in range(1, 25):
        term *= t / j
        total += term
    return 1 / total


def theta_upper(q):
    assert q > 0
    return 1 + 2 * exp_negative_upper(2*q) / (1 - exp_negative_upper(6*q))


def scalar_gate(D, bound, subdivisions=1000):
    # x <= 1: the maximizer in y is D (or a feasible boundary),
    # and x*theta(x)^2 <= theta(1)^2.
    low = theta_upper(F(1))**2 * theta_upper(D)**2
    assert low < bound, (D, 'low')
    # x >= 2: y >= 3*x/4 >= 3/2; support factor <= 1.
    high = theta_upper(F(2))**2 * theta_upper(F(3, 2))**2
    assert high < bound, (D, 'high')
    largest = max(low, high)
    for i in range(subdivisions, 2*subdivisions):
        a, b = F(i, subdivisions), F(i+1, subdivisions)
        q = max(3*a/4, D/b)
        z = theta_upper(a)**2 * theta_upper(q)**2
        assert z < bound, (D, a, b)
        largest = max(largest, z)
    # Float is diagnostic only, AFTER the exact comparisons.
    print(f'D={D}, bound={bound}: {subdivisions} exact interval gates + 2 tails PASS; max upper ~{float(largest):.12f}')


if __name__ == '__main__':
    scalar_gate(F(2), F(7, 4))
    scalar_gate(F(4, 3), F(17, 8))
    assert F(7, 4)*F(3, 4)**2 < 1
    assert F(7, 4)*F(33, 40)**3 < 1
    assert F(17, 8)*F(33, 40)*F(3, 4)**2 < 1
    assert 11*F(comb(10,5), 2**10)**2 <= F(2, 3)
    print('Four exact multiplicity/dominant-unit scalar gates PASS')

#!/usr/bin/env python3
"""Exact rational/Sturm checks for the k=5 large-dimension estimates.

SymPy is used only for exact rational Sturm root counts of eight univariate
polynomials. All remaining inequalities are checked with Fraction arithmetic.
"""
from fractions import Fraction as F
from math import gcd
from sympy import Poly, Rational, symbols

v = symbols('v')
COS = Rational(809, 1000)
SQRT2_UPPER = Rational(1415, 1000)

RHO = {4: F(24, 25), 3: F(47, 50), 2: F(93, 100), 1: F(93, 100)}
SIGMA = {4: F(7, 8), 3: F(19, 25), 2: F(2, 3), 1: F(13, 20)}
INTERVALS = {
    4: [(F(56, 100), F(85, 100)), (F(84, 100), F(1))],
    3: [(F(46, 100), F(80, 100)), (F(79, 100), F(1))],
    2: [(F(31, 100), F(71, 100)), (F(70, 100), F(1))],
    1: [(F(1, 10), F(1, 2)), (F(1, 2), F(1))],
}


def lower_denominator_square(a):
    if a == 4:
        return 1 - SQRT2_UPPER * v**5 + v**10
    if a == 3:
        return 1 - v**5 + v**10
    if a == 2:
        return 1 + v**10
    if a == 1:
        return (1 + v**5)**2
    raise ValueError(a)


def upper_numerator_square(a):
    if a == 4:
        return 1 - 2 * COS * v**4 + v**8
    if a == 3:
        return 1 - 2 * COS * v**3 + v**6
    if a == 2:
        return 1 - 2 * COS * v**2 + v**4
    if a == 1:
        return 1 - 2 * COS * v + v**2
    raise ValueError(a)


def check_ratio_bounds():
    checked = []
    for a in (4, 3, 2, 1):
        for band, ((lo, hi), rho) in enumerate(zip(INTERVALS[a], (RHO[a], SIGMA[a]))):
            rho2 = Rational(rho.numerator**2, rho.denominator**2)
            polynomial = Poly(rho2 * lower_denominator_square(a)
                              - upper_numerator_square(a), v, domain='QQ')
            left = Rational(lo.numerator, lo.denominator)
            right = Rational(hi.numerator, hi.denominator)
            assert polynomial.eval(left) > 0, (a, band, 'left endpoint')
            assert polynomial.eval(right) > 0, (a, band, 'right endpoint')
            assert polynomial.count_roots(left, right) == 0, (a, band, polynomial)
            checked.append((a, band, polynomial.degree()))
    return checked


def lcm(a, b):
    return a // gcd(a, b) * b


def check_small_u_table():
    ceilings = [
        F(29009, 100000), F(53861, 1000000), F(2191, 1000000),
        F(7, 10**7), F(30605, 1000000), F(171, 1000000),
        F(7, 10**10), F(5426, 10**8), F(16, 10**12), F(33, 10**13),
    ]
    checked = []
    index = 0
    total = F(0)
    c, m = F(39, 100), 64
    for j in range(1, 5):
        for s in range(j, 5):
            a = 5 - s
            p = F(5 * j, a)
            alpha = F(j) * (F(5, a) - 1)
            critical = p * m / (c * (m - p))
            z = max(F(9, 2), critical)
            q = ceilings[index]
            exponent = lcm(p.denominator, alpha.denominator)
            p_int = int(p * exponent)
            alpha_int = int(alpha * exponent)
            lhs = (F(1, 256)**alpha_int * z**p_int
                   / (1 + c * z / m)**(m * exponent))
            assert lhs < q**exponent, (j, s, a, lhs, q)
            total += q
            checked.append((j, s, a, q))
            index += 1
    assert total < F(377, 1000), total
    return checked, total


def check_middle_bounds():
    ceilings = [
        F(3115, 10**6), F(11, 10**6), F(4, 10**7), F(7, 10**8),
        F(86, 10**5), F(18, 10**6), F(55, 10**8), F(8, 10**4),
        F(44, 10**7), F(36, 10**6),
    ]
    checked = []
    total = F(0)
    index = 0
    for j in range(1, 5):
        for s in range(j, 5):
            a = 5 - s
            p = F(5 * j, a)
            rho = RHO[a]
            q = ceilings[index]
            d = p.denominator
            lhs = F(256**(j*d), 2**p.numerator) * rho**(256*d)
            assert lhs < q**d, (j, s, a, lhs, q)
            total += q
            checked.append((j, s, a, q))
            index += 1
    assert total < F(49, 10000), total
    assert F(256**4) * F(7, 8)**256 < F(1, 100000)
    assert F(256**4, 2**44) < F(1, 4000)
    return checked, total


if __name__ == '__main__':
    ratios = check_ratio_bounds()
    small, small_total = check_small_u_table()
    middle, middle_total = check_middle_bounds()
    print(f'PASS: {len(ratios)} exact Sturm interval inequalities for M_a/M_5.')
    print(f'PASS: 10 small-u terms bounded by {float(small_total):.9f} < 0.377.')
    print(f'PASS: 10 middle terms bounded by {float(middle_total):.9f} < 0.0049.')
    print('PASS: each [1/2,1] or reciprocal-large-u term < 1e-5;')
    print('      each reciprocal v<=1/2 term < 1/4000.')

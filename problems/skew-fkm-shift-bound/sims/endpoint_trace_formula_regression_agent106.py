"""Exact first-derivative endpoint regression for the four-row FKM determinant.

Uses only Python's standard library. For 1 <= c <= d-1 it compares the
closed boundary-matrix trace formula at C=m+c with direct differentiation
of the original factorial-normalized 4x4 determinant at t=-C. The direct
side uses the 24-term permutation formula and exact Fraction arithmetic.
"""
from fractions import Fraction as F
from itertools import permutations
from math import comb, factorial


def harmonic(n):
    return sum((F(1, j) for j in range(1, n + 1)), F(0))


def product(values):
    out = F(1)
    for value in values:
        out *= value
    return out


def determinant_and_derivative(matrix, derivative):
    det = F(0)
    ddet = F(0)
    for permutation in permutations(range(4)):
        inversions = sum(
            permutation[i] > permutation[j]
            for i in range(4) for j in range(i + 1, 4)
        )
        sign = -1 if inversions % 2 else 1
        values = [matrix[i][permutation[i]] for i in range(4)]
        det += sign * product(values)
        for i in range(4):
            ddet += sign * derivative[i][permutation[i]] * product(
                values[j] for j in range(4) if j != i
            )
    return det, ddet


def direct_endpoint_matrix(d, m, c):
    q = (2 * d, d, d, 0)
    t = -m - c
    matrix, derivative = [], []
    for i in range(4):
        row, drow = [], []
        for j in range(4):
            lo = i - j
            hi = m + q[i] - q[j] - 1
            length = hi - lo + 1
            assert length >= 0, (d, m, c, i, j, length)
            factors = [F(t + k) for k in range(lo, hi + 1)]
            denominator = factorial(length)
            row.append(product(factors) / denominator)
            drow.append(sum((product(factors[:r] + factors[r + 1:])
                             for r in range(length)), F(0)) / denominator)
        matrix.append(row)
        derivative.append(drow)
    return matrix, derivative


def boundary_data(d, m, c):
    assert 1 <= c <= d - 1
    B = comb(m + c, c)
    b = (-1) ** (d + 1) * comb(m + c - 1, d + c)
    cc = (-1) ** (d + 2) * comb(m + c - 2, d + c)
    e = -comb(m + c - 3, 2 * d + c)
    g = -comb(m + c - 1, c)
    h = -comb(m + c + 1, c)
    A1 = (-1) ** (c + 1) * F(
        factorial(m + c + 1) * factorial(d - c - 1), factorial(m + d + 1)
    )
    A2 = (-1) ** (c + 2) * F(
        factorial(m + c + 2) * factorial(d - c - 1), factorial(m + d + 2)
    )
    A3 = (-1) ** (c + 3) * F(
        factorial(m + c + 3) * factorial(2 * d - c - 1), factorial(m + 2 * d + 3)
    )
    u0 = harmonic(c) - harmonic(m + c)
    ub = harmonic(c + d) - harmonic(m + c - 1)
    uc = harmonic(c + d) - harmonic(m + c - 2)
    uh = harmonic(c) - harmonic(m + c + 1)
    ug = harmonic(c) - harmonic(m + c - 1)
    ue = harmonic(c + 2 * d) - harmonic(m + c - 3)
    L = [
        [B, 0, 0, 0],
        [b, B, h, 0],
        [cc, g, B, 0],
        [e, cc, b, B],
    ]
    Lprime = [
        [B * u0, A1, A2, A3],
        [b * ub, B * u0, h * uh, A2],
        [cc * uc, g * ug, B * u0, A1],
        [e * ue, cc * uc, b * ub, B * u0],
    ]
    return B, b, cc, e, g, h, A1, A2, A3, u0, ub, uc, uh, ug, ue, L, Lprime


def closed_trace(d, m, c):
    B, b, cc, e, g, h, A1, A2, A3, u0, ub, uc, uh, ug, ue, _, _ = boundary_data(d, m, c)
    delta = B * B - g * h
    numerator = (
        4 * B**4 * u0 - 2 * B * B * g * h * u0 - B * B * g * h * (ug + uh)
        - 2 * A1 * B * B * b + 2 * A1 * B * cc * h
        - 2 * A2 * B * B * cc + 2 * A2 * B * b * g
        + A3 * (-B * B * e + 2 * B * b * cc - b * b * g - cc * cc * h + e * g * h)
    )
    return numerator / (B * B * delta)


def check_case(d, m, c):
    assert d >= 2 and m >= 2 * d + 3 and 1 <= c <= d - 1
    matrix, derivative = direct_endpoint_matrix(d, m, c)
    det, ddet = determinant_and_derivative(matrix, derivative)
    data = boundary_data(d, m, c)
    B, b, cc, e, g, h, *_rest, L, Lprime = data
    scaled = [[(-1) ** m * x for x in row] for row in matrix]
    scaled_prime = [[(-1) ** m * x for x in row] for row in derivative]
    assert scaled == [[F(x) for x in row] for row in L]
    assert scaled_prime == [[F(x) for x in row] for row in Lprime]
    assert B * B - g * h == F(B * B * c, (m + 1) * (m + c))
    expected_det = F(B**4 * c, (m + 1) * (m + c))
    assert det == expected_det
    actual = ddet / det
    predicted = closed_trace(d, m, c)
    assert predicted == actual, (d, m, c, predicted, actual)
    slack = predicted + F(4 * m, m + c)
    if (d, m, c) == (9, 145, 1):
        assert slack == F(
            17430954701167495041317402167210016280344126569463777807161532851062911,
            38893849954181789130446189314349293124644828262066038540693155337212000,
        )
        assert slack > 0
    if (d, m, c) in ((40, 120, 12), (40, 120, 13)):
        assert slack > 0, (d, m, c, slack)
    return actual


def main():
    cases = []
    for d, m in ((3, 12), (4, 15), (5, 20), (9, 145), (12, 36), (20, 60)):
        cases.extend((d, m, c) for c in range(1, d))
    cases.extend(((40, 120, 12), (40, 120, 13)))
    for d, m, c in cases:
        check_case(d, m, c)
    print(f"all {len(cases)} exact endpoint-trace regressions passed")


if __name__ == "__main__":
    main()

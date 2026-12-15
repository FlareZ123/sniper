"""Independent exact regression for the four-row FKM endpoint trace formula.

Uses only Python's standard library. The direct side differentiates the
original factorial-normalized 4x4 determinant entry by entry at t=-m-1;
the closed side uses the corrected boundary matrix and harmonic/binomial
formula. This catches boundary-matrix transcription errors, including the
(3,2) entry, without relying on the endpoint-transform expansion.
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


def direct_endpoint_matrix(d, m):
    q = (2 * d, d, d, 0)
    t = -m - 1
    matrix, derivative = [], []
    for i in range(4):
        row, drow = [], []
        for j in range(4):
            lo = i - j
            hi = m + q[i] - q[j] - 1
            length = hi - lo + 1
            assert length >= 0, (d, m, i, j, length)
            factors = [F(t + k) for k in range(lo, hi + 1)]
            denominator = factorial(length)
            row.append(product(factors) / denominator)
            drow.append(sum((product(factors[:r] + factors[r + 1:])
                             for r in range(length)), F(0)) / denominator)
        matrix.append(row)
        derivative.append(drow)
    return matrix, derivative


def boundary_data(d, m):
    a = m + 1
    b = (-1) ** (d + 1) * comb(m, d + 1)
    c = (-1) ** (d + 2) * comb(m - 1, d + 1)
    e = -comb(m - 2, 2 * d + 1)
    g = -m
    h = -(m + 2)
    A1 = F(factorial(m + 2) * factorial(d - 2), factorial(m + d + 1))
    A2 = F(factorial(m + 3) * factorial(d - 2), factorial(m + d + 2))
    A3 = F(factorial(m + 4) * factorial(2 * d - 2), factorial(m + 2 * d + 3))
    L = [
        [a, 0, 0, 0],
        [b, a, h, 0],
        [c, g, a, 0],
        [e, c, b, a],
    ]
    assert determinant_and_derivative(
        [[F(x) for x in row] for row in L],
        [[F(0) for _ in range(4)] for _ in range(4)],
    )[0] == a * a
    return a, b, c, e, g, h, A1, A2, A3, L


def closed_trace(d, m):
    a, b, c, e, g, h, A1, A2, A3, _ = boundary_data(d, m)
    return (
        4 * (1 - harmonic(m + 1))
        - g * h * (2 * harmonic(m + 1) - harmonic(m) - harmonic(m + 2))
        + A1 * (-2 * b + F(2 * h * c, a))
        + A2 * (2 * c - F(2 * b * g, a))
        + A3 * (
            -F(e, a * a) + F(2 * b * c, a)
            -F(b * b * g, a * a) - F(c * c * h, a * a)
        )
    )


def check_case(d, m):
    assert d >= 2 and m >= 2 * d + 3
    matrix, derivative = direct_endpoint_matrix(d, m)
    det, ddet = determinant_and_derivative(matrix, derivative)
    assert det == (m + 1) ** 2

    a, b, c, e, g, h, *_rest, L = boundary_data(d, m)
    scaled = [[(-1) ** m * x for x in row] for row in matrix]
    assert scaled == [[F(x) for x in row] for row in L]
    assert L[3][2] == b  # not g: the fourth-row, third-column interval is shorter.

    actual = ddet / det
    predicted = closed_trace(d, m)
    assert predicted == actual, (d, m, predicted, actual)
    if (d, m) == (9, 145):
        slack = predicted + F(4 * m, m + 1)
        assert slack == F(
            17430954701167495041317402167210016280344126569463777807161532851062911,
            38893849954181789130446189314349293124644828262066038540693155337212000,
        )
        assert slack > 0
    print(f"PASS d={d} m={m}: Omega(-m-1)={(m + 1) ** 2}, exact trace={actual}")


def main():
    for d, m in ((2, 8), (3, 9), (3, 12), (4, 15), (5, 20), (9, 145)):
        check_case(d, m)
    print("all corrected endpoint-trace regressions passed")


if __name__ == "__main__":
    main()

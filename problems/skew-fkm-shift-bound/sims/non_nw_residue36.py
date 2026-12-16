#!/usr/bin/env python3
"""Exact finite checks for the non-NW connected-skew residue identity.

Uses only the Python standard library (fractions.Fraction and integer arithmetic).
The analytic proof is in ../im-results/non-nw-residue-review-agent36.md.
"""
from fractions import Fraction
from math import factorial


def partitions(n, maximum=None):
    if n == 0:
        yield ()
        return
    if maximum is None:
        maximum = n
    for first in range(min(n, maximum), 0, -1):
        for tail in partitions(n - first, first):
            yield (first,) + tail


def generalized_binomial(upper, lower):
    """Polynomial binomial(upper, lower), for integral upper and lower >= 0."""
    if lower < 0:
        return Fraction(0)
    numerator = 1
    for j in range(lower):
        numerator *= upper - j
    return Fraction(numerator, factorial(lower))


def determinant(matrix):
    """Exact Gaussian-elimination determinant over Q."""
    matrix = [[Fraction(x) for x in row] for row in matrix]
    size = len(matrix)
    if size == 0:
        return Fraction(1)
    sign = 1
    value = Fraction(1)
    for i in range(size):
        pivot_row = next((r for r in range(i, size) if matrix[r][i]), None)
        if pivot_row is None:
            return Fraction(0)
        if pivot_row != i:
            matrix[i], matrix[pivot_row] = matrix[pivot_row], matrix[i]
            sign = -sign
        pivot = matrix[i][i]
        value *= pivot
        for row in range(i + 1, size):
            quotient = matrix[row][i] / pivot
            for col in range(i + 1, size):
                matrix[row][col] -= quotient * matrix[i][col]
            matrix[row][i] = 0
    return sign * value


def order_polynomial_value(lam, mu, t):
    """Kreweras determinant for Omega_{lambda/mu}(t) at integer t."""
    length = len(lam)
    mu = tuple(mu) + (0,) * (length - len(mu))
    matrix = []
    for i in range(length):
        matrix.append([
            generalized_binomial(
                t - 1 + lam[i] - mu[j],
                lam[i] - mu[j] - i + j,
            )
            for j in range(length)
        ])
    return determinant(matrix)


def order_polynomial_derivative_at_minus_k(lam, mu, k):
    """Differentiate the zero first row, then evaluate the remaining rows."""
    length = len(lam)
    mu = tuple(mu) + (0,) * (length - len(mu))
    matrix = []
    for i in range(length):
        row = []
        for j in range(length):
            lower = lam[i] - mu[j] - i + j
            if i == 0:
                upper_at_root = lam[0] - mu[j] - k - 1
                if lower < 0 or upper_at_root < 0 or lower <= upper_at_root:
                    row.append(Fraction(0))
                else:
                    row.append(Fraction(
                        (-1) ** (lower - upper_at_root - 1)
                        * factorial(upper_at_root)
                        * factorial(lower - upper_at_root - 1),
                        factorial(lower),
                    ))
            else:
                row.append(generalized_binomial(
                    lam[i] - mu[j] - k - 1, lower
                ))
        matrix.append(row)
    return determinant(matrix)


def is_connected_normalized_shape(lam, mu):
    length = len(lam)
    mu = tuple(mu) + (0,) * (length - len(mu))
    return (
        all(lam[i] > mu[i] for i in range(length))
        and all(lam[i + 1] >= mu[i] + 1 for i in range(length - 1))
    )


def main():
    shapes = 0
    derivative_checks = 0
    residue_checks = 0
    for outer_size in range(2, 16):
        for lam in partitions(outer_size):
            length = len(lam)
            for inner_size in range(1, outer_size):
                for inner in partitions(inner_size):
                    if len(inner) > length:
                        continue
                    mu = tuple(inner) + (0,) * (length - len(inner))
                    if mu[-1] != 0 or mu[0] == 0:
                        continue
                    if not is_connected_normalized_shape(lam, mu):
                        continue
                    top = lam[0] - mu[0]
                    left = 0
                    for part in reversed(mu):
                        if part == 0:
                            left += 1
                        else:
                            break
                    width = lam[0]
                    eroded_lam = tuple(part - 1 for part in lam[1:])
                    eroded_mu = mu[:-1]
                    while (
                        eroded_lam
                        and eroded_lam[-1] == 0
                        and eroded_mu[-1] == 0
                    ):
                        eroded_lam = eroded_lam[:-1]
                        eroded_mu = eroded_mu[:-1]
                    for k in range(min(top, left)):
                        lhs = order_polynomial_derivative_at_minus_k(lam, mu, k)
                        rhs = Fraction(
                            factorial(width - 1) * factorial(length - 1),
                            factorial(width + length - 1),
                        ) * order_polynomial_value(eroded_lam, eroded_mu, 1 - k)
                        derivative_checks += 1
                        if lhs != rhs:
                            raise AssertionError(
                                ("derivative identity", lam, mu, k, lhs, rhs)
                            )

                        size = sum(lam) - sum(mu)
                        core_size = sum(eroded_lam) - sum(eroded_mu)
                        residue_denominator = (
                            factorial(k) ** 2
                            * factorial(top - 1 - k)
                            * factorial(left - 1 - k)
                        )
                        residue = Fraction(factorial(size), 1) * rhs / residue_denominator
                        residue_checks += 1
                        if residue.denominator != 1:
                            raise AssertionError(
                                ("nonintegral residue", lam, mu, k, residue)
                            )
                        if k == 0 and residue <= 0:
                            raise AssertionError(
                                ("wrong zero-pole sign", lam, mu, residue)
                            )
                        if (
                            k > 0
                            and residue
                            and (1 if residue > 0 else -1) != (-1) ** core_size
                        ):
                            raise AssertionError(
                                ("wrong nonzero-pole sign", lam, mu, k, residue)
                            )
                    shapes += 1

    def product_coefficients(shifts):
        """Descending coefficients of the product of (t + shift)."""
        coefficients = [1]
        for shift in shifts:
            updated = [0] * (len(coefficients) + 1)
            for i, coefficient in enumerate(coefficients):
                updated[i] += coefficient
                updated[i + 1] += coefficient * shift
            coefficients = updated
        return coefficients

    target = [3, 10, 9, 2, 0]
    first_word = product_coefficients((0, 0, 1, 2))
    second_word = product_coefficients((0, 1, 1, 2))
    if [2 * a + b for a, b in zip(first_word, second_word)] != target:
        raise AssertionError("cap-2 witness for (3,3)/(2)")

    for h in range(3, 31):
        lam = (h + 2, 3) + (1,) * (h - 1)
        mu = (2,) + (0,) * h
        derivative = order_polynomial_derivative_at_minus_k(lam, mu, h - 1)
        expected = Fraction(
            factorial(h + 1) * factorial(h),
            factorial(2 * h + 2),
        )
        if derivative != expected or derivative <= 0:
            raise AssertionError(("height-cap family", h, derivative, expected))

    print(f"PASS connected non-NW shapes: {shapes}")
    print(f"PASS exact derivative/core-determinant comparisons: {derivative_checks}")
    print(f"PASS integral and signed residue checks: {residue_checks}")
    print("PASS exact cap-2 witness for (3,3)/(2)")
    print("PASS family derivative formula for h=3..30")


if __name__ == "__main__":
    main()

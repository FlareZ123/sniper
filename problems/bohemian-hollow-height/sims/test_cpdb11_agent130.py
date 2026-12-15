#!/usr/bin/env python3
"""Independent exact regression for Agent60's CPDB Conjecture 11 proof.

Uses Newton identities and fraction-free determinants, independently of the
Hessenberg block-partition bound used in the manuscript.
"""
from fractions import Fraction
from math import comb


def sign_bound(n, r, parity):
    return sum(
        2**k * comb(r-k-1, k-1) * comb(n-r+k, k)
        for k in range(1, r // 2 + 1)
        if k % 2 == parity
    )


def universal_bound(n):
    return max(
        [1] + [
            sign_bound(n, r, parity)
            for r in range(2, n + 1)
            for parity in (0, 1)
        ]
    )


def matrix(n, lengths):
    # Subdiagonal 1; zero diagonal; value 2 at block lengths in lengths.
    return [
        [
            1 if i == j + 1 else 2 if j - i + 1 in lengths else 0
            for j in range(n)
        ]
        for i in range(n)
    ]


def matmul(a, b):
    return [
        [sum(x * y for x, y in zip(row, col)) for col in zip(*b)]
        for row in a
    ]


def charpoly(a):
    """det(xI-A), by Newton identities from integer power traces."""
    n = len(a)
    power = [[int(i == j) for j in range(n)] for i in range(n)]
    traces = [0]
    for _ in range(n):
        power = matmul(power, a)
        traces.append(sum(power[i][i] for i in range(n)))
    coeffs = [1]
    for k in range(1, n + 1):
        numerator = -sum(
            coeffs[k-j] * traces[j] for j in range(1, k + 1)
        )
        assert numerator % k == 0
        coeffs.append(numerator // k)
    return coeffs


def det_bareiss(a):
    """Exact fraction-free determinant."""
    a = [row[:] for row in a]
    n = len(a)
    sign, previous = 1, 1
    for k in range(n - 1):
        pivot_row = next((i for i in range(k, n) if a[i][k]), None)
        if pivot_row is None:
            return 0
        if pivot_row != k:
            a[k], a[pivot_row] = a[pivot_row], a[k]
            sign = -sign
        pivot = a[k][k]
        for i in range(k + 1, n):
            for j in range(k + 1, n):
                numerator = a[i][j] * pivot - a[i][k] * a[k][j]
                assert numerator % previous == 0
                a[i][j] = numerator // previous
        for i in range(k + 1, n):
            a[i][k] = 0
        previous = pivot
    return sign * a[-1][-1]


def poly_add(a, b):
    size = max(len(a), len(b))
    out = [0] * size
    for i, value in enumerate(a):
        out[i + size - len(a)] += value
    for i, value in enumerate(b):
        out[i + size - len(b)] += value
    return out


def poly_scale(a, scalar):
    return [scalar * value for value in a]


def poly_x(a):
    return a + [0]


def eval_i(coeffs, degree):
    """Return exact (real, imag) coordinates of P(i)."""
    real = imag = 0
    for j, coefficient in enumerate(coeffs):
        phase = (degree - j) % 4
        if phase == 0:
            real += coefficient
        elif phase == 1:
            imag += coefficient
        elif phase == 2:
            real -= coefficient
        else:
            imag -= coefficient
    return real, imag


def main():
    expected = [2, 4, 6, 12, 24, 48, 100, 246, 488]
    attaining_r = [2, 2, 2, 4, 4, 5, 7, 7, 7]
    for n, target in enumerate(expected, 2):
        lengths = {2} if n <= 6 else {2, 3} if n == 7 else {2, 3, 7}
        a = matrix(n, lengths)
        coeffs = charpoly(a)
        assert universal_bound(n) == target
        if n == 6:
            # The maximum has a tie at r=4 and r=5; the chosen witness attains r=4.
            assert sign_bound(6, 4, 0) == sign_bound(6, 5, 0) == 24
        assert max(map(abs, coeffs)) == target
        assert abs(coeffs[attaining_r[n-2]]) == target
        for x in range(-n, n + 1):
            evaluated = sum(c * x ** (n-j) for j, c in enumerate(coeffs))
            determinant = det_bareiss([
                [x * int(i == j) - a[i][j] for j in range(n)]
                for i in range(n)
            ])
            assert determinant == evaluated
        print(f"order {n}: exact bound and witness = {target}")

    # Independent recurrence and exact order-eight counterexample.
    polynomials = [[1]]
    for n in range(1, 11):
        value = poly_x(polynomials[n-1])
        for length in (2, 3, 7):
            if n >= length:
                value = poly_add(
                    value, poly_scale(polynomials[n-length], -2)
                )
        polynomials.append(value)
        assert value == charpoly(matrix(n, {2, 3, 7}))
    assert polynomials[8] == [
        1, 0, -14, -12, 60, 80, -56, -100, -8
    ]
    assert max(map(abs, polynomials[8])) == 100
    print("order 8 polynomial independently verified; height 100 > 96")

    # Phase-aligned length-2/6 family: P_n(i) = i^n s_n.
    s = [1]
    for n in range(1, 21):
        s.append(
            s[n-1]
            + (2 * s[n-2] if n >= 2 else 0)
            + (2 * s[n-6] if n >= 6 else 0)
        )
        coeffs = charpoly(matrix(n, {2, 6}))
        phase = n % 4
        target = (
            (s[n], 0) if phase == 0 else
            (0, s[n]) if phase == 1 else
            (-s[n], 0) if phase == 2 else
            (0, -s[n])
        )
        assert eval_i(coeffs, n) == target
        assert sum(map(abs, coeffs)) >= s[n]

    r = Fraction(81, 40)
    growth_factor = 1/r + 2/r**2 + 2/r**6
    assert growth_factor > 1
    c = min(Fraction(s[j], 1) / r**j for j in range(6))
    for n in range(21):
        assert Fraction(s[n], 1) >= c * r**n
    for m in range(2, 21):
        x = 3 * 2 ** (m - 1)
        phi_x = 2 ** (m - 1)
        assert x - phi_x == 2 ** m
    print(f"exact growth factor = {growth_factor} > 1")
    print("ALL INDEPENDENT EXACT CHECKS PASSED")


if __name__ == "__main__":
    main()

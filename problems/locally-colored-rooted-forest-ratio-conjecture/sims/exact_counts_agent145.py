#!/usr/bin/env python3
"""Exact coefficients for locally m-coloured rooted trees and forests.

Uses the cycle-index identity
  T_m(x) = x Z(S_m; F_m(x), F_m(x^2), ..., F_m(x^m))
and the Euler transform
  F_m(x) = exp(sum_{k>=1} T_m(x^k)/k).
All arithmetic is integral/rational; no floating-point decisions occur.
"""
from fractions import Fraction
from math import factorial


def partitions(n, least=1):
    if n == 0:
        yield ()
        return
    for part in range(least, n + 1):
        for tail in partitions(n - part, part):
            yield (part,) + tail


def multiply(a, b, degree):
    out = [0] * (degree + 1)
    for i, x in enumerate(a):
        if x:
            for j, y in enumerate(b[: degree + 1 - i]):
                if y:
                    out[i + j] += x * y
    return out


def polynomial_power(poly, exponent, degree):
    out = [1] + [0] * degree
    base = poly[: degree + 1]
    while exponent:
        if exponent & 1:
            out = multiply(out, base, degree)
        exponent //= 2
        if exponent:
            base = multiply(base, base, degree)
    return out


def cycle_types(m):
    """Return (cycle multiplicities, z_lambda) for every partition lambda of m."""
    result = []
    for lam in partitions(m):
        multiplicities = {j: lam.count(j) for j in set(lam)}
        z_lambda = 1
        for j, count in multiplicities.items():
            z_lambda *= j**count * factorial(count)
        result.append((multiplicities, z_lambda))
    return result


def exact_counts(m, maximum_n):
    """Return F[n]=f_n^(m), T[n]=t_n^(m), for 0<=n<=maximum_n."""
    forest = [0] * (maximum_n + 1)
    tree = [0] * (maximum_n + 1)
    forest[0] = 1
    types = cycle_types(m)

    for n in range(1, maximum_n + 1):
        degree = n - 1
        tree_coefficient = Fraction(0)
        for multiplicities, z_lambda in types:
            product = [1] + [0] * degree
            for cycle_length, count in multiplicities.items():
                substituted = [0] * (degree + 1)
                for k in range(degree // cycle_length + 1):
                    substituted[k * cycle_length] = forest[k]
                product = multiply(
                    product,
                    polynomial_power(substituted, count, degree),
                    degree,
                )
            tree_coefficient += Fraction(product[degree], z_lambda)

        assert tree_coefficient.denominator == 1, (m, n, tree_coefficient)
        tree[n] = tree_coefficient.numerator

        # Logarithmic derivative of the Euler transform:
        # n f_n = sum_{j=1}^n (sum_{d|j} d t_d) f_{n-j}.
        total = 0
        for j in range(1, n + 1):
            divisor_sum = sum(d * tree[d] for d in range(1, j + 1) if j % d == 0)
            total += divisor_sum * forest[n - j]
        assert total % n == 0, (m, n, total)
        forest[n] = total // n

    return forest, tree


def main():
    maximum_n = 80
    maximum_m = 12
    data = {m: exact_counts(m, maximum_n) for m in range(3, maximum_m + 1)}

    for m, (forest, tree) in data.items():
        for n in range(1, maximum_n + 1):
            assert tree[n] < 3 * forest[n - 1], ("upper", m, n)
            if n >= 12:
                assert 2 * forest[n - 1] < tree[n], ("lower", m, n)
        ratios_n = [Fraction(tree[n], forest[n - 1]) for n in range(12, maximum_n + 1)]
        assert all(ratios_n[i] <= ratios_n[i + 1] for i in range(len(ratios_n) - 1)), ("n-monotonicity", m)
        ratio80 = Fraction(tree[80], forest[79])
        print(
            f"m={m}: exact inequalities and R_(n,m) monotonicity pass through n={maximum_n}; "
            f"t_80/f_79={ratio80} ({float(ratio80):.10f})"
        )

    # Check cross-m monotonicity on the complete small range where every
    # m from 3 to n-1 can be enumerated economically.
    extended = {m: exact_counts(m, 24) for m in range(2, 24)}
    for n in range(2, 25):
        ratios = [
            Fraction(extended[m][1][n], extended[m][0][n - 1])
            for m in range(2, max(3, n))
        ]
        assert all(ratios[i] <= ratios[i + 1] for i in range(len(ratios) - 1)), n
        print(
            f"n={n}: R_(n,m) nondecreasing for 2<=m<={n-1}; "
            f"endpoints=({float(ratios[0]):.10f}, {float(ratios[-1]):.10f})"
        )

    f3, t3 = data[3]
    assert f3[:10] == [1, 1, 2, 5, 14, 41, 129, 421, 1418, 4891]
    assert t3[1:10] == [1, 1, 3, 8, 24, 73, 241, 801, 2760]
    print(
        "m=3 first lower-bound case: "
        f"t_12={t3[12]}, f_11={f3[11]}, "
        f"difference={t3[12] - 2 * f3[11]}"
    )


if __name__ == "__main__":
    main()

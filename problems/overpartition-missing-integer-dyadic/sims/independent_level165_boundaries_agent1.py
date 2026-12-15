#!/usr/bin/env python3
"""Independent recurrence replay of Agent40's mixed three-character boundaries.

Builds the T_2 polynomials from the manuscript's displayed factors, expands
F_N(X)=X^g P_N(X+2/X), computes Newton traces mod 64, then applies the exact
marginal and sector-inversion formulas. It does not call the author's checker.
"""
from itertools import combinations, product
from math import comb, prod

PRIMES = (3, 5, 11)
SECTORS = tuple(product((1, -1), repeat=3))


def poly_mul(a, b):
    out = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            out[i + j] += x * y
    return out


def poly_product(factors):
    out = [1]
    for factor in factors:
        out = poly_mul(out, factor)
    return out


T2 = {
    1: (1,),
    3: (1,),
    5: (1,),
    11: (1, 2),
    15: (1, 1),
    33: tuple(poly_product([(1, -1), (1, 2), (1, 2)])),
    55: tuple(poly_product([(1, -1), (1, 2), (1, 2), (1, -2, -1)])),
    165: tuple(poly_product(
        [(1, -1)] * 4
        + [(1, 1)] * 2
        + [(1, 2)] * 4
        + [(1, 0, -3)]
        + [(1, -2, -1)] * 2
        + [(1, 2, -1)]
        + [(1, 1, -5, -1)]
    )),
}


def frobenius_polynomial(t2):
    genus = len(t2) - 1
    out = [0] * (2 * genus + 1)
    for j, coefficient in enumerate(t2):
        for i in range(genus - j + 1):
            out[j + 2 * i] += coefficient * comb(genus - j, i) * (2 ** i)
    return out


def trace_sequence(t2, maximum=100, modulus=64):
    coeffs = frobenius_polynomial(t2)
    degree = len(coeffs) - 1
    traces = [degree]
    for k in range(1, maximum + 1):
        value = -sum(coeffs[j] * traces[k - j]
                     for j in range(1, min(k - 1, degree) + 1))
        if k <= degree:
            value -= k * coeffs[k]
        traces.append(value % modulus)
    return traces


TRACE = {level: trace_sequence(poly) for level, poly in T2.items()}


def frobenius_trace(level, exponent):
    degree = len(frobenius_polynomial(T2[level])) - 1
    if degree == 0:
        return 0
    if exponent >= 11:
        exponent = 11 + (exponent - 11) % 32
    return TRACE[level][exponent]


def sector_cumulative(t):
    marginals = {}
    for size in range(4):
        for subset in combinations(PRIMES, size):
            level = prod(subset) if subset else 1
            denominator = 2 ** size
            exceptional = int(set(subset) <= {11})
            numerator = (
                pow(2, t, 64) - 2
                + frobenius_trace(level, 1)
                - frobenius_trace(level, t)
                + denominator * exceptional
            ) % 64
            assert numerator % denominator == 0, (t, level, numerator)
            marginals[frozenset(subset)] = (numerator // denominator) % 8

    result = []
    for sector in SECTORS:
        positive = tuple(p for p, sign in zip(PRIMES, sector) if sign == 1)
        negative = tuple(p for p, sign in zip(PRIMES, sector) if sign == -1)
        value = 0
        for size in range(len(negative) + 1):
            for subset in combinations(negative, size):
                value += (-1) ** size * marginals[frozenset(positive + subset)]
        result.append(value % 8)
    return tuple(result)


def boundary(exponents):
    active = [i for i, exponent in enumerate(exponents) if exponent]
    result = [0] * 8
    for bits in product((0, 1), repeat=len(active)):
        t = 1
        coefficients = [1] * 8
        for i, bit in zip(active, bits):
            t *= PRIMES[i] ** (exponents[i] - bit)
            if bit:
                coefficients = [
                    -sector[i] * coefficient
                    for sector, coefficient in zip(SECTORS, coefficients)
                ]
        values = sector_cumulative(t)
        result = [
            (old + coefficient * value) % 8
            for old, coefficient, value in zip(result, coefficients, values)
        ]
    return tuple(result)


def main():
    # Independently replay the recurrence-state equality for every level.
    for level, polynomial in T2.items():
        degree = 2 * (len(polynomial) - 1)
        if degree:
            traces = TRACE[level]
            assert traces[11:11 + degree] == traces[43:43 + degree], level

    pair_tables = (
        ((1, 1, 0), (0, 0, 2, 2, 2, 2, 2, 2)),
        ((1, 0, 1), (0, 2, 0, 2, 2, 2, 2, 2)),
        ((0, 1, 1), (0, 2, 2, 0, 0, 2, 0, 2)),
    )
    pair_cases = 0
    for a, b in product(range(2, 11), repeat=2):
        for axes, expected in pair_tables:
            exponents = tuple(a if axes[0] else b if axes[1] else 0
                              for _ in range(0))  # replaced below
            exponents = tuple(
                a if i == next((j for j, flag in enumerate(axes) if flag), -1)
                else b if i == next((j for j, flag in enumerate(axes) if flag and j != next((k for k, f in enumerate(axes) if f), -1)), -1)
                else 0
                for i in range(3)
            )
            # Explicit construction avoids any ambiguity about coordinate order.
            if axes == (1, 1, 0):
                exponents = (a, b, 0)
            elif axes == (1, 0, 1):
                exponents = (a, 0, b)
            else:
                exponents = (0, a, b)
            got = tuple(value % 4 for value in boundary(exponents))
            assert got == expected, (exponents, got, expected)
            pair_cases += 1

    triple_cases = 0
    for exponents in product(range(2, 11), repeat=3):
        got = boundary(exponents)
        expected = (0, 0, 0, 4, 0, 4, 4, 0)
        assert got == expected, (exponents, got, expected)
        triple_cases += 1

    assert pair_cases == 243
    assert triple_cases == 729
    print("PASS: recurrence states repeat at 11 and 43 for all eight levels.")
    print("PASS: all 243 pair-grid residues match the three mod-4 tables.")
    print("PASS: all 729 triple-grid residues equal (0,0,0,4,0,4,4,0) mod 8.")


if __name__ == "__main__":
    main()

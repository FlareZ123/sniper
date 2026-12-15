"""Exact endpoint Bernstein coefficient scan for selected FKM parameters.

For cap C, this computes P_C(z)=(1+z)^(4m) Omega(-C-1+z/(1+z))
exactly. A negative coefficient is a separating certificate against every
nonnegative shift-word representation with shifts <= C.
"""
from fractions import Fraction as F
from itertools import permutations
from math import factorial


def conv(a, b):
    out = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        if x:
            for j, y in enumerate(b):
                if y:
                    out[i + j] += x * y
    return out


def entry_poly(lo, hi, cap):
    polynomial = [1]
    for k in range(lo, hi + 1):
        polynomial = conv(polynomial, [k - cap - 1, k - cap])
    return polynomial, factorial(hi - lo + 1)


def determinant_endpoint_coefficients(d, m, cap):
    q = (2 * d, d, d, 0)
    entries = {}
    for i in range(4):
        for j in range(4):
            lo = i - j
            hi = m + q[i] - q[j] - 1
            entries[i, j] = entry_poly(lo, hi, cap)
    degree = 4 * m
    coefficients = [F(0) for _ in range(degree + 1)]
    for permutation in permutations(range(4)):
        inversions = sum(
            permutation[i] > permutation[j]
            for i in range(4) for j in range(i + 1, 4)
        )
        sign = -1 if inversions % 2 else 1
        term = [1]
        denominator = 1
        for i, j in enumerate(permutation):
            entry, entry_denominator = entries[i, j]
            term = conv(term, entry)
            denominator *= entry_denominator
        assert len(term) == degree + 1, (len(term), degree)
        for index, value in enumerate(term):
            if value:
                coefficients[index] += F(sign * value, denominator)
    return coefficients


def negative_ranges(indices):
    if not indices:
        return []
    ranges = []
    start = previous = indices[0]
    for value in indices[1:]:
        if value != previous + 1:
            ranges.append((start, previous))
            start = value
        previous = value
    ranges.append((start, previous))
    return ranges


def summarize(d, m, cap):
    coefficients = determinant_endpoint_coefficients(d, m, cap)
    negative = [i for i, value in enumerate(coefficients) if value < 0]
    zero = sum(value == 0 for value in coefficients)
    return negative_ranges(negative), zero


def main():
    ranges_146, _ = summarize(9, 145, 146)
    ranges_147, _ = summarize(9, 145, 147)
    assert ranges_146 == [(547, 579)], ranges_146
    assert ranges_147 == [], ranges_147
    print("d=9 m=145 C=146 negative coefficient range:", ranges_146)
    print("d=9 m=145 C=147: all 581 coefficients nonnegative")

    for cap in (132, 133, 134, 135, 136):
        ranges, zero = summarize(40, 120, cap)
        print(f"d=40 m=120 C={cap}: negative ranges={ranges}; zero coefficients={zero}")
        if cap >= 134 and ranges:
            raise AssertionError(
                f"NEW endpoint-coefficient obstruction beyond the known C>=134 bound: "
                f"cap={cap}, negative ranges={ranges}"
            )
    print("no endpoint-coefficient obstruction found at C=134,135,136")


if __name__ == "__main__":
    main()

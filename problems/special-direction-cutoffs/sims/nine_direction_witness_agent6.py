#!/usr/bin/env python3
"""Exact verifier for Agent 6's nine-special-direction witness over F_37."""

from collections import Counter
from math import comb

P = 37
N = 18
DIRECTIONS = (P, 0, 1, 2, 3, 4, 5, 13, 23)
LEADING = (8, 34, 4, 34, 33, 4, 4, 5, 30)
CONSTANTS = (18, 18, 18, 18, 18, 18, 18, 0, 18)
EXPECTED_VARIANCES = (96, 24, 24, 24, 24, 24, 24, 78, 24)


def ell(direction, x, y):
    return y % P if direction == P else (x + direction * y) % P


def profile(i, u):
    return (LEADING[i] * pow(u, 6, P) + CONSTANTS[i]) % P


def profile_stats(i):
    values = [profile(i, u) for u in range(P)]
    mean = sum(values) // P
    variance = sum((v - mean) ** 2 for v in values) // P
    assert sum(values) % P == 0
    assert sum((v - mean) ** 2 for v in values) % P == 0
    return mean, variance


def homogeneous_coefficients():
    # Coefficient of x^(6-j) y^j in sum_i a_i ell_i(x,y)^6.
    coeffs = []
    for j in range(7):
        total = 0
        for direction, a in zip(DIRECTIONS, LEADING):
            if direction == P:
                if j == 6:
                    total += a
            else:
                total += a * comb(6, j) * pow(direction, j, P)
        coeffs.append(total % P)
    return coeffs


def build_set():
    result = []
    w_histogram = Counter()
    for x in range(P):
        for y in range(P):
            w = sum(
                (LEADING[i] * pow(ell(direction, x, y), 6, P)
                 + CONSTANTS[i]) % P
                for i, direction in enumerate(DIRECTIONS)
            )
            w_histogram[w] += 1
            assert w in (8 * N, 8 * N + P)
            if w == 8 * N + P:
                result.append((x, y))
    return result, w_histogram


def fiber_histogram(points, direction):
    counts = [0] * P
    for x, y in points:
        counts[ell(direction, x, y)] += 1
    return Counter(counts)


def main():
    stats = [profile_stats(i) for i in range(len(DIRECTIONS))]
    assert stats == [(N, v) for v in EXPECTED_VARIANCES]
    assert sum(EXPECTED_VARIANCES) == N * (P - N)
    assert sum(CONSTANTS) % P == (8 * N) % P
    assert homogeneous_coefficients() == [0] * 7

    points, w_histogram = build_set()
    assert len(points) == P * N
    assert w_histogram == Counter({8 * N: P * (P - N), 8 * N + P: P * N})

    special = []
    ordinary = []
    for direction in range(P + 1):
        histogram = fiber_histogram(points, direction)
        if histogram == Counter({N: P}):
            ordinary.append(direction)
        else:
            special.append(direction)
            assert direction in DIRECTIONS
            assert len(histogram) > 1

    assert set(special) == set(DIRECTIONS)
    assert len(special) == 9
    assert len(ordinary) == P + 1 - 9

    print("profile (mean, variance):", stats)
    print("homogeneous coefficients:", homogeneous_coefficients())
    print("constant sum mod 37:", sum(CONSTANTS) % P)
    print("W histogram:", dict(sorted(w_histogram.items())))
    print("set size:", len(points))
    print("special directions:", special)
    for direction in special:
        print(direction, sorted(fiber_histogram(points, direction).items()))
    print("ordinary directions:", len(ordinary), "(all 37 fibers have size 18)")


if __name__ == "__main__":
    main()

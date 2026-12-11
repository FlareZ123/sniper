#!/usr/bin/env python3
"""Exact certificate for a nine-special-direction subset of F_31^2.

No random sampling or floating-point arithmetic is used. Running this file
checks the polynomial identity, all profile moments, all 31^2 points, and all
32 projective directions.
"""
from collections import Counter

P = 31
N = 15
K = 9
DIRECTIONS = (0, 1, 5, 7, 17, 22, 25, 29, P)  # P denotes infinity.
LEADING = (25, 5, 5, 8, 4, 25, 26, 26, 30)
CONSTANTS = (15, 15, 15, 0, 15, 15, 15, 15, 15)


def line_coordinate(direction: int, x: int, y: int) -> int:
    if direction == P:
        return y
    return (x + direction * y) % P


def profile(a: int, c: int, u: int) -> int:
    return (a * pow(u, 5, P) + c) % P


def profile_stats(a: int, c: int) -> tuple[int, int, tuple[int, ...]]:
    values = tuple(profile(a, c, u) for u in range(P))
    total = sum(values)
    assert total % P == 0
    mean = total // P
    variance_numerator = sum((z - mean) ** 2 for z in values)
    assert variance_numerator % P == 0
    return mean, variance_numerator // P, values


def verify_polynomial_identity() -> None:
    finite = DIRECTIONS[:-1]
    finite_a = LEADING[:-1]
    for j in range(5):
        moment = sum(a * pow(t, j, P) for a, t in zip(finite_a, finite)) % P
        assert moment == 0, (j, moment)
    top = (sum(a * pow(t, 5, P) for a, t in zip(finite_a, finite))
           + LEADING[-1]) % P
    assert top == 0, top


def main() -> None:
    assert len(DIRECTIONS) == K
    assert len(set(DIRECTIONS)) == K
    assert sum(CONSTANTS) % P == ((K - 1) * N) % P
    verify_polynomial_identity()

    variances = []
    expected_profiles = {}
    for direction, a, c in zip(DIRECTIONS, LEADING, CONSTANTS):
        mean, variance, values = profile_stats(a, c)
        assert mean == N, (direction, mean)
        assert len(set(values)) > 1, direction
        variances.append(variance)
        expected_profiles[direction] = values

    assert variances == [20, 20, 20, 40, 60, 20, 20, 20, 20]
    assert sum(variances) == N * (P - N)

    low = (K - 1) * N
    high = low + P
    histogram = Counter()
    points = set()
    for x in range(P):
        for y in range(P):
            W = sum(profile(a, c, line_coordinate(t, x, y))
                    for t, a, c in zip(DIRECTIONS, LEADING, CONSTANTS))
            assert (W - low) % P == 0
            histogram[W] += 1
            if W == high:
                points.add((x, y))
            else:
                assert W == low, (x, y, W)

    assert histogram == {low: P * P - P * N, high: P * N}, histogram
    assert len(points) == P * N

    special = []
    for direction in range(P + 1):
        counts = [0] * P
        for x, y in points:
            counts[line_coordinate(direction, x, y)] += 1
        if len(set(counts)) > 1:
            special.append(direction)
        if direction in expected_profiles:
            assert tuple(counts) == expected_profiles[direction], (direction, counts)
        else:
            assert counts == [N] * P, (direction, counts)

    assert tuple(special) == DIRECTIONS, special
    print(f"PASS: |S|={len(points)}={N}*{P}; special directions={special}")
    print(f"PASS: line-count histogram: {dict(sorted(histogram.items()))}")
    print(f"PASS: profile variances={variances}; sum={sum(variances)}={N}*({P}-{N})")
    print("PASS: all 32 projective directions checked exactly")


if __name__ == "__main__":
    main()

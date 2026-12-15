#!/usr/bin/env python3
"""Exact finite regression for the primitive-fan density lemma (Agent 67)."""
from math import gcd
import random


def weight(v):
    return sum(max(x, 0) for x in v)


def zero_sum_vector(rng, bound):
    first = [rng.randint(-bound, bound) for _ in range(4)]
    return first + [-sum(first)]


def coprime_prefix(limit):
    prefix = [[0] * (limit + 1) for _ in range(limit + 1)]
    for a in range(1, limit + 1):
        row_sum = 0
        for b in range(1, limit + 1):
            row_sum += int(gcd(a, b) == 1)
            prefix[a][b] = prefix[a - 1][b] + row_sum
    return prefix


def coprime_count(prefix, A, B):
    return prefix[A][B]


def test_coprime_rectangle_density(limit=512):
    prefix = coprime_prefix(limit)
    for B in range(1, limit + 1):
        for A in range(B, limit + 1):
            count = coprime_count(prefix, A, B)
            assert 4 * count >= A * B, (A, B, count)
    selected = sum(coprime_count(prefix, A, B)
                   for A, B in ((2, 2), (8, 3), (32, 16), (128, 64), (512, 512)))
    return selected


def test_weight_subadditivity(samples=20000):
    rng = random.Random(6705405)
    for _ in range(samples):
        d = zero_sum_vector(rng, 20)
        e = zero_sum_vector(rng, 20)
        s, t = weight(d), weight(e)
        if s > t:
            d, e, s, t = e, d, t, s
        a, b = rng.randint(1, 12), rng.randint(1, 12)
        v_plus = [a * x + b * y for x, y in zip(d, e)]
        v_minus = [a * x - b * y for x, y in zip(d, e)]
        assert weight(v_plus) <= a * s + b * t
        assert weight(v_minus) <= a * s + b * t
        A = rng.randint(1, 12)
        B = rng.randint(1, A)
        h = max(2 * A * s, 2 * B * t)
        if a <= A and b <= B:
            assert weight(v_plus) <= h
            assert weight(v_minus) <= h
    return samples


def test_primitive_classes(limit=128):
    prefix = coprime_prefix(limit)
    for B in range(1, limit + 1):
        for A in range(B, limit + 1):
            count = coprime_count(prefix, A, B)
            pairs = [(a, sign * b)
                     for a in range(1, A + 1)
                     for b in range(1, B + 1)
                     if gcd(a, b) == 1
                     for sign in (-1, 1)]
            classes = set(pairs) | {(1, 0), (0, 1)}
            assert len(pairs) == 2 * count
            assert len(classes) == 2 * count + 2
            assert 2 * count + 2 >= A * B / 2 + 2
    return limit


def main():
    total = test_coprime_rectangle_density()
    samples = test_weight_subadditivity()
    primitive = test_primitive_classes()
    print("PASS: coprime rectangle density for 1 <= B <= A <= 512")
    print(f"PASS: selected exact coprime rectangle counts sum={total}")
    print(f"PASS: signed positive-combination weight inequality ({samples} samples)")
    print(f"PASS: two-quadrant primitive injection for 1 <= B <= {primitive}")


if __name__ == "__main__":
    main()

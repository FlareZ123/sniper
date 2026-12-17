#!/usr/bin/env python3
"""Exhaustive small-N test of the poset/interval-hypergraph interpretation.

For each permutation of labelled plus-elements and block-markers, the signed
cut contribution is the independence polynomial at -1 of the hypergraph of
bad interval spans. The script tests (but does not prove) that for contiguous
unit-mass cores every individual contribution is zero or has the predicted
global sign.
"""
from collections import Counter
from fractions import Fraction
from itertools import permutations
from math import factorial


def full_cut_coefficient(profile: list[int]) -> int:
    q = len(profile) - 1
    total = sum(profile) + q + 1
    dp = [Fraction(0) for _ in range(q + 2)]
    dp[0] = Fraction(1)
    for j in range(1, q + 2):
        for i in range(1, j + 1):
            k = j - i + 1
            mass = sum(profile[i - 1:j])
            dp[j] += dp[i - 1] * (-1) ** (k - 1) * Fraction(
                factorial(k), factorial(mass + k)
            )
    value = dp[-1] * factorial(total)
    assert value.denominator == 1
    return value.numerator


def permutation_contributions(profile: list[int]) -> tuple[Counter, int]:
    n = len(profile)
    q = n - 1
    plus = [("p", i, j) for i, p in enumerate(profile) for j in range(p)]
    markers = [("b", i, 0) for i in range(n)]
    items = plus + markers
    values = Counter()
    count = 0

    for perm in permutations(items):
        position = {item: index for index, item in enumerate(perm)}
        bad_edges = []
        for i in range(n):
            for j in range(i, n):
                p_items = [x for x in plus if i <= x[1] <= j]
                b_items = [x for x in markers if i <= x[1] <= j]
                good = (
                    all(position[p_items[t]] < position[p_items[t + 1]]
                        for t in range(len(p_items) - 1))
                    and all(position[x] < position[y] for x in p_items for y in b_items)
                )
                if not good:
                    bad_edges.append(sum(1 << k for k in range(i, j)))

        contribution = 0
        for uncut in range(1 << q):
            if all((uncut & edge) != edge for edge in bad_edges):
                contribution += (-1) ** uncut.bit_count()
        values[contribution] += 1
        count += 1
    return values, count


def main() -> None:
    profiles = 0
    permutations_checked = 0
    for core_length in range(1, 4):
        for q in range(core_length, core_length + 4):
            for left in range(q + 2 - core_length):
                right = q + 1 - core_length - left
                profile = [0] * left + [1] * core_length + [0] * right
                n_objects = sum(profile) + len(profile)
                if n_objects > 9:
                    continue
                values, count = permutation_contributions(profile)
                expected_exponent = (
                    left + right if left and right else left + right - 1
                )
                expected_positive = expected_exponent % 2 == 0
                wrong = [
                    (value, multiplicity)
                    for value, multiplicity in values.items()
                    if value and ((value > 0) != expected_positive or abs(value) > 1)
                ]
                assert not wrong, (profile, expected_exponent, wrong, values)
                total = sum(value * multiplicity for value, multiplicity in values.items())
                assert total == full_cut_coefficient(profile), (
                    profile, total, full_cut_coefficient(profile)
                )
                profiles += 1
                permutations_checked += count
    print(
        f"PASS: per-permutation 0-or-predicted-sign property on {profiles} profiles "
        f"and {permutations_checked} permutations (unit core, core length <=3, N<=9)"
    )
    print("PASS: sum of permutation contributions matches the exact cut DP")
    print("NOTE: finite evidence only; the general interval-hypergraph lemma is unproved")


if __name__ == "__main__":
    main()

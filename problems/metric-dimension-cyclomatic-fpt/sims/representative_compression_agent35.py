#!/usr/bin/env python3
"""Finite exact check of the three-representative path-half lemma.

Coordinates and distances are doubled integers: marks are vertices (even
coordinates), while query points may also be edge midpoints (odd coordinates).
An exterior query has a tent profile min(s+a, D-s+b), where the endpoint
distances satisfy the path triangle inequalities. An interior query has
profile |s-x|. This checks every mark subset and every choice of its retained
interior representative for path lengths through six edges. It is finite
evidence, not a proof for arbitrary lengths.
"""
from itertools import combinations, product


def profiles(length):
    result = [("abs", x) for x in range(length + 1)]
    for left in range(length + 1):
        for right in range(length + 1):
            if abs(left - right) <= length and left + right >= length:
                result.append(("tent", left, right))
    return result


def distance_profile(profile, mark, length):
    if profile[0] == "abs":
        return abs(mark - profile[1])
    return min(mark + profile[1], length - mark + profile[2])


def check_length(length):
    marks = list(range(0, length + 1, 2))
    candidates = profiles(length)
    tested = 0
    for size in range(4, len(marks) + 1):
        for original in combinations(marks, size):
            for interior in original[1:-1]:
                retained = (original[0], interior, original[-1])
                for first, second in product(candidates, repeat=2):
                    differences = tuple(
                        distance_profile(first, s, length)
                        - distance_profile(second, s, length)
                        for s in retained
                    )
                    if differences[0] == differences[1] == differences[2]:
                        level = differences[0]
                        if any(
                            distance_profile(first, s, length)
                            - distance_profile(second, s, length) != level
                            for s in original
                        ):
                            raise AssertionError(
                                f"counterexample: length={length}, A={original}, "
                                f"R={retained}, f={first}, g={second}"
                            )
                    tested += 1
    return tested, len(candidates) ** 2


def main():
    total = 0
    for length in range(2, 13, 2):
        tested, profile_pairs = check_length(length)
        total += tested
        print(
            f"PASS length={length}: {profile_pairs} profile pairs; "
            f"{tested} representative/subset checks"
        )
    print(f"PASS: representative-compression regression checks={total}")


if __name__ == "__main__":
    main()

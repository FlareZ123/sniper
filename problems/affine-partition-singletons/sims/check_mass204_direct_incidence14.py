#!/usr/bin/env python3
"""Check the local zero-pencil weight-identification witness and e=9 scalars.

This is not a global counterexample to the AG(3,17) problem. It shows that
quotient-line multiplicities 1/2 do not force aggregate normal weights 1/2.
"""

from math import comb


def main() -> None:
    # r=11: ten unit quotient lines and one double quotient line.
    # Group five (including the double) in one direction, and two in each
    # of three other directions. This obeys the r11 class cap of five.
    direction_classes = [
        [1, 1, 1, 1, 2],
        [1, 1],
        [1, 1],
        [1, 1],
    ]
    profile = [multiplicity for group in direction_classes for multiplicity in group]
    aggregate_weights = [sum(group) for group in direction_classes]

    assert len(profile) == 11
    assert profile.count(1) == 10
    assert profile.count(2) == 1
    assert sum(profile) == 12
    assert max(map(len, direction_classes)) == 5
    assert len(direction_classes) >= 3
    assert aggregate_weights == [6, 2, 2, 2]
    assert sum(aggregate_weights) == 12
    assert aggregate_weights.count(2) == 3
    print(
        "PASS: quotient profile (ten 1s, one 2) with class sizes "
        f"{[len(g) for g in direction_classes]} gives aggregate weights "
        f"{aggregate_weights}; p2=3"
    )

    # Exact scalar replay for the separate e=9 endpoint.
    assert 150 * 19 <= 2958 < 150 * 20  # Cauchy bound forces F <= 19.
    assert 27 * 18 < 497 <= 27 * 19  # E6 bounds force F >= 19.
    possible_e6 = [x for x in range(-513, -496) if (x + 735) % 34 == 0]
    assert possible_e6 == [-497]
    assert 19 * 18 - comb(19, 2) == 171  # Bonferroni union lower bound.
    assert 174 - 171 == 3
    assert 3 * 2 < 58  # Remaining mass cannot supply V=58.
    print("PASS: e=9 Cauchy, E6 congruence, union, and collision scalars")


if __name__ == "__main__":
    main()

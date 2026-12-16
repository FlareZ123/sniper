#!/usr/bin/env python3
"""Exhaustive exact admissibility audit for Agent 4's fractional profiles."""
from itertools import combinations
from profile_lp_certificates_agent4 import AFFINE_CASES, profile_gap

CASES = [
    ((5, 8), 4, 12, 13, 3),
    ((5, 12), 4, 8, 9, 3),
]


def audit(case, expected):
    common, singleton, five, forced, target = expected
    types = tuple(g for g in range(4, 16) if g not in common)
    all_profiles = list(combinations(types, 5))
    admissible = [
        P for P in all_profiles
        if min(profile_gap(common, P, w) for w in range(16)) >= 0
    ]
    assert len(all_profiles) == 252
    assert len(admissible) == 75
    assert all(forced in P for P in admissible)

    _E, C, S, F, d2, terms = case
    assert set(C) == set(common) and S == singleton and F == five
    assert d2[forced] == target == 3
    assert sum(d2.values()) == 10

    invalid = [
        (P, c2, min(profile_gap(C, P, w) for w in range(16)))
        for P, c2 in terms
        if min(profile_gap(C, P, w) for w in range(16)) < 0
    ]
    expected_invalid = 11 if common == (5, 8) else 3
    assert len(invalid) == expected_invalid
    assert all(gap == -2 for _P, _c, gap in invalid)

    # Every admissible P contains forced, so total coefficient and forced
    # marginal are identical for every affine combination of admissible P.
    # The target demands 2 and 3 respectively: exact contradiction.
    return len(admissible), invalid


def main():
    for i, expected in enumerate(CASES):
        count, invalid = audit(AFFINE_CASES[i], expected)
        print(f"case {i+1}: {count}/252 admissible profiles; "
              f"all contain type {expected[3]}")
        print(f"  prior signed list: {len(invalid)} inadmissible terms, "
              "each with minimum gap -2")
        print("  affine obstruction: total coefficient 2 != forced marginal 3")
    print("PASS: neither fractional target is an affine combination of "
          "genuinely minimum-weight five-subset profiles")


if __name__ == "__main__":
    main()

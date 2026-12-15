#!/usr/bin/env python3
"""Exact regression for the necessary inactive-left bound in a pure (4,5) factor."""
from itertools import product


def check_profile(profile):
    assert all(x in (0, 1, 4) for x in profile)
    n = len(profile)
    if 4 * n % 5:
        return
    r = 4 * n // 5
    if sum(profile) != 3 * r:
        return
    inactive = profile.count(4)
    assert 12 * inactive >= 7 * r, (profile, inactive, r)


def exhaustive_count_profiles(n):
    # The proof only depends on the multiplicities of 0,1,4. Enumerate every
    # multiplicity triple, including every admissible omitted-degree profile.
    if 4 * n % 5:
        return 0
    r = 4 * n // 5
    checked = 0
    for a in range(n + 1):
        for b in range(n - a + 1):
            c = n - a - b
            if 4 * a + b == 3 * r:
                assert 12 * a >= 7 * r, (n, a, b, c, r)
                checked += 1
    return checked


def main():
    checked = 0
    for profile in product((0, 1, 4), repeat=5):
        check_profile(profile)
        checked += 1
    multiplicities = sum(exhaustive_count_profiles(n) for n in range(5, 1001, 5))
    # AG(2,4): ten fully omitted, eight omitted once, two never omitted.
    ag = [4] * 10 + [1] * 8 + [0] * 2
    check_profile(ag)
    assert sum(ag) == 48 and 12 * ag.count(4) == 120 >= 112
    print(f"PASS: {checked} length-5 profiles; {multiplicities} exact multiplicity cases; AG(2,4) profile")


if __name__ == "__main__":
    main()

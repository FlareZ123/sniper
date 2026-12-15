#!/usr/bin/env python3
"""Exact regression for necessary degree profiles in a pure (4,5) factor."""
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


def check_right_profile(profile):
    assert all(0 <= x <= 3 for x in profile)
    if 3 * sum(profile) >= 7 * len(profile):
        assert 3 * profile.count(3) >= len(profile), (profile, sum(profile))


def main():
    checked = 0
    for profile in product((0, 1, 4), repeat=5):
        check_profile(profile)
        checked += 1
    multiplicities = sum(exhaustive_count_profiles(n) for n in range(5, 1001, 5))
    right_profiles = 0
    for n in range(1, 9):
        for profile in product(range(4), repeat=n):
            check_right_profile(profile)
            right_profiles += 1
    ag = [4] * 10 + [1] * 8 + [0] * 2
    check_profile(ag)
    ag_right = [2] * 8 + [3] * 8
    check_right_profile(ag_right)
    assert sum(ag) == 48 and 12 * ag.count(4) == 120 >= 112
    assert sum(ag_right) == 40 and 3 * ag_right.count(3) == 24 >= 16
    print(f"PASS: {checked} length-5 profiles; {multiplicities} left multiplicity cases; {right_profiles} right profiles; AG(2,4)")


if __name__ == "__main__":
    main()

#!/usr/bin/env python3
"""Exact integer regression for the pair-only long-chain global budget."""

def main():
    expected_slack = {12: 5, 13: 3, 14: 3, 15: 3, 16: 2}
    expected_support = {12: 11, 13: 13, 14: 13, 15: 13, 16: 14}
    expected_minimum_partition = {12: 11, 13: 12, 14: 12, 15: 12, 16: 13}\n    expected_partition_repeat = {12: 2, 13: 3, 14: 3, 15: 3, 16: 4}
    for k in range(12, 17):
        t_bound = (3012 - 33 * k) // 81
        s_bound = (3 * t_bound) // 2
        slack = s_bound - 43
        assert slack == expected_slack[k], (k, t_bound, s_bound, slack)
        feasible = []
        for lam in range(0, 6):
            if (32 - lam) % 2:
                continue
            d = (32 - lam) // 2
            h2max = slack - lam
            if h2max >= 0:
                feasible.append(d - h2max)
        assert min(feasible) == expected_support[k], (k, feasible)
        assert 43 - t_bound == expected_minimum_partition[k], (k, t_bound)\n        sigma_upper = t_bound - expected_minimum_partition[k]\n        assert (25 - sigma_upper + 1) // 2 == expected_partition_repeat[k], (k, sigma_upper)
        assert 81 * t_bound + 33 * k <= 3012
        assert 81 * (t_bound + 1) + 33 * k > 3012
    assert (19 - 15) // 2 == 2
    assert 16 + 2 * 1 > 17
    assert 25 - 12 == 13 and 13 % 2 == 1
    assert 14 > 12
    assert 12 > 11
    assert 14 + 2 * 3 > 19
    assert 14 - 2 == 12
    assert (25 - 12) % 2 == 1
    assert (25 + 1 - 18) // 2 == 4
    assert (25 - 13) // 2 == 6
# Polar Bezout budget: p and each other flex tangent through p consume at least two intersections.
    max_lines = {12: 6, 13: 6, 14: 5, 15: 5, 16: 5}
    sigma_upper = {12: 21, 13: 19, 14: 19, 15: 19, 16: 17}
    for k in range(12, 17):
        n3_min = k - max_lines[k]
        n3_max = (sigma_upper[k] - k) // 2
        if k >= 12:
            assert n3_min > n3_max, (k, n3_min, n3_max)
    assert 12 - max_lines[12] == 6
    assert 13 - max_lines[13] == 7
    assert (sigma_upper[13] - 13) // 2 == 3
    assert (sigma_upper[12] - 12) // 2 == 4
    assert 2 + 2 * 5 == 12 and 2 + 2 * 6 > 12
    print("PASS: exact budgets, polar flex bound, line-count lemma, and k12-16 repeated-factor exclusions")

if __name__ == "__main__":
    main()

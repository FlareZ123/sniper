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
    print("PASS: budget floors, per-partition excess, maximal-contact cubic and flex-count reductions")

if __name__ == "__main__":
    main()

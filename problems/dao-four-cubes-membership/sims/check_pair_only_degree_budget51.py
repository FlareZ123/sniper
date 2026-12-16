#!/usr/bin/env python3
"""Exact integer regression for the pair-only long-chain budget and flex refinement."""

def main():
    expected_slack = {12: 5, 13: 3, 14: 3, 15: 3, 16: 2}
    expected_support = {12: 11, 13: 13, 14: 13, 15: 13, 16: 14}
    expected_minimum_partition = {12: 11, 13: 12, 14: 12, 15: 12, 16: 13}
    expected_partition_repeat = {12: 2, 13: 3, 14: 3, 15: 3, 16: 4}
    max_lines = {12: 5, 13: 5, 14: 4, 15: 4, 16: 4}
    sigma_upper = {12: 21, 13: 19, 14: 19, 15: 19, 16: 17}
    expected_n3_min = {12: 7, 13: 8, 14: 10, 15: 11, 16: 12}
    expected_n3_max = {12: 4, 13: 3, 14: 2, 15: 2, 16: 0}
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
        assert 43 - t_bound == expected_minimum_partition[k]
        sigma = t_bound - expected_minimum_partition[k]
        assert (25 - sigma + 1) // 2 == expected_partition_repeat[k]
        assert 81 * t_bound + 33 * k <= 3012
        assert 81 * (t_bound + 1) + 33 * k > 3012
        n3_min = k - max_lines[k]
        n3_max = (sigma_upper[k] - k) // 2
        assert n3_min == expected_n3_min[k]
        assert n3_max == expected_n3_max[k]
        assert n3_min > n3_max, (k, n3_min, n3_max)
    assert 2 + 2 * 5 == 12 and 2 + 2 * 6 > 12
    assert 16 - 4 == 12
    assert 4 + 7 == 11 < 16
    print("PASS: exact budgets, sharpened flex counts, k=12..16 cubic contradictions, and k=16 repeated-component exclusion")

if __name__ == "__main__":
    main()

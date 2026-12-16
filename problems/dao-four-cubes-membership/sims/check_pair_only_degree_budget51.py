#!/usr/bin/env python3
"""Exact integer regression for the pair-only long-chain global budget."""

def main():
    expected_slack = {12: 5, 13: 4, 14: 4, 15: 3, 16: 3}
    expected_support = {12: 11, 13: 12, 14: 12, 15: 13, 16: 13}
    for k in range(12, 17):
        bound = (690 - 33 * k) // 54
        assert bound == expected_slack[k], (k, bound)
        feasible = []
        for lam in range(0, 6):
            if (32 - lam) % 2:
                continue
            d = (32 - lam) // 2
            h2max = bound - lam
            if h2max >= 0:
                feasible.append(d - h2max)
        assert min(feasible) == expected_support[k], (k, feasible)
        assert 27 * 2 * (43 + bound) + (33 * k - 36) <= 2976
        assert 27 * 2 * (43 + bound + 1) + (33 * k - 36) > 2976
    print("PASS: five contact orders, exact slack floors, repeated-support lower bounds")

if __name__ == "__main__":
    main()

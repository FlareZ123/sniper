#!/usr/bin/env python3
"""Compare the staircase envelope with the established full-prefix formula."""

import json


def ceildiv(a, b):
    return -((-a) // b)


def full_prefix_index(demands):
    a = sorted(demands, reverse=True)
    gains = sorted((value - (i % 2) for i, value in enumerate(a)), reverse=True)
    difference, prefix = ceildiv(len(a), 2), 0
    for u, gain in enumerate(gains, 1):
        prefix += gain
        difference = max(difference, ceildiv(2 * prefix + u * (u + 1), 4 * u))
    return difference


def main():
    checks = 0
    for S in range(1, 41):
        for K in range(S, 2 * S):
            t = K - S
            demands = [min(S - 1, K - i) for i in range(1, S + 1)]
            L = S * (S - 1) // 2 + S * t - t * (t + 1) // 2
            envelope = max(ceildiv(S, 2), ceildiv(L + ceildiv(S * S, 2), 2 * S))
            if envelope != full_prefix_index(demands):
                raise ValueError((S, K, envelope, full_prefix_index(demands)))
            if max(value + i for i, value in enumerate(demands, 1)) != K:
                raise ValueError("edge ranking mismatch")
            checks += 1
    print(json.dumps({"status": "PASS", "profile_comparisons": checks,
                      "S_range": [1, 40], "K_range": "S through 2S-1",
                      "reference": "established arbitrary-demand radius-two prefix formula",
                      "negative_search_used": False}, indent=2))


if __name__ == "__main__":
    main()

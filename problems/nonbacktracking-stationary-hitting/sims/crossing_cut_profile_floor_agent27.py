#!/usr/bin/env python3
"""Exact min-plus DP for the degree-defect/special-path crossing-cut floor."""

MAX_T = 60
INF = 10**9


def region_floor(m):
    """Least integer j+s forced by a boundary-four region of order m."""
    numerator = m * (15 - m) - 4
    return max(0, (numerator + 1) // 2)


# dp[k][t] is the minimum sum of region_floor over k positive region sizes
# whose total is t. Every ordered composition is covered by this recurrence.
dp = [[INF] * (MAX_T + 1) for _ in range(5)]
dp[0][0] = 0
for k in range(1, 5):
    for total in range(k, MAX_T + 1):
        dp[k][total] = min(
            dp[k - 1][total - m] + region_floor(m)
            for m in range(1, total - k + 2)
            if dp[k - 1][total - m] < INF
        )

floor = {t: dp[4][t] for t in range(4, MAX_T + 1)}
small_t = [20, 26, 31, 35, 38, 40, 41, 41, 40, 38, 35, 31, 26, 20]
assert [floor[t] for t in range(4, 18)] == small_t
assert all(floor[t] == 15 for t in range(18, 32))
assert all(floor[t] == 10 for t in range(32, 46))
assert all(floor[t] == 5 for t in range(46, 60))
assert floor[60] == 0

print("t=4..17:", [floor[t] for t in range(4, 18)])
print("18<=t<=31: 15; 32<=t<=45: 10; 46<=t<=59: 5; t=60: 0")
print("All 4-part positive compositions through t=60 checked by exact integer DP.")

#!/usr/bin/env python3
"""Exact integer arithmetic for one explicit monochromatic-hub counterexample.

No graph is enumerated.  The mathematical inputs are the proved Walsh/cograph
bound and the exact uniform-cross monochromatic-distance identity.  This file
checks the powers, block counts, and strict numerical error margin.
"""

from math import comb
import json

S = 2 ** 20
large = 8 * S
n = 10 * S
assert S == 1024 ** 2
sqrt_S = 1024
S_three_halves = S * sqrt_S

depths = []
for size, depth in ((S, 35), (large, 40)):
    # (3/2)^depth >= size, using integers only.
    assert 3 ** depth >= size * 2 ** depth
    assert 3 ** (depth - 1) < size * 2 ** (depth - 1)
    depths.append({"size": size, "exact_ceiling_log_three_halves": depth,
                   "three_to_depth": 3 ** depth,
                   "size_times_two_to_depth": size * 2 ** depth,
                   "three_to_previous": 3 ** (depth - 1),
                   "size_times_two_to_previous": size * 2 ** (depth - 1)})

# 8^(3/2)<23 follows by squaring positive numbers.
assert 8 ** 3 < 23 ** 2
error_coefficient_upper = 23 * 40 + 2 * 35
assert error_coefficient_upper == 990
assert S_three_halves % 4 == 0
epsilon_strict_upper = (S_three_halves // 4) * error_coefficient_upper

m_A = comb(large, 2)
m_B = m_C = comb(S, 2)
X = 17 * S ** 2
M = m_A + m_B + m_C
m = comb(n, 2)
assert M + X == m
assert m_A - X >= m_B

margin = m_B - 2 * epsilon_strict_upper
assert margin == 18_253_086_720 > 0
assert margin == (S_three_halves // 2) * (sqrt_S - 990) - S // 2

print(json.dumps({
    "S": S,
    "block_sizes": [large, S, S],
    "vertices": n,
    "initially_used_colours": [1, 2, 3],
    "fresh_target_colour": 4,
    "walsh_dimensions": [23, 20, 20],
    "depth_checks": depths,
    "sqrt_eight_cubed_check": {"left": 8 ** 3, "right": 23 ** 2, "strict": True},
    "S_three_halves": S_three_halves,
    "epsilon_strict_upper": epsilon_strict_upper,
    "twice_epsilon_strict_upper": 2 * epsilon_strict_upper,
    "internal_pair_counts": [m_A, m_B, m_C],
    "cross_pair_count": X,
    "total_pair_count": m,
    "two_m": 2 * m,
    "spread_excess_strictly_greater_than": margin,
    "integer_spread_excess_at_least": margin + 1,
    "integer_spread_at_least": 2 * m + margin + 1,
    "result": "PASS",
}, indent=2))

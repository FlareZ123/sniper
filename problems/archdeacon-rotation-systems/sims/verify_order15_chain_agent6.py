#!/usr/bin/env python3
"""Exact integer audit of the conditional Archdeacon deletion-cut chain."""
from math import comb

# M_k is the asserted global cap for order k; q_k is the high-family cut.
M = {5: 4, 6: 12, 7: 26, 8: 52, 9: 90, 10: 150,
     11: 230, 12: 345, 13: 490, 14: 686}
q = {5: 3, 6: 10, 7: 24, 8: 47, 9: 85, 10: 142,
     11: 223, 12: 335, 13: 484, 14: 678, 15: 925}

for n in range(6, 16):
    threshold = q[n]
    parent = q[n - 1]
    total = (n - 4) * threshold
    two_parent_bound = M[n - 1] + (n - 1) * (parent - 1)
    assert two_parent_bound < total, (n, two_parent_bound, total)
    ceil_parent = (total + n - 1) // n
    assert n * ceil_parent >= total
    assert n * (ceil_parent - 1) < total
    assert ceil_parent >= parent, (n, ceil_parent, parent)

def H(n):
    return (n // 2) * ((n - 1) // 2) * ((n - 2) // 2) * ((n - 3) // 2) // 4

assert comb(14, 4) - H(14) == 686
assert comb(15, 4) - H(15) == 924
assert q[15] == 925
assert 490 + 13 * 483 == 6769 < 6780 == 10 * 678
assert (10 * 678 + 13) // 14 == 485
assert 686 + 14 * 677 == 10164 < 10175 == 11 * 925
assert (11 * 925 + 14) // 15 == 679
print("PASS: all ten deletion cuts, ceilings, and order-14/15 target thresholds")

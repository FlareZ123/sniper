#!/usr/bin/env python3
"""Exact certificate for gamma_3^4(C_16 strong C_29) = 13."""
from itertools import combinations

M, N, D, P = 16, 29, 3, 4
CENTERS = [
    (0, 0), (0, 6), (2, 13), (4, 20), (5, 5), (5, 27),
    (7, 12), (9, 19), (10, 26), (11, 4), (12, 11),
    (14, 18), (15, 23),
]

def cyclic_distance(a, b, modulus):
    return min((a - b) % modulus, (b - a) % modulus)

assert len(CENTERS) == 13
assert len(set(CENTERS)) == 13

for x in range(M):
    for y in range(N):
        assert any(
            cyclic_distance(x, a, M) <= D
            and cyclic_distance(y, b, N) <= D
            for a, b in CENTERS
        ), (x, y)

for (x, y), (a, b) in combinations(CENTERS, 2):
    dx = cyclic_distance(x, a, M)
    dy = cyclic_distance(y, b, N)
    assert max(dx, dy) >= P + 1, ((x, y), (a, b), dx, dy)

row_counts = [
    sum(1 for _, y in CENTERS if (y - start) % N <= 2 * D)
    for start in range(N)
]
assert min(row_counts) >= (M + 2 * D) // (2 * D + 1)
assert 7 * len(CENTERS) >= N * ((M + 2 * D) // (2 * D + 1))
assert (N * ((M + 2 * D) // (2 * D + 1)) + 6) // 7 == 13

print("PASS: 13 centers dominate all 464 vertices and form a 4-packing.")
print("PASS: all 78 pair distances are at least 5.")
print("PASS: every seven-row interval contains at least 3 centers; lower bound 13.")
print("Seven-row counts:", row_counts)

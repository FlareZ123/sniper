#!/usr/bin/env python3
"""Exact exclusion of edge-to-edge p=11 spherical quadrilateral tilings."""
from fractions import Fraction as F

P = 11
ANGLE_SUM_PAIR = F(13, 11)  # alpha + beta = (26/11)/2
LOW = F(2, 11)


def vertex_patterns():
    return tuple((a, b) for a in range(11) for b in range(11)
                 if 3 <= a + b <= 10)


patterns = vertex_patterns()
pairs = set()
for a0, b0 in patterns:
    if a0 == b0:
        continue  # would require 13*a0/11 = 2, impossible
    alpha = F(22 - 13 * b0, 11 * (a0 - b0))
    beta = ANGLE_SUM_PAIR - alpha
    if LOW < alpha <= beta < 1:
        pairs.add((alpha, beta))

expected = {
    (F(1, 2), F(15, 22)): (4, 0),
    (F(2, 5), F(43, 55)): (5, 0),
    (F(1, 3), F(28, 33)): (6, 0),
    (F(2, 7), F(69, 77)): (7, 0),
    (F(1, 4), F(41, 44)): (8, 0),
    (F(2, 9), F(95, 99)): (9, 0),
    (F(1, 5), F(54, 55)): (10, 0),
    (F(9, 22), F(17, 22)): (3, 1),
    (F(3, 11), F(10, 11)): (4, 1),
    (F(9, 44), F(43, 44)): (5, 1),
    (F(4, 11), F(9, 11)): (1, 2),
    (F(17, 33), F(2, 3)): (0, 3),
}
assert pairs == set(expected), (pairs, expected)

for alpha, beta in sorted(pairs):
    allowed = [(a, b) for a, b in patterns if a * alpha + b * beta == 2]
    assert allowed == [expected[(alpha, beta)]], (alpha, beta, allowed)
    a, b = allowed[0]
    assert (13 * a, 13 * b) != (22, 22)
    print(f"alpha={alpha}, beta={beta}; unique vertex pattern={allowed[0]}")

print("PASS: edge-to-edge p=11 quadrilateral tilings are impossible.")

#!/usr/bin/env python3
"""Exact finite-field cross-check for the rank-four X248 local quadric.

Standard library only.  The analytic transfer to every nonsquare
four-dimensional Gram form is proved in the accompanying manuscript.
"""
from itertools import product
from collections import Counter, deque

P = 23
NON_SQUARE = 5
SQUARES = {x * x % P for x in range(P)}
assert NON_SQUARE not in SQUARES

def dot(x, y):
    return (x[0] * y[0] + x[1] * y[1] + x[2] * y[2]
            + NON_SQUARE * x[3] * y[3]) % P

def norm(x):
    return dot(x, x)

sphere = [v for v in product(range(P), repeat=4) if norm(v) == 20]
center = (0, 0, 0, 2)
assert norm(center) == 20
neighbors = [v for v in sphere if dot(center, v) == 1]
assert len(sphere) == 12190
assert len(neighbors) == 552

# Normalize the first nonzero coordinate to one to enumerate each
# projective isotropic direction in center-perp exactly once.
directions = []
for d in product(range(P), repeat=4):
    if d == (0, 0, 0, 0) or norm(d) != 0 or dot(center, d) != 0:
        continue
    j = next(i for i, value in enumerate(d) if value)
    if d[j] == 1:
        directions.append(d)
assert len(directions) == 24

neighbor_set = set(neighbors)
lines = {}
for direction in directions:
    for base in neighbors:
        if dot(base, direction) != 0:
            continue
        points = frozenset(
            tuple((base[i] + t * direction[i]) % P for i in range(4))
            for t in range(P)
        )
        assert points <= neighbor_set
        lines.setdefault(points, direction)
assert len(lines) == 48
assert all(len(line) == 23 for line in lines)

point_line_count = Counter(point for line in lines for point in line)
assert len(point_line_count) == 552
assert set(point_line_count.values()) == {2}

# The affine line-intersection graph is K_24,24 with a perfect matching
# deleted.  Every line intersects 23 lines, all across the two rulings.
line_list = list(lines)
adjacency = []
for i, line in enumerate(line_list):
    row = []
    for j, other in enumerate(line_list):
        if i != j and line & other:
            assert len(line & other) == 1
            row.append(j)
    adjacency.append(row)
assert set(map(len, adjacency)) == {23}

color = {}
for root in range(48):
    if root in color:
        continue
    color[root] = 0
    queue = deque([root])
    while queue:
        i = queue.popleft()
        for j in adjacency[i]:
            if j in color:
                assert color[j] != color[i]
            else:
                color[j] = 1 - color[i]
                queue.append(j)
assert len(color) == 48
assert sum(value == 0 for value in color.values()) == 24
assert sum(value == 1 for value in color.values()) == 24

# For distinct isotropic directions in a nondegenerate split plane,
# orthogonality would force projective equality.  This exact representative
# check also verifies the two possible directions through every point.
print("PASS: canonical rank-four nonsquare F_23 model")
print("norm -3 sphere labels:", len(sphere))
print("fixed-center neighbor labels:", len(neighbors))
print("isotropic projective directions in center-perp:", len(directions))
print("affine generator lines:", len(lines), "(24 in each ruling)")
print("affine points per generator:", 23)
print("lines through each affine point: 2")
print("line-intersection graph: K_24,24 minus a perfect matching")

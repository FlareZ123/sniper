"""Exact certificate for a non-edge-to-edge equal-area parallelogram tiling.

The regular triangular-lattice hexagon of side 4 is partitioned into 12
parallelograms, each of area 8 unit triangles. Ten have side lengths (1,4)
and two have side lengths (2,2). The tiling has T-junctions, so it does not
contradict the edge-to-edge rigidity theorem.
"""
from fractions import Fraction as F
from math import gcd
import sys

SCALE = int(sys.argv[1]) if len(sys.argv) > 1 else 1
assert SCALE >= 1
N = 4 * SCALE
DIRECTIONS = ((1, 0), (0, 1), (1, 1))
# (first direction index, second direction index, side lengths p,q, origin x,y)
BASE_TILES = (
    (0, 2, 1, 4, 3, 0),
    (0, 1, 1, 4, 7, 4),
    (0, 1, 1, 4, 0, 0),
    (0, 2, 1, 4, 0, 4),
    (0, 1, 1, 4, 1, 0),
    (0, 1, 1, 4, 2, 0),
    (0, 2, 1, 4, 1, 4),
    (0, 2, 1, 4, 2, 4),
    (1, 2, 1, 4, 3, 3),
    (1, 2, 1, 4, 3, 2),
    (1, 2, 2, 2, 5, 2),
    (1, 2, 2, 2, 3, 0),
)
TILES = tuple((i, j, p*SCALE, q*SCALE, x*SCALE, y*SCALE)
              for i, j, p, q, x, y in BASE_TILES)


def in_hexagon(x, y):
    return 0 <= x <= 2 * N and 0 <= y <= 2 * N and abs(x - y) <= N


# The two unit triangles in cell (i,j) have centroids
# (i+2/3,j+1/3) and (i+1/3,j+2/3).
hex_triangles = set()
centroids = {}
for i in range(2 * N):
    for j in range(2 * N):
        for orientation, (cx, cy) in enumerate(((F(2, 3), F(1, 3)),
                                                (F(1, 3), F(2, 3)))):
            x, y = F(i) + cx, F(j) + cy
            if in_hexagon(x, y):
                tri = (i, j, orientation)
                hex_triangles.add(tri)
                centroids[tri] = (x, y)

assert len(hex_triangles) == 6 * N * N == 96 * SCALE * SCALE

covered = {}
all_edges = []
shape_classes = set()
for tile_index, (i1, i2, p, q, ox, oy) in enumerate(TILES):
    d1, d2 = DIRECTIONS[i1], DIRECTIONS[i2]
    determinant = d1[0] * d2[1] - d1[1] * d2[0]
    tile_triangles = set()

    for tri, (x, y) in centroids.items():
        dx, dy = x - ox, y - oy
        alpha = (dx * d2[1] - dy * d2[0]) / determinant
        beta = (d1[0] * dy - d1[1] * dx) / determinant
        if 0 < alpha < p and 0 < beta < q:
            tile_triangles.add(tri)

    # A p-by-q lattice parallelogram contains exactly 2*p*q unit triangles.
    assert len(tile_triangles) == 2 * p * q == 8 * SCALE * SCALE
    assert tile_triangles <= hex_triangles
    for tri in tile_triangles:
        assert tri not in covered, (tri, covered.get(tri), tile_index)
        covered[tri] = tile_index

    origin = (ox, oy)
    end1 = (ox + p * d1[0], oy + p * d1[1])
    end2 = (ox + q * d2[0], oy + q * d2[1])
    far = (end1[0] + q * d2[0], end1[1] + q * d2[1])
    vertices = (origin, end1, far, end2)
    assert all(in_hexagon(*vertex) for vertex in vertices)
    edges = tuple((vertices[k], vertices[(k + 1) % 4]) for k in range(4))
    all_edges.append(edges)
    shape_classes.add(tuple(sorted((p, q))))

assert set(covered) == hex_triangles
assert len(TILES) == 12
assert shape_classes == {(SCALE, 4*SCALE), (2*SCALE, 2*SCALE)}
assert all(2 * tile[2] * tile[3] == 8 * SCALE * SCALE for tile in TILES)


def primitive_direction(a, b):
    dx, dy = b[0] - a[0], b[1] - a[1]
    if dx < 0 or (dx == 0 and dy < 0):
        dx, dy = -dx, -dy
    divisor = gcd(abs(dx), abs(dy))
    return dx // divisor, dy // divisor


partial_overlaps = []
for i in range(len(all_edges)):
    for j in range(i + 1, len(all_edges)):
        for a, b in all_edges[i]:
            for c, d in all_edges[j]:
                dx, dy = primitive_direction(a, b)
                if primitive_direction(c, d) != (dx, dy):
                    continue
                if dx * (c[1] - a[1]) - dy * (c[0] - a[0]) != 0:
                    continue
                if dx:
                    x1, x2 = sorted((a[0], b[0]))
                    y1, y2 = sorted((c[0], d[0]))
                else:
                    x1, x2 = sorted((a[1], b[1]))
                    y1, y2 = sorted((c[1], d[1]))
                lo, hi = max(x1, y1), min(x2, y2)
                if hi > lo:
                    full_match = (lo == x1 and hi == x2 and
                                  lo == y1 and hi == y2)
                    if not full_match:
                        partial_overlaps.append((i, j, (lo, hi)))

assert partial_overlaps, "certificate should contain T-junctions"
print(f"verified scale={SCALE}: 12 parallelograms, area {8*SCALE*SCALE} each, {96*SCALE*SCALE}/{96*SCALE*SCALE} unit triangles covered")
print("shape classes:", sorted(shape_classes))
print("proper partial edge overlaps (T-junction witnesses):",
      len(partial_overlaps))

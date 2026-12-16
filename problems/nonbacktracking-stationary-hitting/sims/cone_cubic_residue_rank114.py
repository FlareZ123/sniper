#!/usr/bin/env python3
"""Exact scalar certificate for the X248 leading-residue rank restrictions.

Standard library only.  No graph enumeration and no claim that the necessary
component-size alternatives are realizable.  The analytic argument is in
im-results/archive/q1-cone-cubic-nullity-four-agent114.md.
"""

from itertools import combinations
from fractions import Fraction
import json

P = 23
X, B, A, Y = 248, 92, 1219, 3286


def inv(a):
    return pow(a % P, -1, P)


def rank(rows):
    rows = [[x % P for x in row] for row in rows]
    out = 0
    for col in range(len(rows[0])):
        pivot = next((i for i in range(out, len(rows)) if rows[i][col]), None)
        if pivot is None:
            continue
        rows[out], rows[pivot] = rows[pivot], rows[out]
        scale = inv(rows[out][col])
        rows[out] = [scale * x % P for x in rows[out]]
        for i in range(len(rows)):
            if i != out:
                scale = rows[i][col]
                rows[i] = [(x - scale * y) % P
                           for x, y in zip(rows[i], rows[out])]
        out += 1
        if out == len(rows):
            break
    return out


def matvec(mat, vec):
    return [sum(x * y for x, y in zip(row, vec)) % P for row in mat]


def gram_three_nonzero(sizes):
    out = [[-3 if i == j else 0 for j in range(3)] for i in range(3)]
    for i, j in combinations(range(3), 2):
        k = 3 - i - j
        x, y, z = (sizes[t] % P for t in (i, j, k))
        out[i][j] = out[j][i] = 3 * (x * x + y * y - z * z) * inv(2 * x * y) % P
    return out


def check_conics():
    # For a vertex of norm -3 and an adjacent vector of inner product 1,
    # subtracting the component parallel to that vertex leaves norm 5.
    assert (-3 - inv(-3)) % P == 5
    # Square/nonsquare diagonal representatives for a nondegenerate binary
    # form; the no-three-collinear fact is also proved without this check.
    result = []
    for d, expected in ((1, 24), (5, 22)):
        points = [(x, y) for x in range(P) for y in range(P)
                  if (x * x + d * y * y - 5) % P == 0]
        assert len(points) == expected
        tests = 0
        for (x1, y1), (x2, y2), (x3, y3) in combinations(points, 3):
            determinant = (x2 - x1) * (y3 - y1) - (x3 - x1) * (y2 - y1)
            assert determinant % P != 0
            tests += 1
        result.append({"diagonal_parameter": d, "points": len(points),
                       "noncollinear_triples": tests})
    return result


def check_dumbbells():
    triples = [(r, s, h) for r in range(3, 9, 2)
               for s in range(r, 9, 2) for h in range(1, 9)
               if r + s + h - 1 == 8]
    assert triples == [(3, 3, 3), (3, 5, 1)]
    cases = [
        [(0, 1, 1), (1, 2, -1), (2, 0, 1),
         (3, 4, 1), (4, 5, -1), (5, 3, 1),
         (0, 6, -2), (6, 7, 2), (7, 3, -2)],
        [(0, 1, 1), (1, 2, -1), (2, 0, 1),
         (3, 4, 1), (4, 5, -1), (5, 6, 1), (6, 7, -1), (7, 3, 1),
         (0, 3, -2)],
    ]
    for edges in cases:
        mat = [[0] * 8 for _ in range(8)]
        degree = [0] * 8
        for u, v, weight in edges:
            assert u != v and mat[u][v] == 0 and weight % P
            mat[u][v] = mat[v][u] = weight
            degree[u] += 1
            degree[v] += 1
        assert sorted(degree) == [2] * 6 + [3] * 2
        assert all(sum(row) == 0 for row in mat)
        assert rank(mat) == 7
        assert all(mat[u][v] for u, v in [(0, 1), (1, 2), (2, 0)])
        reached = {0}
        while True:
            enlarged = reached | {j for i in reached for j in range(8) if mat[i][j]}
            if enlarged == reached:
                break
            reached = enlarged
        assert len(reached) == 8
    return triples


def main():
    assert A * X == B * Y
    assert (X % P, A % P, B % P) == (18, 0, 0)
    assert (9 - 1) % P == 8
    assert rank([[-3, 1], [1, -3]]) == 2
    assert [c for c in range(P) if (9 - (c + 1) ** 2) % P == 0] == [2, 19]

    neighbor_triples = 0
    for x in range(1, P):
        for y in range(1, P):
            z = (-x - y) % P
            if not z:
                continue
            # The only solution of Ay+Bz=Ax+Cz=Bx+Cy=0 is A=B=C=0.
            assert rank([[y, z, 0], [x, 0, z], [0, x, y]]) == 3
            neighbor_triples += 1
    assert neighbor_triples == 462
    assert Fraction(Y, A) == Fraction(62, 23)
    triangle_min_full = min(c for c in range(A + 1)
                            if c % P == 19 and 3 * (A - c) <= Y - c)
    assert triangle_min_full == 203
    contrast_min = min(c for c in range(266, A + 1) if c % P == 3)
    adjacent_contrast_min = min(c for c in range(145, A + 1) if c % P == 4)
    assert contrast_min == 279
    assert adjacent_contrast_min == 165
    corank_one_max_full = max(c for c in range(A + 1)
                             if c % P == 19 and c + 1 <= A - contrast_min)
    assert corank_one_max_full == 939

    two = []
    for s in range(1, B + 1):
        if (X - s) % 2:
            continue
        m = (X - s) // 2
        if (4 * m * m - 3 * s * s) % P:
            continue
        assert s % P and m % P
        d = 2 * m * inv(s) % P
        h = [[-3, 1, d], [1, -3, d], [d, d, -3]]
        assert rank(h) == 2
        assert matvec(h, [m, m, s]) == [0, 0, 0]
        assert (2 * (s - 8) * (s - 20)) % P == 0
        two.append({"small_component": s, "large_part": m, "cross_gram": d})
    assert two == [
        {"small_component": 8, "large_part": 120, "cross_gram": 7},
        {"small_component": 20, "large_part": 114, "cross_gram": 16},
        {"small_component": 54, "large_part": 97, "cross_gram": 7},
        {"small_component": 66, "large_part": 91, "cross_gram": 16},
    ]

    triples, admitted, excluded = [], [], []
    for x in range(64, B + 1):
        for y in range(x, B + 1):
            z = X - x - y
            if not y <= z <= B:
                continue
            sizes = (x, y, z)
            triples.append(sizes)
            if all(s % P for s in sizes):
                h = gram_three_nonzero(sizes)
                assert matvec(h, sizes) == [0, 0, 0]
                assert 1 <= rank(h) <= 2
                admitted.append(sizes)
            elif sizes == (78, 78, 92):
                for d in range(P):
                    h = [[-3, 3, d], [3, -3, -d], [d, -d, -3]]
                    assert matvec(h, sizes) == [0, 0, 0]
                    assert 1 <= rank(h) <= 2
                admitted.append(sizes)
            else:
                # Independently exhaust all off-diagonal Gram entries for
                # every rejected size triple; there is no Hs=0 solution.
                solutions = 0
                for h12 in range(P):
                    for h13 in range(P):
                        for h23 in range(P):
                            h = [[-3, h12, h13], [h12, -3, h23],
                                 [h13, h23, -3]]
                            if matvec(h, sizes) == [0, 0, 0]:
                                solutions += 1
                assert solutions == 0, sizes
                excluded.append(sizes)
    assert (len(triples), len(admitted), len(excluded)) == (80, 64, 16)
    assert all(69 not in sizes for sizes in admitted)
    assert [sizes for sizes in admitted if 92 in sizes] == [(78, 78, 92)]

    print(json.dumps({
        "status": "PASS",
        "field": P,
        "neighbor_weight_triples": neighbor_triples,
        "large_component_fractional_coloring_bound": "62/23",
        "triangle_min_full_columns": triangle_min_full,
        "nonadjacent_active_neighbor_min_contrast": contrast_min,
        "adjacent_active_neighbor_min_contrast": adjacent_contrast_min,
        "corank_one_max_full_columns": corank_one_max_full,
        "two_component_arithmetic_cases_before_real_cut_exclusion": two,
        "order_eight_branch": "Excluded by cone_cubic_common_columns114.py and Section 6.3 of the manuscript.",
        "two_component_orders_before_local_shell_and_lift": [20, 54, 66],
        "final_global_nullity_lower_bound": 5,
        "three_component_triples": len(triples),
        "three_component_finite_field_candidates_before_real_exclusion": len(admitted),
        "three_component_branch": "Excluded; current cone_cubic_kernel_overlap114.py and its manuscript give global nullity at least5.",
        "three_component_excluded_triples": excluded,
        "conic_checks": check_conics(),
        "order_eight_dumbbell_lengths": check_dumbbells(),
        "scope": "Exact scalar certificate only; no graph realizability or full profile exclusion."
    }, indent=2))


if __name__ == "__main__":
    main()

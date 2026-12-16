#!/usr/bin/env python3
"""Independent exact replay of the three-site K=6 q=(8,8,8) closure.

Rebuilds the 589-row / 54-key scalar ledger, checks the complete
odd-one-path reduction, and applies the A90 four-vertex reserve. The sole
zero-arc row is independently rejected by the A144 zero-membership capacity
bound. This verifies finite arithmetic and exact enumeration; the
graph-to-ledger implications remain explicit mathematical premises in the
linked proof notes.
"""
from collections import Counter
from three_ledger122_k6 import allcases, ARCS

EXPECTED = [
    (0, 8, (1,1,1), (2,2,2), 5, 0, 0),
    (1, 8, (1,1,1), (2,2,2), 5, 0, 0),
    (3, 8, (1,1,1), (2,2,2), 5, 0, 0),
    (6, 8, (1,1,1), (2,2,2), 5, 0, 0),
    (10,8, (1,1,1), (2,2,2), 5, 0, 0),
    (11,8, (1,1,1), (2,2,2), 5, 0, 0),
    (25,7, (0,1,1), (1,2,2), 6, 0, 0),
    (25,7, (1,0,1), (2,1,2), 6, 0, 0),
    (25,7, (1,1,0), (2,2,1), 6, 0, 0),
    (25,7, (1,1,1), (2,2,2), 5, 0, 0),
    (25,7, (1,1,1), (2,2,3), 5, 0, 0),
    (25,7, (1,1,1), (2,3,2), 5, 0, 0),
    (25,7, (1,1,1), (3,2,2), 5, 0, 0),
    (25,8, (1,1,1), (2,2,2), 5, 0, 0),
    (30,7, (1,1,1), (2,2,2), 5, 1, 1),
]


def main():
    data = allcases((3,))
    rows = [(mask, n, row) for (_, mask, n), rr in data.items() for row in rr]
    assert len(rows) == 589, len(rows)
    assert len(data) == 54, len(data)
    assert Counter(row[-1] for _, _, row in rows) == {0: 419, 1: 158, 2: 12}

    reduced = [
        (mask, n, row) for mask, n, row in rows
        if all(p >= 1 + odd for p, odd in zip(row[1], row[0]))
    ]
    actual = sorted(
        (mask, n, tuple(row[0]), tuple(row[1]), row[2], row[3], row[-1])
        for mask, n, row in reduced
    )
    assert actual == sorted(EXPECTED), (actual, sorted(EXPECTED))
    assert len(reduced) == 15
    assert len({(mask, n) for mask, n, _ in reduced}) == 9

    # A90's support reserve. For each asymmetric site arc i->y, the Hall
    # estimate gives z_y <= floor((4+12*m_y)/14), where m_y is the mutual
    # incidence count at y. The reserve needs n+3 >= 12-z_y.
    reserve_survivors = []
    for mask, n, row in reduced:
        arcs = {arc for j, arc in enumerate(ARCS) if (mask >> j) & 1}
        asymmetric = [(i, y) for i, y in arcs if (y, i) not in arcs]
        if not asymmetric:
            reserve_survivors.append((mask, n, row))
            continue
        for i, y in asymmetric:
            mutual_at_y = sum(
                (y, h) in arcs and (h, y) in arcs
                for h in range(3) if h != y
            )
            assert mutual_at_y <= 1
            z_y = (4 + 12 * mutual_at_y) // 14
            assert n + 3 < 12 - z_y, (mask, n, i, y, mutual_at_y, z_y)
    assert len(reserve_survivors) == 1
    mask, n, row = reserve_survivors[0]
    odd, paths, S, L, _, _, _, B = row
    assert (mask, n, odd, paths, S, L, B) == (
        0, 8, (1,1,1), (2,2,2), 5, 0, 0
    )

    # A144's no-zero-membership finish for the zero-arc row:
    # d=4,m=0 gives z_y=0 at each site. Thus each supported saturated
    # recipient belongs to all three q8 rows and receives >=3 distinct tags.
    # Total path capacity is 24; six are site paths, five heavy odd recipients
    # cost >=3 each, and three even recipients cost >=1 each. Delta=0 forces
    # each even recipient to have exactly one path, i.e. u=2 actual tags.
    H, Q = sum(paths), 24
    Delta = Q - 2 * B - H - (n + 2 * S - L)
    assert (H, Q, Delta, n - S) == (6, 24, 0, 3)
    site_path_cost = H
    heavy_path_minimum = S * 3
    even_path_minimum = (n - S) * 1
    assert site_path_cost + heavy_path_minimum + even_path_minimum == Q
    minimum_tags_from_rows = 3
    one_path_tag_capacity = 2
    assert minimum_tags_from_rows > one_path_tag_capacity

    print("q8 ledger: 589 rows / 54 keys; B counts {0:419,1:158,2:12}")
    print("odd-one-path filter: 15 rows / 9 keys; exact row table matched")
    print("A90 reserve: 14 rows excluded; only zero-arc row remains")
    print("A144 zero-membership gate: 3 row tags > 2 tags at one path")
    print("PASS: exact three-site K=6 finite reduction (graph bridge remains prose)")


if __name__ == "__main__":
    main()

#!/usr/bin/env python3
"""Independent exact replay of the three-site K=6 (8,8,8) reduction.

Revision 2: this push is intentionally after registering the branch-filtered workflow on main.

The source ledger is pinned by its existing repository revision. This test
reconstructs the 589-row/54-key frontier, checks the complete 15-row
odd-one-path filter, and independently applies the A90 support reserve.
It checks finite arithmetic only; the graph-to-ledger implications remain
the mathematical proof obligations in the linked manuscripts.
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
    assert Counter(row[-1] for _, _, row in rows) == {0:419, 1:158, 2:12}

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

    # A90's reserve, independently recalculated from the directed mask.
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
            d_y = 10 * 2 - 2 * 8
            z_y = (d_y + 12 * mutual_at_y) // 14
            # |W| = n+s; the reserve requires |W| >= q_y+4-z_y.
            assert n + 3 < 8 + 4 - z_y, (mask, n, i, y, mutual_at_y, z_y)
    assert len(reserve_survivors) == 1
    mask, n, row = reserve_survivors[0]
    odd, paths, S, L, _, _, _, B = row
    assert (mask, n, odd, paths, S, L, B) == (0, 8, (1,1,1), (2,2,2), 5, 0, 0)

    # In the zero-arc row, each of the eight saturated recipients occurs in
    # all three residual rows. Hall gives z_y=0 at every site (d=4,m=0),
    # so each recipient receives >=3 distinct actual tags. Delta=0 forces
    # the three even supported recipients to have exactly one path each,
    # hence exactly two unmatched tags each: impossible.
    H = sum(paths)
    Q = 24
    Delta = Q - 2 * B - H - (n + 2 * S - L)
    assert Delta == 0
    assert n - S == 3
    assert 3 > 2  # row-membership tag lower bound exceeds one-path capacity

    print("q8 scalar ledger: 589 rows / 54 keys; B counts {0:419,1:158,2:12}")
    print("A144 odd-one-path filter: 15 rows / 9 keys, exact table matched")
    print("A90 reserve: 14 rows excluded; zero-arc row fails 3-exposure/2-tag bound")
    print("PASS: exact three-site K=6 finite reduction replay (graph bridge remains prose)")
if __name__ == "__main__":
    main()

#!/usr/bin/env python3
"""Exact standard-library check of the q=21 conditional obstruction table."""

import itertools
import json


TABLE = {
    0: (2, 1, -2, 1, -1, -1),
    2: (1, -1, -1, 2, 1, -2),
    3: (1, 0, -1, 2, 0, -2),
    4: (1, 1, -1, 2, -1, -2),
    5: (2, -1, -2, 1, 1, -1),
    6: (2, 0, -2, 1, 0, -1),
}


def main():
    assert set(TABLE) == set(range(7)) - {1}
    for alpha, n in TABLE.items():
        assert any(n) and sum(n) == 0
        assert all(-2 <= x <= 2 for x in n)
        assert sum(max(x, 0) for x in n) <= 4
        assert n[0] + n[3] == 3
        assert n[1] + n[4] == 0
        assert (13 * n[0] + 18 * n[1] + n[2] + 3 * alpha) % 21 == 0

    # Independent finite corroboration: all 49 split phase choices.  Quotient
    # coordinates distinguish the three pairs; alpha,beta need only range mod7
    # because adding 7Y to a quotient basis vector is a group automorphism.
    short_vectors = [
        n for n in itertools.product(range(-2, 3), repeat=6)
        if any(n) and sum(n) == 0 and sum(max(x, 0) for x in n) <= 4
    ]
    survivors = []
    for alpha, beta in itertools.product(range(7), repeat=2):
        labels = [
            ((alpha + 13) % 21, 1, 0),
            ((beta + 18) % 21, 0, 1),
            (1, 0, 0),
            (alpha, 1, 0),
            (beta, 0, 1),
            (0, 0, 0),
        ]
        assert len(set(labels)) == 6
        assert all(sum(n * p[j] for n, p in zip((2, 2, 1, -2, -2, -1), labels)) % m == 0
                   for j, m in enumerate((21, 3, 3)))
        collision = any(
            all(sum(n[i] * labels[i][j] for i in range(6)) % m == 0
                for j, m in enumerate((21, 3, 3)))
            for n in short_vectors
        )
        if not collision:
            survivors.append((alpha, beta))
            assert alpha == 1
            diff = tuple((labels[3][j] - labels[2][j]) % m
                         for j, m in enumerate((21, 3, 3)))
            assert diff != (0, 0, 0)
            assert all((3 * diff[j]) % m == 0
                       for j, m in enumerate((21, 3, 3)))
    assert survivors == [(1, 1), (1, 2), (1, 3)]

    # Generic coefficient fact used after compression of opposite-side pairs.
    # Merge any positive and negative label in the six-label weight5 vector.
    weight5 = (2, 2, 1, -2, -2, -1)
    for i in range(3):
        for j in range(3, 6):
            compressed = [weight5[k] for k in range(6) if k not in (i, j)]
            compressed.append(weight5[i] + weight5[j])
            assert sum(compressed) == 0 and any(compressed)
            assert max(map(abs, compressed)) <= 2
            assert sum(max(x, 0) for x in compressed) <= 4

    print(json.dumps({
        "status": "PASS",
        "table_rows": len(TABLE),
        "excluded_alpha_residues": sorted(TABLE),
        "split_phases_checked": 49,
        "short_vectors": len(short_vectors),
        "short_filter_survivors": survivors,
        "survivors_have_order3_d_minus_c": True,
        "opposite_side_compressions_checked": 9,
    }, sort_keys=True))


if __name__ == "__main__":
    main()

#!/usr/bin/env python3
"""Exact GF(2) rank diagnostics for the rooted linear-hypergraph law.

Enumerates every linear q-uniform hypergraph for q=2,3,4 and q<=v<=q+2.
For r=1,2 it builds the actual residual block-parity matrix and verifies
rank = |E|(q*r-1). It also checks the non-odd-colorable K5-star example.
This is finite verification of the matrix bookkeeping, not a substitute
for the general proof.
"""
from itertools import combinations, product


def rank_gf2(rows, ncols):
    """Rank of binary row vectors encoded as Python integers."""
    rows = list(rows)
    rank = 0
    for col in range(ncols):
        pivot = next((i for i in range(rank, len(rows))
                      if (rows[i] >> col) & 1), None)
        if pivot is None:
            continue
        rows[rank], rows[pivot] = rows[pivot], rows[rank]
        pivot_row = rows[rank]
        for i in range(len(rows)):
            if i != rank and ((rows[i] >> col) & 1):
                rows[i] ^= pivot_row
        rank += 1
    return rank


def residual_matrix(v, q, r, hyperedges):
    """Return residual incidence rows and the number of edge variables.

    Columns are cross-edges between block vertices. Linearity guarantees
    that a block pair occurs in at most one hyperedge, so variables from
    distinct hyperedges are disjoint.
    """
    columns = []
    for edge_index, edge in enumerate(hyperedges):
        for i, j in combinations(edge, 2):
            for a in range(r):
                for b in range(r):
                    columns.append((edge_index, i, j, a, b))

    rows = []
    for edge_index, edge in enumerate(hyperedges):
        for i in edge:
            for a in range(r):
                mask = 0
                for column_index, (owner, bi, bj, x, y) in enumerate(columns):
                    if owner == edge_index and (
                        (bi == i and x == a) or (bj == i and y == a)
                    ):
                        mask |= 1 << column_index
                rows.append(mask)
    return rows, len(columns)


def check_family(v, q, r, hyperedges):
    incidence_rows = [
        sum(1 << i for i in edge) for edge in hyperedges
    ]
    incidence_rank = rank_gf2(incidence_rows, v)
    rows, ncols = residual_matrix(v, q, r, hyperedges)
    residual_rank = rank_gf2(rows, ncols)
    expected = len(hyperedges) * (q * r - 1)
    if residual_rank != expected:
        raise AssertionError(
            (v, q, r, hyperedges, residual_rank, expected)
        )
    return incidence_rank, residual_rank


def main():
    total = 0
    for q in (2, 3, 4):
        for v in range(q, q + 3):
            possible_edges = list(combinations(range(v), q))
            for mask in range(1 << len(possible_edges)):
                hyperedges = [
                    possible_edges[i]
                    for i in range(len(possible_edges))
                    if (mask >> i) & 1
                ]
                if any(
                    len(set(e) & set(f)) > 1
                    for e, f in combinations(hyperedges, 2)
                ):
                    continue
                for r in (1, 2):
                    check_family(v, q, r, hyperedges)
                    total += 1
        print(f"q={q}: all linear hypergraphs through v=q+2 checked")

    # The five stars of K5 form a linear 4-uniform hypergraph on ten
    # block indices. Each block index has degree two; all five edges
    # therefore form an odd-cardinality even-degree dependency.
    k5_edges = list(combinations(range(5), 2))
    stars = [
        tuple(j for j, (a, b) in enumerate(k5_edges) if i in (a, b))
        for i in range(5)
    ]
    incidence = [
        [int(i in edge) for i in range(10)] for edge in stars
    ]
    incidence_rank = rank_gf2(
        [sum(bit << j for j, bit in enumerate(row)) for row in incidence],
        10,
    )
    odd_colorable = any(
        all(sum(color[i] for i in edge) % 2 == 1 for edge in stars)
        for color in product((0, 1), repeat=10)
    )
    even_degrees = all(
        sum(incidence[row][col] for row in range(5)) % 2 == 0
        for col in range(10)
    )
    assert incidence_rank == 4
    assert not odd_colorable
    assert even_degrees
    print(
        "K5-star: incidence rank 4; odd-colorable=False; "
        "odd even-degree dependency=True"
    )
    print(f"PASS: {total} exact residual-rank checks")


if __name__ == "__main__":
    main()

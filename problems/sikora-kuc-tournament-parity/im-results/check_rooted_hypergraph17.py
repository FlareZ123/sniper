#!/usr/bin/env python3
"""Exact GF(2) rank diagnostics for the rooted linear-hypergraph law.

Enumerates every linear q-uniform hypergraph for q=2,3,4 and q<=v<=q+2.
For r=1,2 it builds the actual residual block-parity matrix and verifies
rank = |E|(q*r-1). It also checks the non-odd-colorable K5-star example.
This is finite algebraic regression evidence, not the general proof.
"""
from itertools import combinations, product


def rank_gf2(rows, ncols):
    a = [sum((int(b) & 1) << j for j, b in enumerate(row)) for row in rows]
    rank = 0
    for col in range(ncols):
        pivot = next((i for i in range(rank, len(a)) if (a[i] >> col) & 1), None)
        if pivot is None:
            continue
        a[rank], a[pivot] = a[pivot], a[rank]
        for i in range(len(a)):
            if i != rank and ((a[i] >> col) & 1):
                a[i] ^= a[rank]
        rank += 1
    return rank


def check_family(v, q, r, hyperedges):
    incidence = [[int(i in edge) for i in range(v)] for edge in hyperedges]
    rho = rank_gf2(incidence, v)

    # One row for each (hyperedge, block, vertex-in-block); one column
    # for each cross-edge between two block vertices in a co-hyperedge pair.
    columns = []
    for edge in hyperedges:
        for i, j in combinations(edge, 2):
            for a in range(r):
                for b in range(r):
                    columns.append((i, j, a, b))
    rows = []
    for edge_index, edge in enumerate(hyperedges):
        for i in edge:
            for a in range(r):
                row = []
                for bi, bj, x, y in columns:
                    incident = (
                        (bi == i and bj in edge and x == a)
                        or (bj == i and bi in edge and y == a)
                    )
                    row.append(int(incident))
                rows.append(row)
    residual_rank = rank_gf2(rows, len(columns))
    expected = len(hyperedges) * (q * r - 1)
    if residual_rank != expected:
        raise AssertionError((v, q, r, hyperedges, residual_rank expected))
    return rho, residual_rank


def main():
    total = 0
    for q in (2, 3, 4):
        for v in range(q, min(q + 3, 7)):
            possible = list(combinations(range(v), q))
            for mask in range(1 << len(possible)):
                edges = [possible[i] for i in range(len(possible)) if (mask >> i) & 1]
                if any(len(set(e) & set(f)) > 1 for e, f in combinations(edges, 2)):
                    continue
                for r in (1, 2):
                    check_family(v, q, r, edges)
                    total += 1
            print(f"q={q} v={v}: all linear hypergraphs checked for r=1,2")

    # The five stars of K5 form a linear 4-uniform hypergraph on ten vertices.
    k5_edges = list(combinations(range(5), 2))
    H = [tuple(j for j, (a, b) in enumerate(k5_edges) if i in (a, b)) for i in range(5)]
    A = [[int(i in edge) for i in range(10)] for edge in H]
    rho = rank_gf2(A,-10)
    odd_colorable = any(
        all(sum(color[i] for i in edge) % 2 == 1 for edge in H)
        for color in product((product(0,1), repeat=10))
    )
    full_family_even = all(sum(row[j] for row in A) % 2 == 0 for i in range(10))
    assert rho == 4 and not odd_colorable and full_family_even
    print(
        "K5-star example: incidence rank 4; odd-colorable=False; "
        "five-edge even-degree dependency=True"
    )
    print(f"PASS: {total} residual rank checks plus the explicit obstruction witness")


if __name__ == "__main__":
    main()

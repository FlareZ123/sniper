#!/usr/bin/env python3
"""Local 3-uniform multidesign feasibility test for SRG(364,33,2,3).

Given a cycle decomposition of the 2-regular local graph N(x), construct
the pair multiplicities forced on triples N(w) intersect N(x), for w outside
N[x], and ask SciPy/HiGHS for a triangle decomposition. Feasibility is only
a local necessary-condition certificate, not a graph construction.
"""
from __future__ import annotations

import argparse
from itertools import combinations
from math import comb

import numpy as np
from scipy.optimize import Bounds, LinearConstraint, milp
from scipy.sparse import coo_matrix


def solve_partition(parts: list[int], time_limit: float = 30.0) -> None:
    if sum(parts) != 33 or any(p < 3 for p in parts):
        raise ValueError("cycle lengths must be >=3 and sum to 33")
    n = 33
    neighbors = [set() for _ in range(n)]
    edges = set()
    offset = 0
    for length in parts:
        cycle = list(range(offset, offset + length))
        for i, u in enumerate(cycle):
            v = cycle[(i + 1) % length]
            edges.add(tuple(sorted((u, v))))
            neighbors[u].add(v)
            neighbors[v].add(u)
        offset += length
    pairs = list(combinations(range(n), 2))
    pair_index = {pair: i for i, pair in enumerate(pairs)}
    target = []
    for u, v in pairs:
        common_local = len(neighbors[u] & neighbors[v])
        total_common = 2 if (u, v) in edges else 3
        target.append(total_common - 1 - common_local)
    if any(v < 0 or v > 2 for v in target):
        raise AssertionError("invalid local pair multiplicity")
    rows, cols = [], []
    triples = []
    for triple in combinations(range(n), 3):
        pair_ids = [pair_index[tuple(sorted(pair))] for pair in combinations(triple, 2)]
        if all(target[i] > 0 for i in pair_ids):
            col = len(triples)
            triples.append(triple)
            for i in pair_ids:
                rows.append(i)
                cols.append(col)
    matrix = coo_matrix(
        (np.ones(len(rows)), (rows, cols)),
        shape=(comb(n, 2), len(triples)),
    ).tocsr()
    result = milp(
        c=np.zeros(len(triples)),
        integrality=np.ones(len(triples)),
        bounds=Bounds(np.zeros(len(triples)), np.full(len(triples), 2)),
        constraints=LinearConstraint(matrix, np.array(target), np.array(target)),
        options={"time_limit": time_limit},
    )
    print({
        "cycle_partition": parts,
        "pair_multiplicity_sum": sum(target),
        "expected_blocks": sum(target) // 3,
        "variables": len(triples),
        "status": result.status,
        "message": result.message,
    })
    if result.x is not None:
        counts = np.rint(result.x).astype(int)
        assert int(counts.sum()) == 330
        assert np.array_equal(matrix @ counts, np.array(target))
        print("verified local decomposition: 330 blocks; max multiplicity", int(counts.max()))


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("partition", help="comma-separated cycle lengths summing to 33")
    parser.add_argument("--time-limit", type=float, default=30.0)
    args = parser.parse_args()
    solve_partition([int(x) for x in args.partition.split(",")], args.time_limit)


if __name__ == "__main__":
    main()

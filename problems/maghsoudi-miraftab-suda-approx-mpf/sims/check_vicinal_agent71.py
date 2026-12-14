#!/usr/bin/env python3
"""Independent literal finite checks of Agent 71's vicinal/twin inequalities.

Exhaustively tests every ordered pair of simple undirected factors through n=5.
NumPy is used only for batched ordinary integer products. The theorem is analytic.
"""
from itertools import combinations
import json
import numpy as np


def all_graphs(n):
    edges = list(combinations(range(n), 2))
    mats = np.zeros((1 << len(edges), n, n), dtype=np.int16)
    masks = np.arange(len(mats), dtype=np.uint32)
    for k, (u, v) in enumerate(edges):
        mats[:, u, v] = mats[:, v, u] = (masks >> k) & 1
    return mats


def structural_data(mat):
    n = len(mat)
    relation = np.eye(n, dtype=bool)
    for u in range(n):
        for v in range(n):
            if u == v:
                continue
            relation[v, u] = all(mat[v, x] <= mat[u, x]
                                  for x in range(n) if x not in (u, v))
    # Check transitivity directly, instead of assuming the standard preorder fact.
    for u in range(n):
        for v in range(n):
            for w in range(n):
                assert not (relation[u, v] and relation[v, w]) or relation[u, w]
    twin = relation & relation.T
    for u in range(n):
        for v in range(n):
            for w in range(n):
                assert not (twin[u, v] and twin[v, w]) or twin[u, w]
    dominate_count = relation.sum(axis=0) - 1
    twin_vertices = (twin.sum(axis=0) > 1)
    twin_mask = sum(int(twin_vertices[u]) << u for u in range(n))
    width = 0
    for mask in range(1 << n):
        vertices = [u for u in range(n) if (mask >> u) & 1]
        if all(not relation[u, v] and not relation[v, u]
               for u, v in combinations(vertices, 2)):
            width = max(width, len(vertices))
    return relation, dominate_count, twin_mask, width


def run(n):
    mats = all_graphs(n)
    data = [structural_data(mat) for mat in mats]
    other_domination = np.array([int((x[1] > 0).sum()) for x in data])
    other_twins = np.array([x[2] for x in data], dtype=np.uint32)
    all_degrees = mats.sum(axis=1)
    extreme_other = np.any((all_degrees == 0) | (all_degrees == n - 1), axis=1)
    popcount = np.array([i.bit_count() for i in range(1 << n)])
    target = np.ones((n, n), dtype=np.int16) - np.eye(n, dtype=np.int16)
    total_order_best = n * n
    total_order_example = None
    # All products are computed directly from literal integer adjacency matrices.
    for bi, B in enumerate(mats):
        products = B[None, :, :] @ mats
        errors = products != target[None, :, :]
        error_count = errors.sum(axis=(1, 2))
        relation, dominate_count, twin_mask, width = data[bi]
        assert np.all(error_count >= int((dominate_count > 0).sum()))
        assert np.all(error_count >= other_domination)
        assert np.all(error_count >= n - width)
        assert np.all(error_count >= popcount[other_twins | twin_mask])
        if n >= 2:
            if np.any((B.sum(axis=1) == 0) | (B.sum(axis=1) == n - 1)):
                assert np.all(error_count >= n)
            assert np.all(error_count[extreme_other] >= n)
        # Strong columnwise statement (5).
        diagonal_error = np.diagonal(errors, axis1=1, axis2=2)
        lower = np.where(diagonal_error, 1, dominate_count[None, :])
        assert np.all(errors.sum(axis=1) >= lower)
        # A near-universal first-factor vertex bounds every correct opposite
        # column outside its actual nonneighbor set, without a residue assumption.
        correct_columns = ~errors.any(axis=1)
        for z in range(n):
            missing = {x for x in range(n) if x != z and not B[z, x]}
            for u in range(n):
                if u not in missing:
                    bound = len(missing) + int(u != z)
                    assert np.all(all_degrees[correct_columns[:, u], u] <= bound)
        # Quantitative near-domination formula (10), independently expanded.
        for u in range(n):
            for v in range(n):
                if u == v:
                    continue
                mismatch = [x for x in range(n) if x not in (u, v)
                            and B[v, x] and not B[u, x]]
                correction = mats[:, mismatch, u].sum(axis=1)
                assert np.all(products[:, u, u] - products[:, v, u] >= -correction)
        if width == 1:
            ci = int(error_count.argmin())
            if int(error_count[ci]) < total_order_best:
                total_order_best = int(error_count[ci])
                total_order_example = [bi, ci]
    return {"n": n, "factor_pairs": int(len(mats) ** 2),
            "all_checks": "PASS", "total_vicinal_order_minimum": total_order_best,
            "minimum_example_masks": total_order_example}


if __name__ == "__main__":
    reports = [run(n) for n in range(1, 6)]
    print(json.dumps({"reports": reports,
                      "total_pairs": sum(x["factor_pairs"] for x in reports)}, indent=2))

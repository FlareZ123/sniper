#!/usr/bin/env python3
"""Exact search for violated single-row signed-cycle cuts in the m=405 LP support.

The LP solution is not treated as an integral cover. Every reported cycle is
checked against the integer inverse-residual certificate, so floating point
is used only to propose the integer inverse and candidate solution.
"""
import argparse
import base64
import hashlib
import heapq
import json
import struct
import time
import zlib
from pathlib import Path

import numpy as np

def folded(row):
    d, a, k = row
    assert 1 <= a <= d and a + (k - 1) * d <= 2000 < a + k * d
    assert 2 * a <= 2001 - (k - 1) * d
    symmetric = 2 * a == 2001 - (k - 1) * d
    mapping = {min(p, 2001 - p): int(p > 1000) for p in range(a, a + k * d, d)}
    assert len(mapping) == (k // 2 if symmetric else k)
    return symmetric, mapping

def pair_mask(left, right):
    sym_l, map_l = left
    sym_r, map_r = right
    common = map_l.keys() & map_r.keys()
    if not common:
        return 0
    if sym_l or sym_r:
        return 3
    mask = 0
    for p in common:
        mask |= 1 << (1 ^ map_l[p] ^ map_r[p])
    return mask

def load_certificate():
    raw = zlib.decompress(base64.b64decode(
        Path(__file__).with_name("m405_fractional_support51.b64").read_text()))
    assert hashlib.sha256(raw).hexdigest() == (
        "58fd2c78e5eef2f2413a44e72f3850d54bb154044d62915edd4da18e811cf1f4")
    rows = list(struct.iter_unpack("<HHB", raw))
    assert len(rows) == len(set(rows)) == 1373
    moduli = sorted({d for d, _, _ in rows})
    assert len(moduli) == 375
    A = np.zeros((1375, 1373), dtype=np.int64)
    rhs = np.array([2] * 1000 + [1] * 375, dtype=np.int64)
    group = {d: 1000 + i for i, d in enumerate(moduli)}
    for j, row in enumerate(rows):
        folded(row)
        d, a, k = row
        A[group[d], j] = 1
        for p in range(a, a + k * d, d):
            A[min(p, 2001 - p) - 1, j] += 1
    assert np.array_equal(A[725], A[1036] + A[1023])
    assert rhs[725] == rhs[1036] + rhs[1023]
    assert np.array_equal(A[1096], A[740] - A[1033])
    assert rhs[1096] == rhs[740] - rhs[1033]
    keep = [i for i in range(len(rhs)) if i not in (725, 1096)]
    B, b = A[keep], rhs[keep]
    n = len(keep)
    assert B.shape == (1373, 1373)
    K, L = 10**8, 10**12
    inverse = np.linalg.inv(B.astype(float))
    y_float = inverse * K
    x_float = (inverse @ b) * L
    assert np.isfinite(y_float).all() and np.isfinite(x_float).all()
    assert np.max(np.abs(y_float)) < 2**60 and np.max(np.abs(x_float)) < 2**60
    Y = np.rint(y_float).astype(np.int64)
    x0 = np.rint(x_float).astype(np.int64)
    assert int(np.max(np.abs(Y))) * int(np.max(np.sum(np.abs(B), axis=0))) + K < 2**62
    E = np.zeros_like(Y)
    for j in range(n):
        ii = np.flatnonzero(B[:, j])
        E[:, j] = -Y[:, ii] @ B[ii, j]
        E[j, j] += K
    assert n * int(np.max(np.abs(E))) < 2**62
    e = int(np.max(np.sum(np.abs(E), axis=1)))
    assert e < K
    assert int(np.max(np.abs(x0))) * int(np.max(np.sum(np.abs(B), axis=1))) + 2 * L < 2**62
    residual = b * L - B @ x0
    assert int(np.max(np.abs(Y))) * sum(map(abs, map(int, residual))) < 2**62
    err = int(np.max(np.abs(Y @ residual)))
    lower = int(np.min(x0))
    assert lower * (K - e) > err
    return rows, x0, K, L, e, err

def exact_cycle_gap(cycle, rows, x0, K, L, e, err):
    m = len(cycle)
    assert m >= 3 and len(set(cycle)) == m
    assert len({rows[i][0] for i in cycle}) == m
    return (sum(int(x0[i]) for i in cycle) - (m - 1) * L) * (K - e) - m * err

def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--max-length", type=int, default=10)
    parser.add_argument("--node-limit", type=int, default=20_000_000)
    args = parser.parse_args()
    assert args.max_length >= 3 and args.node_limit > 0
    started = time.time()
    rows, x0, K, L, e, err = load_certificate()
    vertex_count = len(rows)
    denominator = L * (K - e)
    weights = [(L - int(x)) * (K - e) + err for x in x0]
    assert all(w > 0 for w in weights)
    theoretical_max_length = (denominator - 1) // min(weights)

    lookup = {row: i for i, row in enumerate(rows)}
    known_rows = [
        [(252, 237, 7), (315, 111, 6), (378, 111, 5)],
        [(205, 156, 9), (257, 202, 7), (247, 50, 8), (274, 87, 7)],
    ]
    known_keys = set()
    folds = [folded(row) for row in rows]
    known_gaps = []
    for cycle_rows in known_rows:
        cycle = [lookup[row] for row in cycle_rows]
        bits = [1, 1, 1] if len(cycle) == 3 else [0, 0, 0, 1]
        assert len({rows[i][0] for i in cycle}) == len(cycle)
        parity = 0
        for j, bit in enumerate(bits):
            parity ^= bit
            assert pair_mask(folds[cycle[j]], folds[cycle[(j + 1) % len(cycle)]]) & (1 << bit)
        assert parity == 1
        gap = exact_cycle_gap(cycle, rows, x0, K, L, e, err)
        assert gap > 0
        known_keys.add(frozenset(cycle))
        known_gaps.append(str(gap))

    adjacency = [[] for _ in rows]
    edge_count = 0
    for i in range(vertex_count):
        di = rows[i][0]
        for j in range(i + 1, vertex_count):
            if rows[j][0] == di:
                continue
            mask = pair_mask(folds[i], folds[j])
            if mask in (1, 2):
                bit = 0 if mask == 1 else 1
                adjacency[i].append((j, bit))
                adjacency[j].append((i, bit))
                edge_count += 1

    order = sorted(range(vertex_count), key=lambda i: (weights[i], rows[i], i))
    rank = [0] * vertex_count
    for position, i in enumerate(order):
        rank[i] = position
    for i in range(vertex_count):
        adjacency[i].sort(key=lambda edge: (weights[edge[0]], edge[0], edge[1]))

    search_limit = min(args.max_length, theoretical_max_length)
    nodes = 0
    found = None
    exhausted = True
    path = []
    path_bits = []
    path_set = set()
    used_groups = set()

    def dfs(start, current, parity, cost):
        nonlocal nodes, found, exhausted
        nodes += 1
        if nodes > args.node_limit:
            exhausted = False
            return True
        if len(path) >= 3:
            for nxt, bit in adjacency[current]:
                if nxt == start and (parity ^ bit) == 1:
                    cycle = list(path)
                    bits = path_bits + [bit]
                    if frozenset(cycle) not in known_keys:
                        gap = exact_cycle_gap(cycle, rows, x0, K, L, e, err)
                        assert gap > 0
                        cycle_weight = sum(weights[i] for i in cycle)
                        assert cycle_weight < denominator
                        found = {
                            "rows": [list(rows[i]) for i in cycle],
                            "edge_bits": bits,
                            "gap_numerator": str(gap),
                            "cycle_weight": str(cycle_weight),
                            "denominator": str(denominator),
                        }
                        return True
        if len(path) >= search_limit:
            return False
        for nxt, bit in adjacency[current]:
            if nxt == start or rank[nxt] <= rank[start] or nxt in path_set:
                continue
            group = rows[nxt][0]
            if group in used_groups:
                continue
            new_cost = cost + weights[nxt]
            if new_cost >= denominator:
                continue
            path.append(nxt)
            path_bits.append(bit)
            path_set.add(nxt)
            used_groups.add(group)
            stop = dfs(start, nxt, parity ^ bit, new_cost)
            used_groups.remove(group)
            path_set.remove(nxt)
            path_bits.pop()
            path.pop()
            if stop:
                return True
        return False

    for start in order:
        if weights[start] >= denominator:
            continue
        path[:] = [start]
        path_bits.clear()
        path_set.clear()
        path_set.add(start)
        used_groups.clear()
        used_groups.add(rows[start][0])
        if dfs(start, start, 0, weights[start]):
            break

    if found is not None:
        status = "new-exact-violated-cycle"
    elif exhausted and theoretical_max_length <= args.max_length:
        status = "no-additional-single-row-cycle"
    else:
        status = "bounded-search-incomplete"

    result = {
        "status": status,
        "revision_basis": "main:" + __import__("os").environ.get("UNDER_TEST_SHA", "unspecified"),
        "support_rows": vertex_count,
        "groups": len({d for d, _, _ in rows}),
        "signed_edges": edge_count,
        "inverse_residual": {"K": K, "L": L, "e": e, "err": err},
        "denominator": str(denominator),
        "minimum_vertex_cost": str(min(weights)),
        "theoretical_max_cycle_length": theoretical_max_length,
        "searched_max_cycle_length": search_limit,
        "dfs_nodes": nodes,
        "known_cycle_gap_numerators": known_gaps,
        "new_cycle": found,
        "elapsed_seconds": round(time.time() - started, 3),
    }
    out = Path(__file__).with_name("agent1_signed_cycle_search.json")
    out.write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps(result, indent=2))

if __name__ == "__main__":
    main()

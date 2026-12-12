#!/usr/bin/env python3
"""Exhaustive search for cyclic one-orbit 3-clique graphs with a one-step robber strategy.

For parts V_i = Z_m, all within-part edges are present and cross-edges
V_i -> V_{i+1} are given by translates of D_i. The search checks the
arbitrary-degree cover-free criterion in
../im-results/arbitrary-degree-one-step-coverfree-criterion-agent13.md.

This is exact within this cyclic family and sufficient-strategy class only;
failure to find a triple is not a general nonexistence proof.
"""
from __future__ import annotations
import argparse
from itertools import combinations
import json
import time


def rotate(mask: int, shift: int, m: int) -> int:
    full = (1 << m) - 1
    shift %= m
    return mask if shift == 0 else ((mask << shift) | (mask >> (m - shift))) & full


def negate(mask: int, m: int) -> int:
    out = 0
    for x in range(m):
        if (mask >> x) & 1:
            out |= 1 << ((-x) % m)
    return out


def same_source_safe(mask: int, trans: list[int], m: int) -> bool:
    # A robber neighborhood is not covered by two neighborhoods from
    # distinct other vertices in its own source clique.
    for s in range(1, m):
        for t in range(s, m):
            if mask & ~(trans[s] | trans[t]) == 0:
                return False
    return True


def compatible(mask: int, trans: list[int], neg_trans_other: list[int],
               m: int, full: int, d: int) -> bool:
    # One cop in the robber's source clique and one in the other source clique.
    for s in range(1, m):
        a = trans[s]
        for b in neg_trans_other:
            if mask & ~(a | b) == 0:
                return False

    # If both cops are outside the robber's clique, their neighborhoods must
    # leave at least one vertex in that clique uncovered. This is automatic
    # when 2*d < m; otherwise check all within- and cross-family pairs.
    if 2 * d >= m:
        for family in (trans, neg_trans_other):
            for a in family:
                for b in family:
                    if (a | b) == full:
                        return False
        for a in trans:
            for b in neg_trans_other:
                if (a | b) == full:
                    return False
    return True


def build_graph(m: int, Ds: tuple[int, int, int]) -> list[set[int]]:
    n = 3 * m
    adj = [set() for _ in range(n)]
    for i in range(3):
        for x in range(m):
            u = i * m + x
            for y in range(m):
                adj[u].add(i * m + y)
    for i, D in enumerate(Ds):
        j = (i + 1) % 3
        for x in range(m):
            for y in range(m):
                if (y - x) % m in D:
                    u, v = i * m + x, j * m + y
                    adj[u].add(v)
                    adj[v].add(u)
    return adj


def connected(adj: list[set[int]]) -> bool:
    seen = {0}
    stack = [0]
    while stack:
        v = stack.pop()
        for w in adj[v] - seen:
            seen.add(w)
            stack.append(w)
    return len(seen) == len(adj)


def complement_nonbipartite(adj: list[set[int]]) -> bool:
    n = len(adj)
    color = [-1] * n
    for s in range(n):
        if color[s] >= 0:
            continue
        color[s] = 0
        stack = [s]
        while stack:
            v = stack.pop()
            for w in range(n):
                if w == v or w in adj[v]:
                    continue
                if color[w] < 0:
                    color[w] = 1 - color[v]
                    stack.append(w)
                elif color[w] == color[v]:
                    return True
    return False


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--m", type=int, required=True)
    ap.add_argument("--d", type=int, required=True)
    args = ap.parse_args()
    m, d = args.m, args.d
    if not (1 <= d < m):
        raise SystemExit("require 1 <= d < m")
    full = (1 << m) - 1

    raw = []
    for T in combinations(range(m), d):
        mask = sum(1 << x for x in T)
        trans = [rotate(mask, s, m) for s in range(m)]
        if same_source_safe(mask, trans, m):
            raw.append((mask, T, trans,
                        [rotate(negate(mask, m), s, m) for s in range(m)]))

    count = len(raw)
    edges = [[] for _ in range(count)]
    start = time.time()
    for i, (D, _, trans, _) in enumerate(raw):
        for j, (_, _, _, neg_trans) in enumerate(raw):
            if compatible(D, trans, neg_trans, m, full, d):
                edges[i].append(j)

    checked_triangles = 0
    candidate = None
    for i in range(count):
        for j in edges[i]:
            for k in edges[j]:
                if i not in edges[k]:
                    continue
                checked_triangles += 1
                Ds = (raw[i][0], raw[j][0], raw[k][0])
                graph = build_graph(m, Ds)
                if connected(graph) and complement_nonbipartite(graph):
                    candidate = (raw[i][1], raw[j][1], raw[k][1])
                    break
            if candidate is not None:
                break
        if candidate is not None:
            break

    print(json.dumps({
        "m": m,
        "d": d,
        "same_source_valid_sets": count,
        "directed_compatibility_edges": sum(map(len, edges)),
        "directed_triangles_checked": checked_triangles,
        "candidate_D": None if candidate is None else [list(x) for x in candidate],
        "order": None if candidate is None else 3 * m,
        "seconds": round(time.time() - start, 3),
        "scope": "exact for cyclic one-orbit relation sets and this sufficient one-step strategy only"
    }, sort_keys=True))


if __name__ == "__main__":
    main()

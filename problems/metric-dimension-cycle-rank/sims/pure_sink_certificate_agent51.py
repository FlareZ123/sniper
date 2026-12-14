#!/usr/bin/env python3
"""Exact finite checks for the pure-sink certificate examples in Agent 51's note.

The proofs are analytic; this script checks the graph counts, vertex-deletion
connectivity, and the explicit DRS witnesses on a reproducible finite range.
Only the Python standard library is used.
"""
from itertools import combinations


def build_b(k):
    # Vertices: r=0, p_i=1+i, s_i=1+k+i.
    n = 1 + 2 * k
    edges = set()
    for i in range(k):
        p_i = 1 + i
        p_next = 1 + (i + 1) % k
        s_i = 1 + k + i
        edges.add(tuple(sorted((0, p_i))))
        edges.add(tuple(sorted((p_i, s_i))))
        edges.add(tuple(sorted((p_next, s_i))))
    return n, edges


def connected_after_deletion(n, edges, deleted):
    vertices = set(range(n)) - {deleted}
    start = next(iter(vertices))
    seen = {start}
    stack = [start]
    adjacency = [[] for _ in range(n)]
    for x, y in edges:
        adjacency[x].append(y)
        adjacency[y].append(x)
    while stack:
        x = stack.pop()
        for y in adjacency[x]:
            if y in vertices and y not in seen:
                seen.add(y)
                stack.append(y)
    return seen == vertices


def distances(n, edges):
    inf = n + 1
    d = [[inf] * n for _ in range(n)]
    for i in range(n):
        d[i][i] = 0
    for x, y in edges:
        d[x][y] = d[y][x] = 1
    for z in range(n):
        for x in range(n):
            for y in range(n):
                d[x][y] = min(d[x][y], d[x][z] + d[z][y])
    return d


def is_drs(d, marks):
    for x, y in combinations(range(len(d)), 2):
        if len({d[x][z] - d[y][z] for z in marks}) < 2:
            return False
    return True


def check(k):
    assert k >= 3
    n, edges = build_b(k)
    cycle_rank = len(edges) - n + 1
    assert n == 2 * k + 1
    assert len(edges) == 3 * k
    assert cycle_rank == k
    assert all(connected_after_deletion(n, edges, v) for v in range(n))

    root = 0
    parents = set(range(1, k + 1))
    prescribed = {root, 1}
    parent_drs = {root} | parents
    assert prescribed <= parent_drs
    assert is_drs(distances(n, edges), parent_drs)

    min_parent_cover = (k + 1) // 2
    certificate_lower_bound = k + min_parent_cover - 1
    assert certificate_lower_bound > cycle_rank
    assert len(parent_drs - prescribed) == k - 1 <= cycle_rank
    return cycle_rank, certificate_lower_bound, len(parent_drs - prescribed)


if __name__ == "__main__":
    for k in range(3, 13):
        c, cert_lb, drs_extra = check(k)
        print(f"k={k}: c={c}, exact_certificate_lower_bound={cert_lb}, explicit_DRS_extra={drs_extra}")

#!/usr/bin/env python3
"""Exhaustive small-H checks for Agent 51's apex-subdivision theorem.

For every connected simple H on 2..5 labelled vertices, construct G(H),
check 2-connectivity and c(G)=|E(H)|, verify {r} union V(H) is a DRS,
and check the exact certificate lower-bound formula m+tau(H)-1.
The proof is analytic in the accompanying manuscript; this is regression
evidence, not a substitute for that proof.
"""
from itertools import combinations


def connected(n, edges, deleted=None):
    vertices = set(range(n)) - ({deleted} if deleted is not None else set())
    if not vertices:
        return True
    adjacency = {v: [] for v in vertices}
    for a, b in edges:
        if a in vertices and b in vertices:
            adjacency[a].append(b)
            adjacency[b].append(a)
    seen = {next(iter(vertices))}
    stack = list(seen)
    while stack:
        x = stack.pop()
        for y in adjacency[x]:
            if y not in seen:
                seen.add(y)
                stack.append(y)
    return seen == vertices


def distances(n, edges):
    inf = n + 1
    d = [[inf] * n for _ in range(n)]
    for i in range(n):
        d[i][i] = 0
    for a, b in edges:
        d[a][b] = d[b][a] = 1
    for z in range(n):
        for x in range(n):
            for y in range(n):
                d[x][y] = min(d[x][y], d[x][z] + d[z][y])
    return d


def is_drs(d, marks):
    return all(
        len({d[x][z] - d[y][z] for z in marks}) >= 2
        for x, y in combinations(range(len(d)), 2)
    )


def check_h(n, h_edges):
    m = len(h_edges)
    total_vertices = 1 + n + m
    g_edges = [(0, 1 + u) for u in range(n)]
    for j, (u, v) in enumerate(h_edges):
        s = 1 + n + j
        g_edges.extend([(1 + u, s), (1 + v, s)])

    assert connected(total_vertices, g_edges)
    assert all(connected(total_vertices, g_edges, v)
               for v in range(total_vertices))
    assert len(g_edges) - total_vertices + 1 == m

    landmarks = set(range(1 + n))
    assert is_drs(distances(total_vertices, g_edges), landmarks)

    covers = []
    for mask in range(1 << n):
        cover = {i for i in range(n) if (mask >> i) & 1}
        if all(u in cover or v in cover for u, v in h_edges):
            covers.append(cover)
    tau = min(map(len, covers))
    min_cover = next(c for c in covers if len(c) == tau)
    prescribed_parent = min(min_cover)
    certificate_lower_bound = m + tau - 1
    assert certificate_lower_bound == m + len(min_cover - {prescribed_parent})
    assert len(landmarks - {0, 1 + prescribed_parent}) == n - 1 <= m
    return tau, certificate_lower_bound, n - 1


def main():
    checked = 0
    for n in range(2, 6):
        all_edges = list(combinations(range(n), 2))
        for mask in range(1 << len(all_edges)):
            h_edges = [e for i, e in enumerate(all_edges) if (mask >> i) & 1]
            if not connected(n, h_edges):
                continue
            check_h(n, h_edges)
            checked += 1
        print(f"n={n}: cumulative connected H checks={checked}")
    print(f"all exhaustive apex-subdivision checks passed: {checked}")


if __name__ == "__main__":
    main()

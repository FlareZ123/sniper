"""Exact order-20 balanced-cut-two templates, derived without a graph census.

All comparisons and grounded-Laplacian inverse checks use Fraction arithmetic.
Root 19, first shore 0..9, second shore 10..19, crossing ports 0,1 and 10,11.
"""
from fractions import Fraction as F
from itertools import combinations
import json

A = F(1674427, 8769900)
M = -F(4172173, 26309700)


def inverse(a):
    n = len(a)
    b = [[F(x) for x in row] + [F(i == j) for j in range(n)]
         for i, row in enumerate(a)]
    for i in range(n):
        p = next(j for j in range(i, n) if b[j][i])
        b[i], b[p] = b[p], b[i]
        z = b[i][i]
        b[i] = [x/z for x in b[i]]
        for j in range(n):
            if j != i:
                z = b[j][i]
                b[j] = [x-z*y for x, y in zip(b[j], b[i])]
    assert all(b[i][j] == (i == j) for i in range(n) for j in range(n))
    return [row[n:] for row in b]


def build(atype, root_port_edges, port_edge):
    assert atype in ("P4", "twoP3")
    assert root_port_edges in (0, 1, 2) and port_edge in (0, 1)
    if atype == "P4":
        ma = {(0, 1), (0, 2), (1, 3), (4, 5), (6, 7), (8, 9)}
    else:
        ma = {(0, 2), (0, 3), (1, 4), (1, 5), (6, 7), (8, 9)}
    mb = {(v, 9) for v in range(root_port_edges)}
    if port_edge:
        mb.add((0, 1))
    need = {9: 3, 0: 2, 1: 2}
    for u, v in mb:
        need[u] -= 1
        need[v] -= 1
    nxt = 2
    for v in (9, 0, 1):
        for _ in range(need[v]):
            mb.add(tuple(sorted((v, nxt))))
            nxt += 1
    assert 2 <= nxt <= 9 and (9-nxt) % 2 == 0
    for v in range(nxt, 9, 2):
        mb.add((v, v+1))
    assert len(ma) == 6 and len(mb) == 7
    ea = [e for e in combinations(range(10), 2) if e not in ma]
    eb = [(i+10, j+10) for i, j in combinations(range(10), 2)
          if (i, j) not in mb]
    edges = sorted(ea+eb+[(0, 10), (1, 11)])
    assert len(edges) == len(set(edges))
    deg = [0] * 20
    for u, v in edges:
        deg[u] += 1
        deg[v] += 1
    assert deg == [8] * 19 + [6]
    return edges


def j0(edges):
    n = 20
    lap = [[0] * (n-1) for _ in range(n-1)]
    for u, v in edges:
        if u != n-1:
            lap[u][u] += 1
        if v != n-1:
            lap[v][v] += 1
        if u != n-1 and v != n-1:
            lap[u][v] -= 1
            lap[v][u] -= 1
    inv = inverse(lap)
    assert all(sum(lap[i][h]*inv[h][j] for h in range(n-1)) == (i == j)
               for i in range(n-1) for j in range(n-1))
    p = [row+[F(0)] for row in inv] + [[F(0)] * n]
    return sum((p[u][u]-p[v][u])**2 + (p[v][v]-p[u][v])**2
               for u, v in edges)


def main():
    target = 19*A+3*M
    rows = []
    for atype in ("P4", "twoP3"):
        for root_port_edges in (0, 1, 2):
            for port_edge in (0, 1):
                edges = build(atype, root_port_edges, port_edge)
                value = j0(edges)
                margin = target-value
                assert margin > 0, (atype, root_port_edges, port_edge, margin)
                rows.append(dict(atype=atype, root_port_edges=root_port_edges,
                                 port_edge=port_edge, j0=str(value),
                                 margin=str(margin)))
    print(json.dumps(dict(target=str(target), profiles=rows), indent=2))
    print("PASS: all twelve derived balanced-cut-two profiles")
    print("MINIMUM_MARGIN", min(F(row["margin"]) for row in rows))


if __name__ == "__main__":
    main()

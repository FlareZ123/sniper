#!/usr/bin/env python3
"""Exhaustive regression for the pair-deletion regular-card lemma."""
from itertools import combinations


def check_order(n):
    edges = list(combinations(range(n), 2))
    qualifying = 0
    for lam in range(1, n - 3):
        for mask in range(1 << len(edges)):
            adj = [[False] * n for _ in range(n)]
            degree = [0] * n
            for bit, (u, v) in enumerate(edges):
                if (mask >> bit) & 1:
                    adj[u][v] = adj[v][u] = True
                    degree[u] += 1
                    degree[v] += 1
            partners = [set() for _ in range(n)]
            for u, v in edges:
                if all(
                    sum(adj[x][y] for y in range(n) if y not in (u, v)) == lam
                    for x in range(n) if x not in (u, v)
                ):
                    partners[u].add(v)
                    partners[v].add(u)
            if not all(partners):
                continue
            qualifying += 1
            pair_edges = [(u, v) for u, v in edges if v in partners[u]]
            is_star = any(
                all(u == centre or v == centre for u, v in pair_edges)
                for centre in range(n)
            )
            assert not is_star, (n, lam, mask, degree, pair_edges)
            assert all(lam <= d <= lam + 2 for d in degree), (
                n, lam, mask, degree, pair_edges
            )

            for x in range(n):
                q = degree[x] - lam
                for u, v in pair_edges:
                    if x not in (u, v):
                        assert int(adj[x][u]) + int(adj[x][v]) == q
                if q == 0:
                    for y in range(n):
                        if adj[x][y]:
                            assert partners[y] == {x}
                elif q == 2:
                    for y in range(n):
                        if y != x and not adj[x][y]:
                            assert partners[y] == {x}
                else:
                    for u, v in pair_edges:
                        if x not in (u, v):
                            assert adj[x][u] != adj[x][v]

            if all(d == lam + 1 for d in degree):
                def bipartite(skip=None):
                    color = {}
                    for root in range(n):
                        if root == skip or root in color:
                            continue
                        color[root] = 0
                        stack = [root]
                        while stack:
                            u = stack.pop()
                            for v in partners[u]:
                                if v == skip:
                                    continue
                                if v not in color:
                                    color[v] = 1 - color[u]
                                    stack.append(v)
                                elif color[v] == color[u]:
                                    return False
                    return True

                if not bipartite():
                    p_degrees = [len(p) for p in partners]
                    assert n % 2 == 1 and all(d == 2 for d in p_degrees), (
                        n, lam, mask, pair_edges, p_degrees
                    )

            for x in range(n):
                q = degree[x] - lam
                for u, v in pair_edges:
                    if x not in (u, v):
                        assert int(adj[x][u]) + int(adj[x][v]) == q
                if q == 0:
                    for y in range(n):
                        if adj[x][y]:
                            assert partners[y] == {x}
                elif q == 2:
                    for y in range(n):
                        if y != x and not adj[x][y]:
                            assert partners[y] == {x}
                else:
                    for u, v in pair_edges:
                        if x not in (u, v):
                            assert adj[x][u] != adj[x][v]

            if all(d == lam + 1 for d in degree):
                def bipartite():
                    color = {}
                    for root in range(n):
                        if root in color:
                            continue
                        color[root] = 0
                        stack = [root]
                        while stack:
                            u = stack.pop()
                            for v in partners[u]:
                                if v not in color:
                                    color[v] = 1 - color[u]
                                    stack.append(v)
                                elif color[v] == color[u]:
                                    return False
                    return True

                if not bipartite():
                    p_degrees = [len(p) for p in partners]
                    assert n % 2 == 1 and all(d == 2 for d in p_degrees), (
                        n, lam, mask, pair_edges, p_degrees
                    )
    return qualifying


def main():
    totals = {n: check_order(n) for n in (5, 6)}
    assert totals == {5: 0, 6: 350}
    print("pair-deletion neighborhood regression PASS:", totals)


if __name__ == "__main__":
    main()

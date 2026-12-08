#!/usr/bin/env python3
"""Exhaustive bipartite census for a nonmodular heavy-coordinate medico locus.

Any graph with a medico vertex is bipartite, so enumerating all connected
bipartite graphs of order at most eight is sufficient for this finite search.
The script searches all bipartition sizes and all edge masks, and reports the
first graph whose nonempty medico locus has a cover coordinate of weight > 1
while the ambient graph is nonmodular. This is a finite census, not a general
classification theorem.
"""
from itertools import combinations


def analyze(left, right, mask):
    n = left + right
    adj = [0] * n
    edges = []
    for i in range(left):
        for j in range(right):
            if (mask >> (i * right + j)) & 1:
                u, v = i, left + j
                adj[u] |= 1 << v
                adj[v] |= 1 << u
                edges.append((u, v))

    dist = [[n + 1] * n for _ in range(n)]
    for s in range(n):
        dist[s][s] = 0
        queue = [s]
        for u in queue:
            bits = adj[u]
            while bits:
                bit = bits & -bits
                bits -= bit
                v = bit.bit_length() - 1
                if dist[s][v] == n + 1:
                    dist[s][v] = dist[s][u] + 1
                    queue.append(v)
        if len(queue) != n:
            return None

    def med(a, b, c):
        return [
            w for w in range(n)
            if dist[a][w] + dist[w][b] == dist[a][b]
            and dist[a][w] + dist[w][c] == dist[a][c]
            and dist[b][w] + dist[w][c] == dist[b][c]
        ]

    roots = [
        r for r in range(n)
        if all(len(med(r, x, y)) == 1
               for x, y in combinations(range(n), 2))
    ]
    if not roots:
        return None

    nonmodular_triple = next(
        (triple for triple in combinations(range(n), 3)
         if not med(*triple)),
        None,
    )
    if nonmodular_triple is None:
        return None

    root = roots[0]

    def le(x, y):
        return dist[root][x] + dist[x][y] == dist[root][y]

    for q in roots:
        if q == root:
            continue
        lower = [p for p in roots if p != q and le(p, q)]
        covers = [
            p for p in lower
            if not any(z not in (p, q) and le(p, z) and le(z, q)
                       for z in roots)
        ]
        if len(covers) == 1 and dist[covers[0]][q] > 1:
            return {
                "left": left,
                "right": right,
                "edges": edges,
                "roots": roots,
                "root": root,
                "heavy_cover": (covers[0], q, dist[covers[0]][q]),
                "nonmodular_triple": nonmodular_triple,
            }
    return None


def main():
    for n in range(2, 9):
        for left in range(1, n // 2 + 1):
            right = n - left
            for mask in range(1, 1 << (left * right)):
                result = analyze(left, right, mask)
                if result is not None:
                    print(
                        "FIRST WITNESS",
                        f"order={n}",
                        f"bipartition={left}+{right}",
                        f"roots={result['roots']}",
                        f"heavy_cover={result['heavy_cover']}",
                        f"nonmodular_triple={result['nonmodular_triple']}",
                        f"edges={result['edges']}",
                    )
                    return
    print("NO WITNESS THROUGH ORDER 8")


if __name__ == "__main__":
    main()

#!/usr/bin/env python3
"""Exhaustive small-tree check of the weighted centroid parity lemma."""
from itertools import product


def prufer_tree(n, seq):
    deg = [1] * n
    for x in seq:
        deg[x] += 1
    adj = [set() for _ in range(n)]
    for x in seq:
        leaf = next(i for i, d in enumerate(deg) if d == 1)
        adj[leaf].add(x)
        adj[x].add(leaf)
        deg[leaf] -= 1
        deg[x] -= 1
    leaves = [i for i, d in enumerate(deg) if d == 1]
    if n == 2:
        adj[0].add(1)
        adj[1].add(0)
    else:
        x, y = leaves
        adj[x].add(y)
        adj[y].add(x)
    return adj


def check_root(adj, weights, root):
    n = len(weights)
    parent = [-1] * n
    depth = [0] * n
    order = [root]
    parent[root] = root
    for v in order:
        for u in adj[v]:
            if parent[u] == -1:
                parent[u] = v
                depth[u] = depth[v] + 1
                order.append(u)
    sub = weights[:]
    for v in reversed(order[1:]):
        sub[parent[v]] += sub[v]
    total = sum(weights)
    if any(sub[v] > total / 2 for v in adj[root]):
        return None
    odd = sum(weights[v] for v in range(n) if depth[v] % 2)
    even = total - odd
    weighted_depth = sum(sub[v] for v in order[1:])
    return weighted_depth, odd * even


def main():
    for n in range(2, 7):
        checked = 0
        for seq in product(range(n), repeat=n - 2):
            adj = prufer_tree(n, seq)
            for weights in product((1, 2, 3), repeat=n):
                for root in range(n):
                    result = check_root(adj, list(weights), root)
                    if result is None:
                        continue
                    checked += 1
                    lhs, rhs = result
                    if lhs > rhs:
                        raise SystemExit(
                            f"FAIL n={n} seq={seq} weights={weights} "
                            f"root={root}: {lhs}>{rhs}"
                        )
        print(f"n={n}: {checked} centroid-root instances PASS")
    print("PASS")


if __name__ == "__main__":
    main()

#!/usr/bin/env python3
"""Verify the sharp construction for positive sibling/tuft pairs.

No third-party packages are required. The script checks s,t in 1..7 and
q in 0..7, where q is the number of extra vertices beyond s+t+2.
"""

from itertools import product


def construct(s: int, t: int, q: int):
    """Return adjacency sets for the extremal graph of order s+t+q+2."""
    S = list(range(s + 1))
    root = s + 1
    leaves = list(range(root + 1, root + 1 + t))
    extras = list(range(root + 1 + t, root + 1 + t + q))
    n = s + t + q + 2
    adj = [set() for _ in range(n)]

    clique = S + [root]
    for i, u in enumerate(clique):
        for v in clique[i + 1:]:
            adj[u].add(v)
            adj[v].add(u)

    for x in extras:
        for u in S:
            adj[x].add(u)
            adj[u].add(x)

    for leaf in leaves:
        adj[root].add(leaf)
        adj[leaf].add(root)

    return adj


def statistics(adj):
    n = len(adj)
    closed = [adj[v] | {v} for v in range(n)]
    sibling_number = max(
        sum(closed[u] == closed[v] for u in range(n)) - 1
        for v in range(n)
    )
    leaves = [v for v in range(n) if len(adj[v]) == 1]
    tuft_number = max(
        sum(leaf in adj[v] for leaf in leaves)
        for v in range(n)
    )
    return sibling_number, tuft_number


def main():
    checked = 0
    for s, t, q in product(range(1, 8), range(1, 8), range(8)):
        adj = construct(s, t, q)
        assert len(adj) == s + t + q + 2
        got = statistics(adj)
        assert got == (s, t), (s, t, q, got)
        checked += 1
    print(f"verified {checked} parameter triples")


if __name__ == "__main__":
    main()

#!/usr/bin/env python3
"""Check the positive-support construction inside the C4 reduction fibre."""
from itertools import product


def construct(s, t, q):
    S = list(range(s + 1))
    u1, w, u3 = s + 1, s + 2, s + 3
    adj = [set() for _ in range(s + 4)]

    def edge(a, b):
        adj[a].add(b)
        adj[b].add(a)

    # Replace vertex 0 of C4 by the true-twin clique S.
    for i, a in enumerate(S):
        for b in S[i + 1:]:
            edge(a, b)
        edge(a, u1)
        edge(a, u3)
    edge(u1, w)
    edge(w, u3)

    # Attach the t-leaf tuft at u1.
    for _ in range(t):
        leaf = len(adj)
        adj.append(set())
        edge(u1, leaf)

    # q extra vertices: pairs form length-two paths at w; an odd remainder
    # is one direct leaf at w. All these vertices disappear under pruning.
    for _ in range(q // 2):
        x = len(adj)
        adj.append(set())
        y = len(adj)
        adj.append(set())
        edge(w, x)
        edge(x, y)
    if q % 2:
        leaf = len(adj)
        adj.append(set())
        edge(w, leaf)

    return adj


def statistics(adj):
    n = len(adj)
    closed = [adj[v] | {v} for v in range(n)]
    sibling = max(sum(closed[u] == closed[v] for u in range(n)) - 1
                     for v in range(n))
    leaves = [v for v in range(n) if len(adj[v]) == 1]
    tuft = max(sum(leaf in adj[v] for leaf in leaves) for v in range(n))
    return sibling, tuft


def reduce_graph(adj):
    adj = [set(x) for x in adj]
    while True:
        leaves = {v for v in range(len(adj)) if len(adj[v]) == 1}
        if leaves and len(leaves) < len(adj):
            keep = [v for v in range(len(adj)) if v not in leaves]
            index = {v: i for i, v in enumerate(keep)}
            adj = [{index[w] for w in adj[v] if w in index} for v in keep]

        closed = [adj[v] | {v} for v in range(len(adj))]
        classes = []
        used = set()
        for v in range(len(adj)):
            if v in used:
                continue
            cls = [u for u in range(len(adj)) if closed[u] == closed[v]]
            used.update(cls)
            classes.append(cls)
        if all(len(cls) == 1 for cls in classes):
            return adj

        index = {v: i for i, cls in enumerate(classes) for v in cls}
        new = [set() for _ in classes]
        for i, cls in enumerate(classes):
            for v in cls:
                for w in adj[v]:
                    j = index[w]
                    if i != j:
                        new[i].add(j)
        adj = new


def is_c4(adj):
    if len(adj) != 4 or any(len(ns) != 2 for ns in adj):
        return False
    seen = {0}
    frontier = [0]
    while frontier:
        v = frontier.pop()
        for w in adj[v] - seen:
            seen.add(w)
            frontier.append(w)
    return len(seen) == 4


def main():
    checked = 0
    for s, t, q in product(range(1, 6), range(1, 6), range(8)):
        graph = construct(s, t, q)
        assert len(graph) == 4 + s + t + q
        assert statistics(graph) == (s, t), (s, t, q, statistics(graph))
        assert is_c4(reduce_graph(graph)), (s, t, q)
        checked += 1
    print(f"verified {checked} C4-fibre parameter triples")


if __name__ == "__main__":
    main()

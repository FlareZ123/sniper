#!/usr/bin/env python3
"""Literal undirected graph replay for the O(K) full-lattice gadget."""
from collections import Counter

def gadget(K, k=None, l=None):
    assert K >= 1
    parents = {}
    nxt = 1
    def add(parent):
        nonlocal nxt
        v = nxt
        nxt += 1
        parents[v] = parent
        return v
    ordinary = [add(0) for _ in range(K)]
    stems = []
    for _ in range(K):
        v = add(0)
        stems.append(v)
        add(v)
    U = add(0)
    U_leaves = [add(U) for _ in range(K)]
    q = nxt
    if k is not None:
        assert 1 <= k <= K and 0 <= l < k
        for v in U_leaves:
            parents[v] = 0
        # The old reservoir is recycled as T.
        for v in ordinary[:l] + stems[:k-1-l]:
            parents[v] = U
    adj = {v: [] for v in range(-2, q)}
    def edge(a, b):
        adj[a].append(b)
        adj[b].append(a)
    for v, p in parents.items():
        edge(v, p)
    # Explicit nonleaf external parent, excluded from family counts.
    edge(0, -1)
    edge(-1, -2)
    assert len(parents) == q-1
    for v in parents:
        w = v
        seen = set()
        while w:
            assert w not in seen
            seen.add(w)
            w = parents[w]
    degree = {v: len(n) for v, n in adj.items()}
    types = {v: (degree[v], sum(degree[w] == 1 for w in adj[v]))
             for v in range(q)}
    counts = Counter(t for t in types.values()
                     if 1 <= t[0] <= K and 0 <= t[1] < t[0])
    assert q == 4*K+2
    return counts

def main():
    checks = 0
    for K in range(1, 37):
        baseline = gadget(K)
        for k in range(1, K+1):
            for l in range(k):
                assert gadget(K, k, l) == baseline + Counter({(k,l): 1})
                checks += 1
    assert checks == 8436
    print(f"PASS: {checks} literal graph linear-gadget histogram differences")
if __name__ == "__main__":
    main()

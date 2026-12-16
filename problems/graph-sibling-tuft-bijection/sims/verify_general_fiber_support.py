#!/usr/bin/env python3
"""Sample-check the general construction in nontrivial reduction fibres.

Enumerates all leafless point-distinguishing cores on 4 vertices, samples
10 such cores on 5 vertices and 3 on 6 vertices (seed 0), then checks every
ordered triple for order 4 and five sampled triples for larger cores. For
s,t=1..3 and q=0..3 it verifies exact statistics and reduction back to the
original core up to isomorphism. Standard library only.
"""
from itertools import combinations, permutations, product
import random


def canonical(adj):
    n = len(adj)
    best = None
    for p in permutations(range(n)):
        bits = ''.join('1' if p[j] in adj[p[i]] else '0'
                       for i in range(n) for j in range(i + 1, n))
        if best is None or bits < best:
            best = bits
    return n, best


def connected(adj):
    if not adj:
        return False
    seen = {0}
    stack = [0]
    while stack:
        v = stack.pop()
        for w in adj[v] - seen:
            seen.add(w)
            stack.append(w)
    return len(seen) == len(adj)


def is_core(adj):
    if not connected(adj) or any(len(ns) < 2 for ns in adj):
        return False
    closed = [adj[v] | {v} for v in range(len(adj))]
    return len(set(map(frozenset, closed))) == len(adj)


def all_cores(n):
    edges = list(combinations(range(n), 2))
    for mask in range(1 << len(edges)):
        adj = [set() for _ in range(n)]
        for i, (u, v) in enumerate(edges):
            if mask >> i & 1:
                adj[u].add(v)
                adj[v].add(u)
        if is_core(adj):
            yield adj


def construct(core, u, r, w, s, t, q):
    n = len(core)
    S = list(range(s + 1))
    old = {v: (s + 1 + v if v < u else s + v)
           for v in range(n) if v != u}
    adj = [set() for _ in range(s + n)]

    def edge(a, b):
        adj[a].add(b)
        adj[b].add(a)

    # Replace u by a clique S with the same external neighborhood.
    for i, a in enumerate(S):
        for b in S[i + 1:]:
            edge(a, b)
        for v in core[u]:
            edge(a, old[v])

    for a in range(n):
        if a == u:
            continue
        for b in core[a]:
            if b != u and a < b:
                edge(old[a], old[b])

    root, path_root = old[r], old[w]
    for _ in range(t):
        leaf = len(adj)
        adj.append(set())
        edge(root, leaf)

    for _ in range(q // 2):
        x = len(adj)
        adj.append(set())
        y = len(adj)
        adj.append(set())
        edge(path_root, x)
        edge(x, y)

    if q % 2:
        leaf = len(adj)
        adj.append(set())
        edge(path_root, leaf)

    return adj


def statistics(adj):
    n = len(adj)
    closed = [adj[v] | {v} for v in range(n)]
    sibling = max(sum(closed[u] == closed[v] for u in range(n)) - 1
                  for v in range(n))
    leaves = [v for v in range(n) if len(adj[v]) == 1]
    tuft = max(sum(leaf in adj[v] for leaf in leaves)
               for v in range(n))
    return sibling, tuft


def reduce_graph(adj):
    adj = [set(ns) for ns in adj]
    while True:
        leaves = {v for v in range(len(adj)) if len(adj[v]) == 1}
        if leaves and len(leaves) < len(adj):
            keep = [v for v in range(len(adj)) if v not in leaves]
            index = {v: i for i, v in enumerate(keep)}
            adj = [{index[w] for w in adj[v] if w in index} for v in keep]

        closed = [adj[v] | {v} for v in range(len(adj))]
        classes, used = [], set()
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


def main():
    random.seed(0)
    cores4 = list(all_cores(4))
    five = list(all_cores(5))
    six = list(all_cores(6))
    cores5 = random.sample(five, min(10, len(five)))
    cores6 = random.sample(six, min(3, len(six)))

    checked = 0
    for core in cores4 + cores5 + cores6:
        triples = list(permutations(range(len(core)), 3))
        if len(core) > 4:
            random.shuffle(triples)
            triples = triples[:5]
        for u, r, w in triples:
            for s, t, q in product(range(1, 4), range(1, 4), range(4)):
                graph = construct(core, u, r, w, s, t, q)
                assert statistics(graph) == (s, t)
                assert canonical(reduce_graph(graph)) == canonical(core)
                checked += 1

    print(f"verified {checked} fibre constructions over 3 order-4, "
          "10 sampled order-5, and 3 sampled order-6 cores")


if __name__ == "__main__":
    main()

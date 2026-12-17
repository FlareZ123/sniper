#!/usr/bin/env python3
"""Exact replay of the 18-vertex one-C4 boundary instance and its ten states.

This is a finite regression, not a proof of the universal four-terminal lemma.
"""
from itertools import combinations

POINTS = [f"p{i}" for i in range(7)]
LINES = [f"l{i}" for i in range(7)]
CORE = ["a", "c", "b", "d"]
H_VERTICES = POINTS + LINES
ALL_VERTICES = H_VERTICES + CORE
PART = {v: 0 for v in POINTS} | {v: 1 for v in LINES} | {"a": 0, "b": 0, "c": 1, "d": 1}


def add_edge(adj, u, v):
    assert u != v and v not in adj[u]
    adj[u].add(v)
    adj[v].add(u)


def make_graph():
    adj = {v: set() for v in ALL_VERTICES}
    triples = {f"l{i}": {f"p{i}", f"p{(i+1)%7}", f"p{(i+3)%7}"} for i in range(7)}
    for line, pts in triples.items():
        for p in pts:
            add_edge(adj, p, line)

    # The induced matching edges p0-l6 and p1-l1 are removed.
    adj["p0"].remove("l6"); adj["l6"].remove("p0")
    adj["p1"].remove("l1"); adj["l1"].remove("p1")

    # Replace them by the C4 core a-c-b-d-a and its four external terminals.
    for u, v in [("a", "c"), ("c", "b"), ("b", "d"), ("d", "a"),
                 ("a", "l6"), ("b", "l1"), ("c", "p0"), ("d", "p1")]:
        add_edge(adj, u, v)
    return adj


def four_cycles(adj):
    # Every C4 is counted once from each of its two opposite-vertex pairs.
    count = 0
    for side in (0, 1):
        vs = [v for v in adj if PART[v] == side]
        for u, v in combinations(vs, 2):
            common = adj[u] & adj[v]
            count += len(common) * (len(common)-1) // 2
    return count // 2


def dominates(adj, chosen, target):
    covered = set(chosen)
    for v in chosen:
        covered.update(adj[v])
    return target <= covered


def min_dom_size(adj, target, limit=None):
    vertices = list(adj)
    if not target:
        return 0
    upper = len(vertices) if limit is None else limit
    for k in range(upper + 1):
        for chosen in combinations(vertices, k):
            if dominates(adj, set(chosen), target):
                return k
    return None


def main():
    graph = make_graph()
    assert len(graph) == 18
    assert all(len(graph[v]) == 3 for v in graph)
    assert all(PART[u] != PART[v] for u in graph for v in graph[u])
    assert four_cycles(graph) == 1

    gamma = min_dom_size(graph, set(graph), limit=5)
    assert gamma == 5, gamma

    exterior = {v: set(graph[v]) & set(H_VERTICES) for v in H_VERTICES}
    assert sum(map(len, exterior.values())) // 2 == 19
    terminals = ["l6", "p0", "l1", "p1"]  # attached to a,c,b,d respectively
    assert [len(exterior[v]) for v in terminals] == [2, 2, 2, 2]
    assert all(len(exterior[v]) == 3 for v in H_VERTICES if v not in terminals)
    assert four_cycles(exterior) == 0

    choices = list(combinations(CORE, 2))
    choices += [("a", "l1"), ("c", "p1"), ("b", "l6"), ("d", "p0")]
    assert len(choices) == 10
    results = []
    for d0 in choices:
        pre_dominated = set()
        for x in d0:
            if x in exterior:
                pre_dominated.add(x)
                pre_dominated.update(exterior[x])
            else:
                pre_dominated.update(graph[x] & set(H_VERTICES))
        target = set(H_VERTICES) - pre_dominated
        size = min_dom_size(exterior, target, limit=4)
        assert size is not None, (d0, sorted(pre_dominated), sorted(target))
        results.append((d0, size, len(pre_dominated)))

    assert all(size <= 4 for _, size, _ in results)
    assert [size for _, size, _ in results[:6]] == [4] * 6
    assert [size for _, size, _ in results[6:]] == [3] * 4
    print("PASS: 18 vertices; cubic bipartite; exactly one C4; gamma=5")
    print("PASS: C4-free exterior; four degree-2 terminals; ten local states")
    for d0, size, pre_size in results:
        print(f"D0={d0}: min |D_H|={size}; |P(D0)|={pre_size}")


if __name__ == "__main__":
    main()

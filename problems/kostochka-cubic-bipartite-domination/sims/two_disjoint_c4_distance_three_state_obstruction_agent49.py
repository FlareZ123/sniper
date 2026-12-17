#!/usr/bin/env python3
"""A 34-vertex distance-three example where arbitrary mixed states fail."""
from collections import deque
from itertools import combinations

WEIGHT = {0: 12, 1: 8, 2: 5, 3: 4}

def add_edge(adj, u, v):
    assert u != v and v not in adj[u], (u, v)
    adj[u].add(v)
    adj[v].add(u)

def build_graph():
    points = [f"p{i}" for i in range(7)]
    lines = [f"l{i}" for i in range(7)]
    vertices = points + lines + [f"v{i}" for i in range(4)] + [f"w{i}" for i in range(4)]
    vertices += [f"t{i}" for i in range(4)] + [f"s{i}" for i in range(4)]
    vertices += ["x0", "x1", "y0", "y1"]
    adj = {v: set() for v in vertices}
    part = ({v: 0 for v in points} | {v: 1 for v in lines}
            | {f"v{i}": i % 2 for i in range(4)}
            | {f"w{i}": i % 2 for i in range(4)}
            | {f"t{i}": 1 - i % 2 for i in range(4)}
            | {f"s{i}": 1 - i % 2 for i in range(4)}
            | {"x0": 0, "x1": 0, "y0": 1, "y1": 1})
    for i in range(7):
        for p in {f"p{i}", f"p{(i + 1) % 7}", f"p{(i + 3) % 7}"}:
            add_edge(adj, p, f"l{i}")
    for u, v in [("p0", "l0"), ("p1", "l1")]:
        adj[u].remove(v)
        adj[v].remove(u)
    for prefix in ("v", "w"):
        for i in range(4):
            add_edge(adj, f"{prefix}{i}", f"{prefix}{(i + 1) % 4}")
    for i in range(4):
        add_edge(adj, f"v{i}", f"t{i}")
        add_edge(adj, f"w{i}", f"s{i}")
    for u, v in [("t0", "s1"), ("t1", "s0"), ("t2", "s3"), ("t3", "s2")]:
        add_edge(adj, u, v)
    for u, v, x in [("t0", "s0", "x0"), ("t2", "s2", "x1"),
                    ("t1", "s1", "y0"), ("t3", "s3", "y1")]:
        add_edge(adj, u, x)
        add_edge(adj, v, x)
    for x, core in [("x0", "l0"), ("x1", "l1"), ("y0", "p0"), ("y1", "p1")]:
        add_edge(adj, x, core)
    assert all(part[u] != part[v] for u in adj for v in adj[u])
    assert all(len(adj[v]) == 3 for v in adj)
    return adj, part

def count_four_cycles(adj, side_zero):
    return sum(len(adj[u] & adj[v]) * (len(adj[u] & adj[v]) - 1) // 2
               for u, v in combinations(side_zero, 2))

def distance(adj, left, right):
    targets = set(right)
    queue = deque((v, 0) for v in left)
    seen = set(left)
    while queue:
        v, d = queue.popleft()
        if v in targets:
            return d
        for w in adj[v]:
            if w not in seen:
                seen.add(w)
                queue.append((w, d + 1))
    return None

def main():
    graph, part = build_graph()
    side_zero = [v for v in graph if part[v] == 0]
    q1 = {f"v{i}" for i in range(4)}
    q2 = {f"w{i}" for i in range(4)}
    assert len(graph) == 34
    assert count_four_cycles(graph, side_zero) == 2
    assert q1.isdisjoint(q2) and distance(graph, q1, q2) == 3
    exterior = {v: set(graph[v]) - (q1 | q2) for v in graph if v not in q1 | q2}
    assert len(exterior) == 26
    assert all(len(exterior[v]) == (2 if v.startswith(("t", "s")) else 3) for v in exterior)
    assert count_four_cycles(exterior, [v for v in exterior if part[v] == 0]) == 0
    weights = []
    for i in range(4):
        for j in range(4):
            pre = []
            for prefix, state in (("t", i), ("s", j)):
                terminals = [f"{prefix}{k}" for k in range(4)]
                expanded = terminals[(state + 2) % 4]
                pre.append({terminals[state], expanded} | exterior[expanded])
            removed = pre[0] | pre[1]
            residual = {v: exterior[v] - removed for v in exterior if v not in removed}
            weights.append(sum(WEIGHT[len(residual[v])] for v in residual))
    assert weights == [
        93,94,84,94,
        94,93,94,84,
        84,94,93,94,
        94,84,94,93,
    ], weights
    assert sum(w <= 88 for w in weights) == 4
    print("PASS: 34-vertex cubic bipartite graph with exactly two disjoint C4s")
    print("PASS: cycle distance 3; exterior C4-free")
    print("PASS: state table is [[93,94,84,94],[94,93,94,84],[84,94,93,94],[94,84,94,93]]")
    print("CONCLUSION: 12 of 16 arbitrary mixed-state pairs exceed the target weight 88")

if __name__ == "__main__":
    main()

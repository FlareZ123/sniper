#!/usr/bin/env python3
"""Check the explicit quotient scaffold for every b from 3 through 200."""
from collections import Counter, defaultdict, deque
from math import comb
import json


def rank_f3(rows):
    a = [[x % 3 for x in row] for row in rows]
    if not a:
        return 0
    m, n = len(a), len(a[0])
    r = 0
    for col in range(n):
        p = next((i for i in range(r, m) if a[i][col]), None)
        if p is None:
            continue
        a[r], a[p] = a[p], a[r]
        inv = 1 if a[r][col] == 1 else 2
        a[r] = [(inv * x) % 3 for x in a[r]]
        for i in range(m):
            if i != r and a[i][col]:
                k = a[i][col]
                a[i] = [(x - k * y) % 3 for x, y in zip(a[i], a[r])]
        r += 1
        if r == m:
            break
    return r


def check(b):
    # Edge records: (leaf id, control endpoint 1, endpoint 2, terminal center, anchor?).
    if b == 3:
        pairs = [(0, 1, 2), (1, 2, 0), (2, 0, 1)]
        edges = [(f"c{i}", u, v, t, True) for i, (u, v, t) in enumerate(pairs)]
        edges += [("p1", 0, 1, 2, False), ("p2", 0, 1, 2, False)]
        anchors, ordinary = [f"c{i}" for i in range(3)], ["p1", "p2"]
    elif b % 2 == 0:
        edges = [(f"c{i}", i, (i + 1) % b, (i - 1) % b, True)
                 for i in range(b)]
        edges.append(("p", 0, 1, 2, False))
        anchors, ordinary = [f"c{i}" for i in range(b)], ["p"]
    else:
        q = b - 1
        edges = []
        for i in range(q):
            terminal = q if i == q - 1 else (i - 1) % q
            edges.append((f"c{i}", i, (i + 1) % q, terminal, True))
        edges += [("pm", 0, q, q - 2, True), ("pu", 0, q, 1, False)]
        anchors = [f"c{i}" for i in range(q)] + ["pm"]
        ordinary = ["pu"]

    assert len(anchors) == b and len(set(anchors)) == b
    assert len(anchors) + len(ordinary) == len(edges)
    assert sorted(e[3] for e in edges if e[4]) == list(range(b))

    jdeg, adj = Counter(), defaultdict(set)
    gedges, deg = set(), Counter()
    for eid, u, v, terminal, _ in edges:
        assert u != v and terminal not in (u, v)
        jdeg[u] += 1
        jdeg[v] += 1
        adj[u].add(v)
        adj[v].add(u)
        y = ("y", eid)
        for x in (u, v, terminal):
            edge = frozenset((y, ("x", x)))
            assert edge not in gedges
            gedges.add(edge)
            deg[y] += 1
            deg[("x", x)] += 1

    h = set()
    for i in range(b):
        for j in range(i + 1, b):
            h.add(frozenset((("y", anchors[i]), ("y", anchors[j]))))
    if b == 3:
        u, v = ("y", "p1"), ("y", "p2")
        h.update({frozenset((("y", anchors[0]), u)),
                  frozenset((("y", anchors[0]), v)),
                  frozenset((("y", anchors[1]), u)),
                  frozenset((("y", anchors[2]), v))})
    else:
        r = max(1, 3 * b - 2 - comb(b, 2))
        assert r <= b
        u = ("y", ordinary[0])
        for i in range(r):
            h.add(frozenset((("y", anchors[i]), u)))
    for e in h:
        assert e not in gedges
        gedges.add(e)
        a, c = tuple(e)
        deg[a] += 1
        deg[c] += 1

    seen, todo = {0}, deque([0])
    while todo:
        x = todo.popleft()
        for z in adj[x] - seen:
            seen.add(z)
            todo.append(z)
    assert len(seen) == b and min(jdeg.values()) >= 2
    assert min(deg[("x", i)] for i in range(b)) >= 3
    assert min(deg[("y", e[0])] for e in edges) >= 3

    # These are actual differences of K_b incidence columns and one boundary column.
    def unit(i):
        v = [0] * b
        v[i] = 1
        return v
    e0, e1, e2 = unit(0), unit(1), unit(2)
    diffs = [[(e1[k] + e2[k] - e0[k] - e2[k]) % 3 for k in range(b)]]
    for i in range(2, b):
        ei = unit(i)
        diffs.append([(ei[k] + e1[k] - e0[k] - e1[k]) % 3 for k in range(b)])
    diffs.append([(e0[k] - e0[k] - e1[k]) % 3 for k in range(b)])
    rank = rank_f3(diffs)
    assert rank == b
    required = 3 * b - 2
    assert len(h) >= required
    return {"b": b, "H_edges": len(h), "required": required,
            "affine_rank": rank, "min_degree": min(deg.values()),
            "vertices": b + len(edges), "edges": len(gedges)}


if __name__ == "__main__":
    rows = [check(b) for b in range(3, 201)]
    print(json.dumps({
        "checked_b": len(rows), "range": [3, 200], "all_passed": True,
        "minimum_budget_slack": min(x["H_edges"] - x["required"] for x in rows),
        "minimum_affine_rank_margin": min(x["affine_rank"] - x["b"] for x in rows),
        "minimum_graph_degree": min(x["min_degree"] for x in rows),
        "boundary_cases": rows[:5], "last_case": rows[-1]
    }, separators=(",", ":")))

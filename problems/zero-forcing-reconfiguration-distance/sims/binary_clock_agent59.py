#!/usr/bin/env python3
"""Independent exact finite diagnostics for the binary certificate clock."""
from collections import deque

X = ("0", "1", "C", "G", "T")
Y = (0, 1)


def same(x, y):
    return x == "T" or y == int(x in ("1", "G"))


def prev(p, x):
    return x in ("0", "1") or (x in ("C", "G") and p == "C") or (x == "T" and p == "G")


def states(d):
    def walk(s):
        if len(s) == 2*d:
            yield s
            return
        for x in X:
            if s and not prev(s[-2], x):
                continue
            for y in Y:
                if same(x, y):
                    yield from walk(s + (x, y))
    return set(walk(()))


def physical(s):
    return s[1::2]


def is_legal(a, b):
    changed = [i for i in range(len(a)) if a[i] != b[i]]
    if not changed:
        return True
    if len(changed) != 1:
        return False
    i = changed[0]
    return i == 0 or (a[i-1] == 1 and not any(a[:i-1]))


def neighbors(s, universe):
    for i, old in enumerate(s):
        for new in X if i % 2 == 0 else Y:
            if new != old:
                t = s[:i] + (new,) + s[i+1:]
                if t in universe:
                    yield t


def incompat_degree(d):
    verts = [(i, v) for i in range(2*d) for v in (X if i % 2 == 0 else Y)]
    deg = dict.fromkeys(verts, 0)
    for i, v in verts:
        for j, w in verts:
            if i == j:
                bad = v != w
            elif i % 2 == 0 and j == i+1:
                bad = not same(v, w)
            elif i % 2 == 1 and j == i-1:
                bad = not same(w, v)
            elif i % 2 == j % 2 == 0 and j == i+2:
                bad = not prev(v, w)
            elif i % 2 == j % 2 == 0 and j == i-2:
                bad = not prev(w, v)
            else:
                bad = False
            deg[i,v] += bad
    for v in X:
        if v != "G":
            deg[2*d-2,v] += 1
    return max(5, *deg.values())


def check(d):
    universe = states(d)
    start = ("0", 0)*d
    end = ("0", 0)*(d-1) + ("1", 1)
    goals = {s for s in universe if s[-2] == "G"}
    assert len(goals) == 1
    assert all(physical(s) == (0,)*(d-1)+(1,) for s in goals)
    q = deque([start]); dist = {start: 0}; edges = 0
    physical_edges = set()
    while q:
        s = q.popleft()
        for t in neighbors(s, universe):
            edges += 1
            a, b = physical(s), physical(t)
            assert is_legal(a,b), (s,t)
            if a != b:
                physical_edges.add(tuple(sorted((a,b))))
            if t not in dist:
                dist[t] = dist[s]+1
                q.append(t)
    assert len(dist) == len(universe)
    assert len(physical_edges) == 2**d-1
    assert dist[end] == 4*2**d-2*d-3
    assert min(dist[s] for s in goals) == 4*2**d-d-4
    deg = incompat_degree(d)
    assert deg <= 11
    print(d, len(universe), edges//2, dist[end], min(dist[s] for s in goals), deg)


if __name__ == "__main__":
    print("d states edges plain_distance gate_distance max_degree_with_lock")
    for d in range(1, 10):
        check(d)

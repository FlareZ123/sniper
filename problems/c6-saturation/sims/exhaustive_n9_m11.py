#!/usr/bin/env python3
"""Exhaustive certificate: no C6-saturated simple graph on 9 vertices has <=11 edges.

Uses the 47 unlabeled trees of order 9, generated from canonical rooted-tree
shapes by their one- or two-center decomposition. Every connected graph with
9 vertices and at most 11 edges is a spanning tree plus 0, 1, 2, or 3 chords.
"""
from itertools import combinations
from hashlib import sha256

# A rooted tree shape is the sorted tuple of its rooted child shapes.
rooted = {1: {()}}

def height(t):
    return 0 if not t else 1 + max(height(c) for c in t)

def child_multisets(target):
    items = sorted((s, t) for s, ts in rooted.items() if s < target for t in ts)
    out = []
    def rec(start, left, chosen):
        if left == 0:
            out.append(tuple(chosen))
            return
        for i in range(start, len(items)):
            sz, t = items[i]
            if sz <= left:
                rec(i, left - sz, chosen + [t])
    rec(0, target - 1, [])
    return out

for n in range(2, 10):
    rooted[n] = set(child_multisets(n))

# For diameter 2r the center is a vertex with at least two branches of
# height r-1. For diameter 2r-1 the central edge joins two rooted halves,
# each of height exactly r-1.
shapes = set()
for r in range(1, 5):
    for t in rooted[9]:
        if height(t) == r and sum(height(c) == r - 1 for c in t) >= 2:
            shapes.add((0, r, t))
    for i in range(1, 9):
        j = 9 - i
        for a in rooted[i]:
            if height(a) != r - 1:
                continue
            for b in rooted[j]:
                if height(b) != r - 1:
                    continue
                aa, bb = sorted((a, b), key=repr)
                shapes.add((1, r, aa, bb))
assert len(shapes) == 47, len(shapes)

def add_rooted(t, edges, next_id):
    root = next_id
    next_id += 1
    for child in t:
        v, next_id = add_rooted(child, edges, next_id)
        edges.append((root, v))
    return root, next_id

def realize(shape):
    edges = []
    k = 0
    if shape[0] == 0:
        _, _, t = shape
        _, k = add_rooted(t, edges, k)
    else:
        _, _, a, b = shape
        u, k = add_rooted(a, edges, k)
        v, k = add_rooted(b, edges, k)
        edges.append((u, v))
    assert k == 9 and len(edges) == 8
    return edges

def has_c6(adj):
    # Every simple 6-cycle is visited from its least-labelled vertex.
    for s in range(9):
        def dfs(path):
            if len(path) == 6:
                return path[-1] in adj[s]
            for w in adj[path[-1]]:
                if w > s and w not in path and dfs(path + [w]):
                    return True
            return False
        if dfs([s]):
            return True
    return False

def has_simple_5_path(adj, u, target):
    def dfs(path):
        if len(path) == 6:
            return path[-1] == target
        for w in adj[path[-1]]:
            if w not in path and dfs(path + [w]):
                return True
        return False
    return dfs([u])

def saturated(adj):
    if has_c6(adj):
        return False, ("contains-C6",)
    for u, v in combinations(range(9), 2):
        if v not in adj[u] and not has_simple_5_path(adj, u, v):
            return False, ("missing-5path", u, v)
    return True, None

counts = {c: {"graphs": 0, "c6_free": 0, "sat": 0} for c in range(4)}
fail_hash = sha256()
examples = []

for shape in sorted(shapes, key=repr):
    base = realize(shape)
    base_set = {tuple(sorted(e)) for e in base}
    possible_chords = [e for e in combinations(range(9), 2) if e not in base_set]
    for c in range(4):
        for chords in combinations(possible_chords, c):
            edges = base + list(chords)
            adj = [set() for _ in range(9)]
            for u, v in edges:
                adj[u].add(v)
                adj[v].add(u)
            counts[c]["graphs"] += 1
            ok, why = saturated(adj)
            if not has_c6(adj):
                counts[c]["c6_free"] += 1
            if ok:
                counts[c]["sat"] += 1
                examples.append((shape, chords))
            else:
                fail_hash.update((str((shape, chords, why)) + "\n").encode())

print("unlabeled_trees", len(shapes))
print("counts", counts)
print("saturated_examples", examples[:3])
print("failure_ledger_sha256", fail_hash.hexdigest())
assert sum(v["graphs"] for v in counts.values()) == 173101
assert sum(v["sat"] for v in counts.values()) == 0

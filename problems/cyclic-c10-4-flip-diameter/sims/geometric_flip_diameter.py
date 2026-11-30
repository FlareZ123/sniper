#!/usr/bin/env python3
"""Exact geometric flip graph of C(n,4), using maximal simplices and circuits."""
from collections import Counter, deque
from itertools import combinations
from math import prod, comb
import argparse

def solve(n, export=None):
    assert n >= 6
    simplices = list(combinations(range(n), 5))
    bit = {s: 1 << i for i, s in enumerate(simplices)}
    # A supporting hyperplane restricts to a polynomial with four roots.
    facets = []
    for f in combinations(range(n), 4):
        signs = {prod(t - a for a in f) > 0 for t in range(n) if t not in f}
        if len(signs) == 1:
            facets.append(f)
    seed = sum(bit[(0,) + f] for f in facets if 0 not in f)
    assert seed.bit_count() == comb(n-3, 2)
    # Six vertices form a circuit; sides omit alternate vertices.
    moves = []
    for c in combinations(range(n), 6):
        sides = [sum(bit[c[:j]+c[j+1:]] for j in range(p, 6, 2)) for p in (0, 1)]
        moves.extend([(sides[0], sides[1]), (sides[1], sides[0])])
    states = [seed]
    ids = {seed: 0}
    adj = []
    for s in states:
        neighbors = []
        for old, new in moves:
            if s & old == old:
                assert not s & new
                t = s ^ old ^ new
                if t not in ids:
                    ids[t] = len(states)
                    states.append(t)
                neighbors.append(ids[t])
        assert len(neighbors) == len(set(neighbors))
        adj.append(neighbors)
    assert all(u in adj[v] for u, a in enumerate(adj) for v in a)
    print(f'n={n} vertices={len(states)} edges={sum(map(len,adj))//2}', flush=True)
    print('degree histogram', sorted(Counter(map(len, adj)).items()), flush=True)
    # Dihedral permutations preserve circuits and facets. Use full BFS
    # from one source per orbit, not BFS on the quotient graph.
    permutations = []
    for sign in (1, -1):
        for shift in range(n):
            permutations.append([bit[tuple(sorted((sign*x+shift)%n for x in s))] for s in simplices])
    unseen = set(range(len(states)))
    hist = Counter()
    best = -1
    witness = None
    reps = 0
    if export:
        roots = []
    while unseen:
        root = min(unseen)
        s = states[root]
        indices = []
        while s:
            b = s & -s
            indices.append(b.bit_length()-1)
            s ^= b
        orbit = {ids[sum(p[i] for i in indices)] for p in permutations}
        assert orbit <= unseen
        unseen -= orbit
        reps += 1
        if export:
            roots.append((root,len(orbit)))
            continue
        dist = [-1]*len(states)
        dist[root] = 0
        q = deque([root])
        while q:
            u = q.popleft()
            for v in adj[u]:
                if dist[v] < 0:
                    dist[v] = dist[u]+1
                    q.append(v)
        assert min(dist) == 0
        ecc = max(dist)
        hist[ecc] += len(orbit)
        if ecc > best:
            best = ecc
            witness = root, dist.index(ecc)
    if export:
        with open(export, "w") as f:
            print(len(states), len(roots), file=f)
            for a in adj: print(len(a), *a, file=f)
            for root, size in roots: print(root, size, file=f)
        with open(export+".states", "w") as f:
            for s in states: print(s, file=f)
        print("source orbits", len(roots), flush=True)
        return
    assert sum(hist.values()) == len(states)
    print('source orbits', reps)
    print('eccentricity histogram', sorted(hist.items()))
    print('diameter', best)
    for w in witness:
        print('witness maximal simplices', [s for i, s in enumerate(simplices) if states[w] >> i & 1])

if __name__ == '__main__':
    p = argparse.ArgumentParser()
    p.add_argument('n', type=int, nargs='?', default=10)
    p.add_argument("--export")
    a = p.parse_args()
    solve(a.n, a.export)

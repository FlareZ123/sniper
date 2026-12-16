#!/usr/bin/env python3
"""Finite diagnostics for the marked-port absorption/planarity transfer.
The manuscript's proof is independent of enumeration.
"""
from itertools import combinations
import random


def independent_number(adj, mask):
    if not mask:
        return 0
    v = (mask & -mask).bit_length() - 1
    rest = mask ^ (1 << v)
    return max(independent_number(adj, rest), 1 + independent_number(adj, rest & ~adj[v]))


def conflict_from_edges(n, edges):
    g = [0] * n
    for u, v in edges:
        g[u] |= 1 << v
        g[v] |= 1 << u
    h = g.copy()
    for i in range(n):
        b = g[i]
        while b:
            p = b & -b
            b ^= p
            h[i] |= g[p.bit_length() - 1]
        h[i] &= ~(1 << i)
    return h


def wagner():
    """All O/S labelings consistent with the girth-seven square condition."""
    es = [(i, (i + 1) % 8) for i in range(8)] + [(i, i + 4) for i in range(4)]
    squares = [{i, i + 4, 8 + i, 8 + ((i + 1) % 4)} for i in range(4)]
    counts = [0, 0]
    for m in range(1 << 12):
        if any(sum((m >> j) & 1 for j in c) > 1 for c in squares):
            continue
        counts[0] += 1
        g = []
        n = 8
        for j, (u, v) in enumerate(es):
            if (m >> j) & 1:
                g.append((u, v))
            else:
                g.extend([(u, n), (n, v)])
                n += 1
        h = conflict_from_edges(n, g)
        witness = [i for i in range(8) if all(not ((h[a] >> b) & 1) for a,b in combinations([i, (i + 2) % 8, (i + 5) % 8], 2))]
        assert witness and independent_number(h, 255) == 3
        # All four diametrical pairs are coverable by their edge or midpoint.
        assert all((h[i] >> (i+4)) & 1 for i in range(4))
        counts[1] += 1
    return counts


def abstract_absorption(seed=1796204877, trials=12000):
    """Check the purely combinatorial lemma on arbitrary conflict graphs.
    Cross-component edges are permitted only between two near vertices;
    each near vertex is assigned a boundary port with which it conflicts.
    No planarity, metric, clique, or degree conditions are imposed.
    """
    rng = random.Random(seed)
    eligible = 0
    for _ in range(trials):
        s = rng.randrange(1, 4)
        m = rng.randrange(2, 5)
        n = s
        adj = [0] * s
        ts, fs, ns = [], [], []
        for i in range(m):
            t = rng.randrange(1, 5)
            ids = list(range(n, n+t))
            n += t
            adj.extend([0] * t)
            ts.append(sum(1 << x for x in ids))
            far = 0
            near = [0] * s
            for x in ids:
                flags = rng.randrange(1 << s)
                if not flags:
                    far |= 1 << x
                for j in range(s):
                    if (flags >> j) & 1:
                        near[j] |= 1 << x
                        adj[x] |= 1 << j
                        adj[j] |= 1 << x
                    elif rng.random() < 0.45:
                        adj[x] |= 1 << j
                        adj[j] |= 1 << x
            fs.append(far)
            ns.append(near)
            for x,y in combinations(ids,2):
                if rng.random() < 0.6:
                    adj[x] |= 1 << y
                    adj[y] |= 1 << x
        for x,y in combinations(range(s,n),2):
            i = next(i for i,t in enumerate(ts) if (t >> x) & 1)
            j = next(j for j,t in enumerate(ts) if (t >> y) & 1)
            if i != j and not ((fs[i] >> x) & 1) and not ((fs[j] >> y) & 1) and rng.random() < .4:
                adj[x] |= 1 << y
                adj[y] |= 1 << x
        for x,y in combinations(range(s),2):
            if rng.random() < .4:
                adj[x] |= 1 << y
                adj[y] |= 1 << x
        q = [independent_number(adj,f) for f in fs]
        if not all(q) or any(independent_number(adj,t) != p for t,p in zip(ts,q)):
            continue
        if independent_number(adj,(1 << n)-1) != sum(q):
            continue
        eligible += 1
        for j in range(s):
            blocker_sides = [i for i,f in enumerate(fs) if independent_number(adj,f | (1 << j)) == q[i]]
            assert blocker_sides
            augmented = [fs[i] | ns[i][j] for i in range(m)]
            augmented[blocker_sides[0]] |= 1 << j
            assert all(independent_number(adj,t) == p for t,p in zip(augmented,q))
            # Unabsorbed port centers cover every omitted near vertex by its tag.
            covered = 0
            for t in augmented:
                covered |= t
            for l in range(s):
                if l != j:
                    covered |= 1 << l
                    for i in range(m):
                        covered |= ns[i][l]
            assert covered == (1 << n)-1
    return trials, eligible


if __name__ == '__main__':
    print('Wagner O/S labelings consistent with 4-cycle condition:', wagner())
    print('Abstract absorption (trials, tight cases):', abstract_absorption())

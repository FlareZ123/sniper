#!/usr/bin/env python3
"""Exact finite test for McNamara--Steingrimsson Question 9.1.

Use: python3 balanced_diminution.py 5 6 0 71
The interval connectivity equivalence used below is proved in README.md.
No external packages; Python 3.10+.
"""
import itertools
import sys
from functools import lru_cache

@lru_cache(maxsize=500000)
def standard(t):
    return tuple(1 + sum(y < x for y in t) for x in t)

@lru_cache(maxsize=300000)
def patterns(t, k):
    return frozenset(standard(tuple(t[i] for i in ix))
                     for ix in itertools.combinations(range(len(t)), k))

@lru_cache(maxsize=200000)
def blocks(t):
    cuts = [0]
    maximum = 0
    for i, x in enumerate(t[:-1]):
        maximum = max(maximum, x)
        if maximum == i + 1:
            cuts.append(i + 1)
    cuts.append(len(t))
    return tuple(standard(t[a:b]) for a, b in zip(cuts, cuts[1:]))

def direct(parts):
    out, offset = [], 0
    for b in parts:
        out.extend(x + offset for x in b)
        offset += len(b)
    return tuple(out)

def disconnected(bottom, top, layers=None):
    n, m = len(top), len(bottom)
    if layers is None:
        layers = {k: patterns(top,k) for k in (m,m+1,n-1)}
    atoms = [a for a in layers[m+1] if bottom in patterns(a,m)]
    if len(atoms) < 2:
        return False
    coatoms = [c for c in layers[n-1] if bottom in patterns(c,m)]
    if len(coatoms) < 2:
        return False
    adj = [[j for j,c in enumerate(coatoms) if a in patterns(c,m+1)]
           for a in atoms]
    visited_atoms, visited_coatoms, todo = {0}, set(), [0]
    while todo:
        i = todo.pop()
        for j in adj[i]:
            if j not in visited_coatoms:
                visited_coatoms.add(j)
                for k, row in enumerate(adj):
                    if k not in visited_atoms and j in row:
                        visited_atoms.add(k)
                        todo.append(k)
    return len(visited_atoms) != len(atoms) or len(visited_coatoms) != len(coatoms)

def occurrence_graph_disconnected(masks, full):
    """Necessary filter: disconnected interval implies disconnected occurrence graph.

    A pair of embeddings with union smaller than the top jointly lies in a
    coatom. The converse is not assumed; the exact atom/coatom test follows.
    """
    if len(masks) < 2:
        return False
    seen, todo = {0}, [0]
    while todo:
        i = todo.pop()
        for j, mask in enumerate(masks):
            if j not in seen and (masks[i] | mask) != full:
                seen.add(j)
                todo.append(j)
    return len(seen) != len(masks)

def counterexample(top):
    n, top_blocks = len(top), blocks(top)
    full = (1 << n) - 1
    # The sharp decomposable-endpoint bound forbids disconnection if
    # n >= 2*m, and the original question assumes rank >= 3.
    for m in range(max(2, (n + 2) // 2), n - 2):
        groups = {}
        for indices in itertools.combinations(range(n), m):
            bottom = standard(tuple(top[i] for i in indices))
            mask = sum(1 << i for i in indices)
            groups.setdefault(bottom, []).append(mask)
        layers = None
        for bottom, masks in groups.items():
            bottom_blocks = blocks(bottom)
            if (len(bottom_blocks) < 2 or
                    not occurrence_graph_disconnected(masks, full)):
                continue
            if layers is None:
                layers = {k:patterns(top,k) for k in (m,m+1,n-1)}
            # This full test is essential: the occurrence graph is only a
            # one-sided connectivity certificate, not a proven equivalence.
            if not disconnected(bottom, top, layers):
                continue
            left = (bottom_blocks[0] == top_blocks[0] and
                    disconnected(direct(bottom_blocks[1:]),
                                 direct(top_blocks[1:])))
            right = (bottom_blocks[-1] == top_blocks[-1] and
                     disconnected(direct(bottom_blocks[:-1]),
                                  direct(top_blocks[:-1])))
            if not (left or right):
                return bottom, top
    return None

def indecomp(n):
    return [p for p in itertools.permutations(range(1,n+1))
            if len(blocks(p)) == 1]

def main():
    a,b,start,end = map(int,sys.argv[1:5])
    first,second = indecomp(a), indecomp(b)
    assert 0 <= start <= end <= len(first)
    checked = 0
    for u in first[start:end]:
        for v in second:
            top = direct((u,v))
            bad = counterexample(top)
            checked += 1
            if bad is not None:
                print("COUNTEREXAMPLE",bad,flush=True)
                return 1
        # Cache clearing affects performance only, never logical results.
        patterns.cache_clear()
        standard.cache_clear()
        blocks.cache_clear()
    print("PASS",a,b,start,end,checked,flush=True)
    return 0

if __name__ == "__main__":
    sys.exit(main())

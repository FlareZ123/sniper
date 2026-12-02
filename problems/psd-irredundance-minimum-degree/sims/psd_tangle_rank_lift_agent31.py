#!/usr/bin/env python3
"""Exact seven-vertex sharp tangle-rank witness; no external dependencies."""
from itertools import combinations

V = frozenset(range(7))
E = {tuple(map(int, e)) for e in "01 02 05 06 12 23 34 45 46 56".split()}
N = {v: {w for w in V if tuple(sorted((v, w))) in E} for v in V}
S = frozenset((1, 3, 4))
F = frozenset((0, 1, 2, 3, 4))
MODEL = tuple(map(frozenset, ((0, 1, 2, 3), (4,), (5,), (6,))))

def subsets(xs):
    xs = sorted(xs)
    for k in range(len(xs)+1):
        for s in combinations(xs, k):
            yield frozenset(s)

def components(xs):
    rem = set(xs)
    while rem:
        todo = [rem.pop()]
        c = set(todo)
        while todo:
            u = todo.pop()
            new = N[u] & rem
            rem -= new
            c |= new
            todo.extend(new)
        yield frozenset(c)

def closure(X):
    b = set(X)
    while True:
        targets = set()
        for c in components(V-b):
            for u in b:
                z = N[u] & c
                if len(z) == 1:
                    targets |= z
        if not targets:
            return frozenset(b)
        b |= targets

def ir(X):
    return all(x not in closure(X-{x}) for x in X)

def main():
    allX = list(subsets(V))
    assert closure(S-{1}) == {2,3,4}
    assert closure(S-{3}) == {1,4}
    assert closure(S-{4}) == {1,3}
    assert closure(S) == F
    assert ir(S) and all(not ir(S|{x}) for x in V-S)
    assert all(1 in closure((S-{1})|{x}) for x in V-F)
    assert set.union(*(set(a) for a in MODEL)) == V
    for a in MODEL:
        assert len(list(components(a))) == 1
    for a,b in combinations(MODEL,2):
        assert any(N[u] & b for u in a)

    # Every vertex separation of order <3, orient using untouched minor branches.
    sep = []
    for z in allX:
        if len(z) > 2:
            continue
        comps = list(components(V-z))
        untouched = [a for a in MODEL if not a & z]
        q, = [c for c in comps if all(a <= c for a in untouched)]
        for cs in subsets(range(len(comps))):
            a = z.union(*(comps[i] for i in cs))
            if q <= a:
                continue
            assert len([b for b in MODEL if a & b]) <= len(z)
            sep.append((a, len(z)))
    def rank(x):
        return min([j for a,j in sep if x <= a]+[3])
    assert rank(V) == 3 and rank(S) == rank(F) == 2
    assert all(rank(F|{x}) == 3 for x in V-F)
    # Explicitly verify rank preservation and tangle matroid axioms on every set.
    assert all(rank(x) == rank(closure(x)) for x in allX)
    assert all(rank(x|y)+rank(x&y) <= rank(x)+rank(y)
               for x in allX for y in allX)
    assert all(closure(x) <= F for x in subsets(F))
    # For every rank-0/1 flat, independently test the universal lift.
    lifts = 0
    for f in allX:
        if rank(f) >= 2 or any(rank(f|{x}) == rank(f) for x in V-f):
            continue
        safe = [x for x in V-f if all(closure(t|{x}) & f == closure(t)
                                     for t in subsets(f))]
        assert safe
        lifts += 1
    print("PASS:", len(allX), "closures/rank checks;", len(sep),
          "oriented vertex separations;", lifts, "low-rank flat lifts;",
          "maximal S =", sorted(S), "rank", rank(S), "flat", sorted(F))

if __name__ == "__main__":
    main()

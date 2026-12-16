#!/usr/bin/env python3
"""Exact classification of the residual two-branch critical core.

r=0, parent triples a=1,b=2,c=3.  r,c have three cubic-core
neighbours.  a,b are the two neighbours of a distinguished degree-2
vertex w.  All remaining cubic vertices have two core neighbours.
After removing r, the core is an a--b path and disjoint cycles.  Each
remaining degree-2 vertex subdivides a matching pair of the other
core-degree-2 vertices.  Cranston--Rabern's 46/17 bound gives t<=12.
This program enumerates that entire finite class up to relabelling,
not all subcubic graphs.  All arithmetic and search are exact.
"""
from collections import Counter


def partitions(n, least=3):
    if n == 0:
        yield ()
    for i in range(least, n+1):
        for p in partitions(n-i, i):
            yield (i,) + p


def matchings(xs):
    if not xs:
        yield ()
        return
    x, *rest = xs
    for i, y in enumerate(rest):
        for m in matchings(rest[:i] + rest[i+1:]):
            yield ((x, y),) + m


def cores(t):
    for k in range(t-2):  # k internal vertices on the a--b path
        for lens in partitions(t-3-k):
            path = [1] + list(range(3, 3+k)) + [2]
            cycles = []
            st = 3+k
            for length in lens:
                cycles.append(list(range(st, st+length)))
                st += length
            assert st == t
            for c in range(3, t):  # every possible position of special c
                def rename(x):
                    return c if x == 3 else 3 if x == c else x
                es = [(0,1), (0,2), (0,3)]
                es.extend(tuple(sorted((rename(x), rename(y))))
                          for x, y in zip(path, path[1:]))
                es.extend(tuple(sorted((rename(x), rename(y))))
                          for cy in cycles for x, y in zip(cy, cy[1:]+cy[:1]))
                assert len(es) == len(set(es)) == t+1
                degrees = Counter(v for e in es for v in e)
                assert all(degrees[v] == (3 if v in (0,3) else 2) for v in range(t))
                yield tuple(sorted(es))


def color_exists(edges, n):
    """Exhaustive proper 3-edge-colouring; fix first edge's colour by S3."""
    if not edges:
        return True
    masks = [0]*n
    u, v = edges[0]
    masks[u] = masks[v] = 2  # colour 1, bit 1
    rem = list(edges[1:])
    def search(k):
        if k == len(rem):
            return True
        best, available, size = k, 0, 4
        for j in range(k, len(rem)):
            u, v = rem[j]
            opts = 14 & ~(masks[u] | masks[v])
            ct = opts.bit_count()
            if ct < size:
                best, available, size = j, opts, ct
                if size <= 1:
                    break
        if not size:
            return False
        rem[k], rem[best] = rem[best], rem[k]
        u, v = rem[k]
        while available:
            b = available & -available
            available ^= b
            masks[u] |= b
            masks[v] |= b
            if search(k+1):
                return True
            masks[u] ^= b
            masks[v] ^= b
        rem[k], rem[best] = rem[best], rem[k]
        return False
    return search(0)


def classify(t):
    counts = Counter()
    for core in sorted(set(cores(t))):
        for pairs in matchings(list(range(4,t))):
            # degree-2 vertex t is w, remaining ones subdivide matched pairs.
            edges = core + ((1,t),(2,t)) + tuple(
                e for j,(u,v) in enumerate(pairs,t+1) for e in ((u,j),(v,j)))
            n = t+1+len(pairs)
            assert len(edges) == len(set(tuple(sorted(e)) for e in edges))
            counts['all'] += 1
            if color_exists(edges,n):
                counts['class1'] += 1
                continue
            counts['class2'] += 1
            # Stronger than a minimality search: a non-w midpoint edge
            # can always be deleted while remaining class 2, unless t=4.
            if any(not color_exists(edges[:i]+edges[i+1:],n)
                   for i in range(len(core)+2,len(edges))):
                counts['noncritical'] += 1
            else:
                assert t == 4, (t,edges)
                assert all(color_exists(edges[:i]+edges[i+1:],n)
                           for i in range(len(edges)))
                counts['critical'] += 1
    return tuple(counts[k] for k in ('all','class1','class2','noncritical','critical'))


if __name__ == '__main__':
    expected = {4:(1,0,1,0,1),6:(4,4,0,0,0),8:(60,57,3,3,0),
                10:(810,780,30,30,0),12:(13650,13331,319,319,0)}
    for t, want in expected.items():
        got = classify(t)
        print(t, *got)
        assert got == want, (t,got,want)

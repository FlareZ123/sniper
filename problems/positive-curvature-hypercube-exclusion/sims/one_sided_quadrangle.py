#!/usr/bin/env python3
"""Exact small-pattern certificate for the one-sided incidence theorem.

No network or third-party packages.  Enumerate all six-edge, leafless simple
supports, all perfect pairings into disjoint-endpoint edges, and check the
unit integer determinant witness for every non-quadrangle pairing orbit.
"""
from itertools import combinations, permutations
from collections import Counter

GRAPHS = {
    'K4': ((0,1),(0,2),(0,3),(1,2),(1,3),(2,3)),
    'K23': ((0,2),(0,3),(0,4),(1,2),(1,3),(1,4)),
    'compP5': ((0,2),(0,3),(0,4),(1,3),(1,4),(2,4)),
    'bowtie': ((0,1),(0,2),(1,2),(0,3),(0,4),(3,4)),
    'C6': ((0,1),(1,2),(2,3),(3,4),(4,5),(0,5)),
    'twoC3': ((0,1),(1,2),(0,2),(3,4),(4,5),(3,5)),
}
# Vector label j means (j&1, (j>>1)&1, (j>>2)&1).
WITNESSES = {
    'K4': [('05,14,23', (1,2,4,7), 2)],
    'K23': [('04,15,23', (1,2,3,4,4), 1)],
    'compP5': [('04,15,23', (1,2,2,4,5), -1)],
    'bowtie': [],
    'C6': [('02,14,35', (1,2,1,4,2,4), -1),
           ('03,14,25', (1,2,3,4,5,6), 1)],
    'twoC3': [('03,14,25', (1,2,4,2,4,1), 1)],
}


def cross(a, b):
    return (a[1]*b[2]-a[2]*b[1], a[2]*b[0]-a[0]*b[2],
            a[0]*b[1]-a[1]*b[0])


def det(a,b,c):
    return sum(x*y for x,y in zip(a,cross(b,c)))


def vec(j):
    return tuple((j >> k) & 1 for k in range(3))


def key(e):
    return tuple(sorted(e))


def pairings(edges, remaining=tuple(range(6))):
    if not remaining:
        yield ()
        return
    a, *rest = remaining
    for b in rest:
        if set(edges[a]).isdisjoint(edges[b]):
            for tail in pairings(edges, tuple(i for i in rest if i != b)):
                yield ((a,b),)+tail


def pkey(p):
    return ','.join(''.join(map(str, ab)) for ab in sorted(key(ab) for ab in p))


def parse(s):
    return tuple(tuple(map(int,t)) for t in s.split(','))


def edge_permutations(edges):
    n = 1+max(max(e) for e in edges)
    idx = {key(e):i for i,e in enumerate(edges)}
    for p in permutations(range(n)):
        image = tuple(key((p[u],p[v])) for u,v in edges)
        if all(e in idx for e in image):
            yield tuple(idx[e] for e in image)


def labeled_support_check():
    # Precompute all labeled relabelings of the six prototypes, then compare
    # with direct six-edge enumeration.  No graph-isomorphism library needed.
    support = {}
    for name, edges in GRAPHS.items():
        n = 1+max(max(e) for e in edges)
        for p in permutations(range(n)):
            code = (n, tuple(sorted(key((p[u],p[v])) for u,v in edges)))
            assert code not in support or support[code] == name
            support[code] = name
    counts = Counter()
    for n in range(4,7):
        for edges in combinations(combinations(range(n),2),6):
            deg = Counter(v for e in edges for v in e)
            if any(deg[v] < 2 for v in range(n)):
                continue
            code = (n,edges)
            assert code in support, code
            counts[support[code]] += 1
    assert sum(counts.values()) == len(support)
    return counts


def main():
    counts = labeled_support_check()
    total_pairings = total_orbits = 0
    for name, edges in GRAPHS.items():
        allp = {pkey(p) for p in pairings(edges)}
        auto = tuple(edge_permutations(edges))
        cover = set()
        for s, assignment, expected in WITNESSES[name]:
            p = parse(s)
            assert pkey(p) in allp
            orbit = {pkey(tuple(tuple(a[i] for i in pair) for pair in p))
                     for a in auto}
            assert not (orbit & cover)
            cover |= orbit
            lines = [cross(vec(assignment[u]),vec(assignment[v])) for u,v in edges]
            d = det(*(cross(lines[a],lines[b]) for a,b in p))
            assert d == expected, (name,s,d,expected)
            assert abs(d) == (2 if name == 'K4' else 1)
        assert cover == allp, (name, allp-cover)
        total_pairings += len(allp)
        total_orbits += len(WITNESSES[name])
        print(name, 'labeled supports', counts[name], 'pairings',len(allp),
              'orbits',len(WITNESSES[name]),'determinants',
              [w[2] for w in WITNESSES[name]])
    print('PASS:', sum(counts.values()), 'labeled supports;',total_pairings,
          'prototype pairings;',total_orbits,'orbits; 5 unit witnesses + quadrangle')


if __name__ == '__main__':
    main()

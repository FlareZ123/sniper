#!/usr/bin/env python3
"""Exact signed-chord checks for the low-rank-order counting lemma.

Enumerates every perfect matching on 2p ordered endpoints and every twist
assignment for p<=max_p. Verifies both directions of the prefix boundary
correspondence by basis/count and compares rank with #boundary components.
The map-count upper bound is analytic; this is a finite diagnostic.
"""
from collections import Counter
from math import factorial
from sys import argv


def matchings(points):
    if not points:
        yield ()
        return
    a, *rest = points
    for i, b in enumerate(rest):
        for suffix in matchings(rest[:i] + rest[i+1:]):
            yield ((a, b),) + suffix


def rank(rows):
    basis = {}
    for row in rows:
        while row:
            j = row.bit_length() - 1
            if j in basis:
                row ^= basis[j]
            else:
                basis[j] = row
                break
    return len(basis)


def crossing_rows(pairs):
    p = len(pairs)
    rows = [0] * p
    for i, (a, b) in enumerate(pairs):
        for j, (c, d) in enumerate(pairs):
            if (a < c < b < d) or (c < a < d < b):
                rows[i] |= 1 << j
    return rows


def signed_boundaries(pairs, twist):
    # Gap i is immediately before endpoint i, cyclically. Untwisted band:
    # before(a)~after(b), after(a)~before(b). Twisted: before~before, after~after.
    p = len(pairs)
    if not p:
        return (0,), 1
    parent = list(range(2*p))
    def find(a):
        while parent[a] != a:
            parent[a] = parent[parent[a]]
            a = parent[a]
        return a
    def join(a,b):
        parent[find(a)] = find(b)
    for i,(a,b) in enumerate(pairs):
        aa,bb=(a+1)%(2*p),(b+1)%(2*p)
        if twist >> i & 1:
            join(a,b); join(aa,bb)
        else:
            join(a,bb); join(aa,b)
    labels = tuple(find(a) for a in range(2*p))
    return labels,len(set(labels))


def check(pairs, rows, twist):
    p=len(pairs)
    srows=[a ^ (((twist>>i)&1)<<i) for i,a in enumerate(rows)]
    labels,b=signed_boundaries(pairs,twist)
    r=rank(srows)
    assert r == p+1-b
    # The boundary incidence vectors span the whole radical, so checking
    # membership for every boundary basis vector is stronger than counts alone.
    bd=[]
    for v in set(labels):
        x=0
        for i,(a,c) in enumerate(pairs):
            aa,cc=(a+1)%(2*p),(c+1)%(2*p)
            ia=(labels[a]==v) ^ (labels[aa]==v)
            ic=(labels[c]==v) ^ (labels[cc]==v)
            assert ia == ic
            x |= ia << i
        assert all((row&x).bit_count()%2==0 for row in srows)
        bd.append(x)
    assert rank(bd)==b-1
    return r


def main(max_p):
    total=0
    for p in range(max_p+1):
        counts=Counter()
        for pairs in matchings(list(range(2*p))):
            rows=crossing_rows(pairs)
            for twist in range(1<<p):
                counts[check(pairs,rows,twist)]+=1
        expected=factorial(2*p)//factorial(p)
        assert sum(counts.values())==expected
        # Analytic bound for each cumulative genus, loose but explicit.
        for r in range(p+1):
            upper=1 if p==0 else 4*p*(r+1)*4**p*(2*(2*p+1)**2)**r
            assert sum(v for k,v in counts.items() if k<=r)<=upper
        total+=expected
        print(f'p={p} signed={expected} by-rank={dict(sorted(counts.items()))}',flush=True)
    print(f'PASS signed diagrams={total}')

if __name__=='__main__':
    main(int(argv[1]) if len(argv)>1 else 6)

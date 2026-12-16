#!/usr/bin/env python3
"""Exact local certificates for rooted fort product construction (stdlib only)."""
from itertools import combinations
from math import prod

# (number of nonroot vertices, lexicographic edge bit mask of residual H,
#  root-neighbor bit mask, expected (a,b,c,d,e)). Vertex n is the root.
SEEDS = (
    (7, 1686299, 75, (21, 11, 0, 0, 21)),
    (8, 190175447, 190, (35, 32, 0, 0, 35)),
    (9, 64235072502, 494, (55, 89, 0, 2, 55)),
    (10, 22162830310330, 756, (93, 79, 2, 6, 91)),
    (11, 32952658022868461, 1498, (151, 98, 5, 6, 146)),
)

def graph(n, edges, root_neighbors):
    a = [0] * (n + 1)
    for i, (u, v) in enumerate(combinations(range(n), 2)):
        if edges >> i & 1:
            a[u] |= 1 << v
            a[v] |= 1 << u
    for u in range(n):
        if root_neighbors >> u & 1:
            a[u] |= 1 << n
            a[n] |= 1 << u
    return a

def minimal_forts(a):
    out = []
    for s in range(1, 1 << len(a)):
        if all(s >> v & 1 or (adj & s).bit_count() != 1
               for v, adj in enumerate(a)) and not any(t & s == t for t in out):
            out.append(s)
    return out

def counts(a):
    n = len(a) - 1
    bit = 1 << n
    fs = minimal_forts(a)
    root_forts = [s for s in fs if s & bit]
    b = len(fs) - len(root_forts)
    H = [adj & (bit - 1) for adj in a[:-1]]
    deficient = [s for s in minimal_forts(H) if (s & a[n]).bit_count() == 1]
    dirty = sum(any(t & s == t for t in deficient) for s in root_forts)
    return len(root_forts), b, dirty, len(deficient), len(root_forts) - dirty

def wedge(factors):
    root = sum(len(a)-1 for a in factors)
    out = [0] * (root+1)
    offset = 0
    for a in factors:
        n = len(a)-1
        for v in range(n):
            out[v+offset] = ((a[v] & ((1<<n)-1)) << offset) | (((a[v]>>n)&1)<<root)
        out[root] |= a[n] << offset
        offset += n
    return out

def predict(factors):
    q = [counts(a) for a in factors]
    e = [x[4] for x in q]
    return (prod(e) + sum(x[2]*prod(e[j] for j in range(len(q)) if j!=i) for i,x in enumerate(q))
            + sum(x[1] for x in q) + sum(x[3]*y[3] for x,y in combinations(q,2)))

if __name__ == '__main__':
    gs = []
    for n, code, r, want in SEEDS:
        a = graph(n, code, r)
        seen = 1 << n
        for _ in range(n+1):
            for i, adj in enumerate(a):
                if seen >> i & 1:
                    seen |= adj
        assert seen == (1 << (n+1))-1
        got = counts(a)
        assert got == want, (n, got, want)
        print(n, code, r, got)
        gs.append(a)
    path = graph(2, 1, 1)
    assert counts(path) == (1,0,0,1,1)
    complement_edges = {(0,1),(1,2),(3,4),(4,5)}
    code = sum(1<<i for i,e in enumerate(combinations(range(6),2)) if e not in complement_edges)
    old = graph(6, code, 63)
    assert counts(old) == (13,14,0,0,13)
    checks = 0
    for factors in ([g,path] for g in gs):
        assert len(minimal_forts(wedge(factors))) == predict(factors)
        checks += 1
    for factors in ([old,old],[gs[0],old],[gs[-1],path,path],[gs[-2],old]):
        assert len(minimal_forts(wedge(factors))) == predict(factors)
        checks += 1
    assert 146**6 > 13**11
    assert all(146**n > want[4]**11 for n,_,_,want in SEEDS[:-1])
    print('PASS: 5 seed certificates, 2 reference petals,',checks,'wedge checks')

#!/usr/bin/env python3
"""Exact independent replay of the graphic split-fort classification.

Usage: python3 check-split-graphic-forts-agent27.py [max_order] (default 9).
Only the Python standard library is needed.
"""
from itertools import combinations, combinations_with_replacement
import sys


def bits(mask):
    while mask:
        lsb = mask & -mask
        yield lsb.bit_length() - 1
        mask ^= lsb


def graph_neighborhoods(k, types):
    n = k + len(types)
    adj = [((1 << k) - 1) ^ (1 << v) for v in range(k)] + [0] * len(types)
    for i, t in enumerate(types):
        for v in t:
            adj[v] |= 1 << (k+i)
            adj[k+i] |= 1 << v
    return adj


def brute_minimal_forts(adj):
    n = len(adj)
    allv = (1 << n) - 1
    minimal = []
    # Proper submasks always precede their supersets in numeric order.
    for f in range(1, allv+1):
        if any((g & f) == g for g in minimal):
            continue
        if all((adj[v] & f).bit_count() != 1 for v in bits(allv ^ f)):
            minimal.append(f)
    return set(minimal)


def graphic_minimal_forts(k, types):
    m = len(types)
    edges = [t if len(t) == 2 else ((t[0], k) if t else (k,k)) for t in types]
    allc = (1 << k) - 1
    star = [sum(1 << i for i,t in enumerate(types) if c in t) for c in range(k)]
    def forest(b):
        parent = list(range(k+1))
        def root(v):
            while parent[v] != v:
                v = parent[v]
            return v
        for i in bits(b):
            u,v = edges[i]
            u,v = root(u),root(v)
            if u == v:
                return False
            parent[u] = v
        return True
    def connected(a):
        reached = a & -a
        while True:
            old = reached
            for u,v in edges:
                if u != k and v != k and (a >> u & 1) and (a >> v & 1):
                    if reached >> u & 1 or reached >> v & 1:
                        reached |= (1<<u) | (1<<v)
            if reached == old:
                return reached == a
    def cut(a):
        return sum(1<<i for i,t in enumerate(types) if sum(a>>v&1 for v in t)==1)
    def covers(b,c):
        return all(star[v] & b for v in range(k) if v != c)
    out = set()
    for b in range(1,1<<m):
        if not forest(b) and all(forest(b ^ (1<<i)) for i in bits(b)):
            out.add(b << k)
    for c in range(k):
        for b in range(1<<m):
            if not (b & star[c]) == star[c] or not forest(b) or not covers(b,c):
                continue
            if all(not covers(b ^ (1<<i),c) for i in bits(b & ~star[c])):
                out.add((1<<c) | (b<<k))
    for a in range(1,1<<k):
        if a.bit_count() < 2:
            continue
        b = cut(a)
        if not forest(b):
            continue
        if connected(a) or (a.bit_count() == 2 and all(not covers(b,c) for c in bits(a))):
            out.add(a | (b<<k))
    return out


def run(max_order):
    counts = dict(graphs=0, minimal_forts=0, leafless=0, sparse_leaf=0, independent_relevance=0)
    for n in range(1,max_order+1):
        before = counts.copy()
        for k in range(n+1):
            possible = [()] + [(u,) for u in range(k)] + list(combinations(range(k),2))
            for types in combinations_with_replacement(possible,n-k):
                adj = graph_neighborhoods(k,types)
                direct = brute_minimal_forts(adj)
                predicted = graphic_minimal_forts(k,types)
                assert direct == predicted, (k,types,direct,predicted)
                support = 0
                for f in direct: support |= f
                assert support >> k == (1<<(n-k))-1, (k,types,support)
                counts['graphs'] += 1
                counts['minimal_forts'] += len(direct)
                counts['independent_relevance'] += n-k
                if min(map(int.bit_count,adj)) >= 2:
                    assert support == (1<<n)-1, (k,types,support)
                    counts['leafless'] += 1
                if k >= 3 and all(types.count((c,)) <= 1 for c in range(k)):
                    assert support == (1<<n)-1, (k,types,support)
                    counts['sparse_leaf'] += 1
        print(n, {key: counts[key]-before[key] for key in counts}, flush=True)
    # Degree-3 sharpness example, with C={0,1,2}; singleton 0 is irrelevant.
    adj = graph_neighborhoods(3, ((0,1,2),(0,1,2),(1,2),(1,2)))
    assert brute_minimal_forts(adj) == {0b0000110, 0b0011000, 0b1100000}
    print('PASS', counts, 'degree-three sharpness witness PASS')

if __name__ == '__main__':
    run(int(sys.argv[1]) if len(sys.argv)>1 else 9)

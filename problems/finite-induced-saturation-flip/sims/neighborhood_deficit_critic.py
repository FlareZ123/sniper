#!/usr/bin/env python3
"""Exact finite regressions, not the proof of the unbounded graph theorem."""
from itertools import combinations
from random import Random


def independent_sets(adj):
    n = len(adj)
    ind = bytearray(1 << n)
    ind[0] = 1
    result = [[] for _ in range(n + 1)]
    result[0].append(0)
    for mask in range(1, 1 << n):
        bit = mask & -mask
        v = bit.bit_length() - 1
        tail = mask ^ bit
        if ind[tail] and not (adj[v] & tail):
            ind[mask] = 1
            result[mask.bit_count()].append(mask)
    return result


def check_graph(adj):
    m = len(adj)
    by_size = independent_sets(adj)
    alpha = max(i for i, group in enumerate(by_size) if group)
    checked = equalities = 0
    for q in range(m // 2 + 1, alpha + 1):
        r = (q + 2) // 3
        sets = [J for i in range(q, alpha + 1) for J in by_size[i]]
        bad = sum(1 << v for v in range(m)
                  if all((J & adj[v]).bit_count() < r for J in sets))
        for I in by_size[alpha]:
            D = I & bad
            assert D.bit_count() >= 2*q-m, (adj,q,r,I,D)
            if D.bit_count() == 2*q-m:
                assert all(not adj[v] for v in range(m) if D >> v & 1), (adj,q,r,I,D)
                equalities += 1
            checked += 1
    return checked, equalities


def from_edges(n, edges):
    a = [0]*n
    for u,v in edges:
        a[u] |= 1 << v
        a[v] |= 1 << u
    return a


def test():
    graphs = checked = equalities = 0
    for n in range(1, 7):
        edges = list(combinations(range(n),2))
        for mask in range(1 << len(edges)):
            a = from_edges(n,(e for i,e in enumerate(edges) if mask >> i & 1))
            c,e = check_graph(a)
            graphs += 1; checked += c; equalities += e
    rng = Random(20261215)
    for n in range(7, 15):
        edges = list(combinations(range(n),2))
        for p in (1, 2, 4, 6, 8, 9):
            for _ in range(10):
                a = from_edges(n,(e for e in edges if rng.randrange(10) < p))
                c,e = check_graph(a)
                graphs += 1; checked += c; equalities += e
    sharp = 0
    # K_(q-s,q-s) + s isolates: equality, provided q-s >= ceil(q/3).
    for q in range(1, 10):
        for s in range(1, q+1):
            b = q-s
            if b == 0 or b >= (q+2)//3:
                a = from_edges(2*b+s, ((i,j) for i in range(b) for j in range(b,2*b)))
                assert check_graph(a)[1] > 0
                sharp += 1
    # Scalar consequences and all possible external-vertex losses in high-side argument.
    for t in range(2, 1000):
        q = 6*t; r = 2*t; n = 1 << (4*t)
        assert 2*q-4 >= q and 2*q-4 > 4
        assert 5*(n//2+2*q-2) + n+q-3 + 2*q-3 == 7*n//2+13*q-16
        assert (2*q-5)-(q-1) < 3*(r-1)
        assert (2*q-5)-(q-2) < q-2
        assert 2*q-3 < n//2
        assert 2*q-2-(2*t-1) == 10*t-1
    print(f'PASS {graphs} graphs, {checked} maximum-independent-set checks, {equalities} equality cases, {sharp} sharp examples; 998 scalar parameter cases')

if __name__ == '__main__':
    test()

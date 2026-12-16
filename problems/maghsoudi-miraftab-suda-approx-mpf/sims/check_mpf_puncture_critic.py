#!/usr/bin/env python3
"""Exact ordered-entry checks for punctured direct-product graphs."""
from itertools import product


def pendant_graph(r, bipartite=False):
    n = 2*r if bipartite else r
    rows = [set() for _ in range(n+1)]
    for i in range(n):
        for j in range(i+1, n):
            if not bipartite or (i < r <= j):
                rows[i].add(j)
                rows[j].add(i)
    rows[0].add(n)
    rows[n].add(0)
    return rows, n


def check(r, s, bipartite=False):
    F, a = pendant_graph(r)
    G, b = pendant_graph(s, bipartite)
    V = [(i,j) for i,j in product(range(len(F)),range(len(G))) if (i,j)!=(a,b)]
    ids = {v:k for k,v in enumerate(V)}
    def bits(seq):
        return sum(1 << ids[w] for w in seq if w in ids)
    B = [bits((x,j) for x in F[i]) for i,j in V]
    C = [bits((i,y) for y in G[j]) for i,j in V]
    A = [bits((x,y) for x in F[i] for y in G[j]) for i,j in V]
    errors = []
    for i, u in enumerate(V):
        for j, v in enumerate(V):
            got = (B[i] & C[j]).bit_count()
            want = A[i] >> j & 1
            if got != want:
                errors.append((u,v,got,want))
    assert errors == [((0,b),(a,0),0,1)], errors
    n = len(V)
    m = sum(x.bit_count() for x in A)//2
    assert m == 2*(sum(map(len,F))//2)*(sum(map(len,G))//2)-1
    assert m % 2 == 1
    assert min(x.bit_count() for x in A) == min(r-1, s if bipartite else s-1)
    reached = 1
    while True:
        nxt = reached
        for i in range(n):
            if reached >> i & 1:
                nxt |= A[i]
        if nxt == reached:
            break
        reached = nxt
    assert reached == (1 << n)-1
    if bipartite:
        # G's pendant leaf belongs to the opposite class from its hub 0.
        side = lambda v: v[1] < s
        assert all(side(u) != side(v) for i,u in enumerate(V) for j,v in enumerate(V) if A[i] >> j & 1)
    return n*n

if __name__ == '__main__':
    pairs = sum(check(r,s,b) for r in range(3,10) for s in range(3,10) for b in (False,True))
    print(f'PASS: 98 graphs; {pairs} ordered entries; each exactly one error, odd edges, connected, exact minimum degree')

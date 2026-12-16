#!/usr/bin/env python3
"""Literal 18-vertex radius-two extremizer; standard-library exact replay."""
from collections import Counter
from itertools import combinations

A = [132342,131097,8545,215346,43,285,9733,164865,10284,42048,33473,28936,124928,39748,71688,210560,184328,98443]
F = [(0,17,1),(0,7,17),(0,10,7),(0,6,10),(0,2,6),(0,5,2),(0,4,5),(0,1,4),(1,3,4),(1,17,3),(2,13,6),(2,8,13),(2,5,8),(3,5,4),(3,8,5),(3,11,8),(3,14,11),(3,16,14),(3,17,16),(6,9,10),(6,13,9),(7,15,17),(7,10,15),(8,11,13),(9,15,10),(9,13,15),(11,14,12),(11,12,13),(12,16,15),(12,14,16),(12,15,13),(15,16,17)]
N = len(A)
ALL = (1 << N) - 1

def components(live):
    while live:
        seen = front = live & -live
        while front:
            bit = front & -front
            front ^= bit
            new = A[bit.bit_length()-1] & live & ~seen
            seen |= new
            front |= new
        yield seen
        live ^= seen

def verify_embedding():
    assert len(set(map(frozenset,F))) == len(F)
    directed = Counter()
    link = [dict() for _ in A]
    for t in F:
        assert len(set(t)) == 3 and all(0 <= u < N for u in t)
        for i in range(3):
            u,v,w = t[i],t[(i+1)%3],t[(i+2)%3]
            directed[u,v] += 1
            assert v not in link[u]
            link[u][v] = w
    for u in range(N):
        nei = {v for v in range(N) if A[u] >> v & 1}
        assert u not in nei and set(link[u]) == set(link[u].values()) == nei
        start = next(iter(nei)); seen = set(); v = start
        while v not in seen:
            seen.add(v); v = link[u][v]
        assert v == start and seen == nei
        for v in range(N):
            assert directed[u,v] == directed[v,u] == (A[u] >> v & 1)
    E = sum(x.bit_count() for x in A)//2
    assert list(components(ALL)) == [ALL]
    assert N-E+len(F) == 2
    # These are the incidence, link, connectedness and Euler conditions for a
    # connected closed orientable triangulated surface of genus zero.
    print('sphere certificate:',N,E,len(F))

def check():
    verify_embedding()
    root = 17
    radius2 = A[root] | 1<<root
    for v in range(N):
        if A[root] >> v & 1: radius2 |= A[v]
    assert radius2 == ALL and all((A[v] | 1<<v) != ALL for v in range(N))
    for k in range(7):
        tested = 0
        for s in combinations(range(N),k):
            live = ALL ^ sum(1<<v for v in s)
            assert max(c.bit_count() for c in components(live)) > (N-k+1)//2
            tested += 1
        print('excluded deletion size',k,'count',tested)
    s = [0,1,3,9,10,11,13]
    live = ALL ^ sum(1<<v for v in s)
    assert sorted(c.bit_count() for c in components(live)) == [5,6]
    print('radius=2, s=7; cut',s)

if __name__ == '__main__':
    check()

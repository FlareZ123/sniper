#!/usr/bin/env python3
"""Small exact checks of the moved-vertex-path/fixed-edge obstruction.
Enumerates permutations only through n=7, not a proof of the general theorem.
"""
from itertools import combinations
from collections import deque

def invs(xs):
    if not xs:
        yield {}
        return
    x,*rest=xs
    for p in invs(rest):
        yield {x:x,**p}
    for y in rest:
        for p in invs([z for z in rest if z!=y]):
            yield {x:y,y:x,**p}

def bad(adj, p):
    if any(p[v]==v and p[w]==w for v in adj for w in adj[v]):
        return True
    for v in adj:
        if p[v]==v:
            continue
        seen={v}; q=deque([v])
        while q:
            w=q.popleft()
            for u in adj[w]:
                if p[u]!=u and u not in seen:
                    seen.add(u); q.append(u)
        if p[v] in seen:
            return True
    return False

def inclusion(n,a,b):
    low=[frozenset(c) for c in combinations(range(n),a)]
    high=[frozenset(c) for c in combinations(range(n),b)]
    adj={v:set() for v in low+high}
    for v in low:
        for w in high:
            if v<=w:
                adj[v].add(w); adj[w].add(v)
    return adj

def cross(n):
    low=[frozenset((i,)) for i in range(2*n)]
    high=[frozenset((i,j)) for i,j in combinations(range(2*n),2) if i//2!=j//2]
    adj={v:set() for v in low+high}
    for w in high:
        for x in w:
            v=frozenset((x,)); adj[v].add(w); adj[w].add(v)
    return adj

count=0
for n in range(4,8):
    for a,b in combinations(range(1,n),2):
        adj=inclusion(n,a,b)
        for q in invs(list(range(n))):
            p={v:frozenset(q[x] for x in v) for v in adj}
            assert bad(adj,p),(n,a,b,q)
            count+=1
print("inclusion permutation involutions excluded:",count)
count=0
for n in range(4,6):
    adj=cross(n)
    for q in invs(list(range(2*n))):
        if any(q[x^1] != (q[x]^1) for x in q):
            continue
        p={v:frozenset(q[x] for x in v) for v in adj}
        assert bad(adj,p),(n,q)
        count+=1
print("cross-polytope involutions excluded:",count)

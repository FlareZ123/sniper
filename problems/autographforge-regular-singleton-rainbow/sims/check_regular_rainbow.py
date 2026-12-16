#!/usr/bin/env python3
"""Exact finite witnesses, standard library only."""
from itertools import combinations
def check(n,edges,centers,red,blue,d):
    A=[set() for _ in range(n)]
    for x,y in edges:
        assert 0<=x<n and 0<=y<n and x!=y
        A[x].add(y); A[y].add(x)
    V=set(range(n))
    assert all(len(a)==d for a in A)
    seen={0}
    while True:
        t=seen.union(*(A[x] for x in seen))
        if t==seen: break
        seen=t
    assert seen==V
    N=[a|{i} for i,a in enumerate(A)]
    c0,c1=centers
    assert N[c0]|N[c1]==V and not (N[c0]&N[c1])
    assert n-4>d
    def feasible(R,B):
        return not (R&B) and all(A[x]&R and A[x]&B for x in V-R-B)
    pairs=list(map(set,combinations(V,2)))
    tested=0
    for R in pairs:
        for B in pairs:
            if R&B: continue
            tested+=1
            assert not feasible(R,B)
    assert len(red)+len(blue)==5 and feasible(set(red),set(blue))
    print(n,d,tested,"gamma=2 Roman=4 singleton-rainbow=5 PASS")
S={1,2,3,8,10,15,16,17}
E20={(min(i,(i+s)%18),max(i,(i+s)%18)) for i in range(18) for s in S}
E20|={(i,18+i%2) for i in range(18)}
check(20,E20,(18,19),{18,19},{0,4,10},9)
E10=[(0,1),(0,2),(0,5),(1,4),(1,6),(2,5),(2,7),(3,4),(3,5),(3,6),(4,7),(6,7)]
E10 += [(i,8+i%2) for i in range(8)]
check(10,E10,(8,9),{1,2},{0,3,4},4)

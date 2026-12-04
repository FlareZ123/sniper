#!/usr/bin/env python3
"""Exact finite certificate for the 16-vertex projective-plane witness."""
from collections import defaultdict, Counter, deque
from itertools import combinations
ROWS = (
(1,3,4,5,7),(0,2,4,5,8,11),(1,4,8,12,14),
(0,4,7,10,13,15),(0,1,2,3,12,15),(0,1,6,7,9,11),
(5,7,9,12,14),(0,3,5,6,13,14),(1,2,10,11,13,14),
(5,6,10,11,12,15),(3,8,9,11,13,15),(1,5,8,9,10),
(2,4,6,9,14,15),(3,7,8,10,14),(2,6,7,8,12,13),
(3,4,9,10,12))
N = [set(row) for row in ROWS]
V = range(16)
assert all(v not in N[v] and all(v in N[u] for u in N[v]) for v in V)
assert Counter(map(len,N)) == {5:6,6:10}
def connected(S, adj):
    S = set(S)
    if not S: return True
    seen={next(iter(S))}
    while True:
        grown=seen | {u for v in seen for u in adj[v] if u in S}
        if grown==seen:return seen==S
        seen=grown
def clique(S):
    return all(b in N[a] for a,b in combinations(S,2))
assert connected(V,N)
for a,b in combinations(V,2):
    if b not in N[a]:
        assert clique(N[a] & N[b])
        assert len(N[a]&N[b])>=1
for v in V:
    assert connected(N[v], N)
    assert all(len(N[u]&N[v])==2 for u in N[v])
E=[e for e in combinations(V,2) if clique(e)]
T=[t for t in combinations(V,3) if clique(t)]
assert len(E)==45 and len(T)==30
assert not any(clique(c) for c in combinations(V,4))
inc=defaultdict(list)
for i,t in enumerate(T):
    for j in range(3):inc[t[:j]+t[j+1:]].append((i,(-1)**j))
assert set(inc)==set(E) and all(len(L)==2 for L in inc.values())
D=[set() for _ in T]
R={}
for L in inc.values():
    (i,s),(j,r)=L
    D[i].add(j);D[j].add(i)
    R[i,j]=R[j,i]=-s*r
assert connected(range(len(T)),D)
cyc=[(6,7,14),(5,6,7),(0,5,7),(0,1,5),(0,1,4),
     (1,2,4),(2,4,12),(2,12,14),(6,12,14)]
ids=list(map(T.index,cyc))
ratios=[R[i,j] for i,j in zip(ids,ids[1:]+ids[:1])]
assert ratios==[-1,1,1,-1,1,-1,1,-1,-1]
assert ratios.count(-1)%2==1
print('PASS n=16 e=45 f=30 chi=1 no-square links C5/C6, connected dual, orientation product -1')

#!/usr/bin/env python3
"""Exact counterexample to safe-leaf deletion for level-resolving root trees."""
from collections import deque,Counter
edges=[(0,1),(1,2),(2,3),(1,4),(4,5),(5,6),(1,7),(7,8),(7,9),(9,10),(1,11),(11,12),(11,13),(13,14),(14,15),(0,16),(16,17),(16,18),(18,19),(16,20),(20,21),(21,22),(16,23),(23,24),(23,25),(25,26),(16,27),(27,28),(28,29),(29,30)]
n=31;adj=[[] for _ in range(n)]
for u,v in edges:adj[u].append(v);adj[v].append(u)
def distances(s):
    ds=[-1]*n;ds[s]=0;q=deque([s])
    while q:
        v=q.popleft()
        for w in adj[v]:
            if ds[w]<0:ds[w]=ds[v]+1;q.append(w)
    assert min(ds)>=0
    return ds
D=[distances(v) for v in range(n)];depth=D[0];marks=set(range(1,n))
def collisions(S):
    sig={};out=[]
    for x in range(n):
        k=(depth[x],tuple(sorted(Counter(D[x][s] for s in S).items())))
        if k in sig:out.append((sig[k],x))
        else:sig[k]=x
    return out
assert len(edges)==n-1 and not collisions(marks)
leaves=[s for s in marks if len(adj[s])==1]
for s in leaves:
    c=collisions(marks-{s});assert c;print('leaf',s,'collision',c)
safe=[s for s in sorted(marks) if not collisions(marks-{s})]
assert safe and not set(safe)&set(leaves)
print('safe nonleaf deletions',safe)

#!/usr/bin/env python3
"""Exact witness for the augmented path-maximizer conjecture."""
from collections import deque
from functools import lru_cache

@lru_cache(None)
def F(L, k):
    assert 1 <= k <= L
    if k == 1:
        return 0
    return max(min(a,L-a)+F(a,i)+F(L-a,k-i)
               for a in range(1,L)
               for i in range(max(1,k-(L-a)),min(a,k-1)+1))

def check(s):
    k=2**s
    # Subdivide each edge of the base tree, maintaining original IDs.
    edges=[(i,i+1) for i in range(12)]+[(0,13),(6,14),(12,15)]
    adj=[[] for _ in range(15*k+1)]
    chains=[]
    n=16
    for a,b in edges:
        chain=[a]+list(range(n,n+k-1))+[b]
        n+=k-1
        chains.append(chain)
        for x,y in zip(chain,chain[1:]):
            adj[x].append(y)
            adj[y].append(x)
    assert n==len(adj)
    def distances(v):
        d=[-1]*n
        d[v]=0
        q=deque([v])
        while q:
            x=q.popleft()
            for y in adj[x]:
                if d[y]<0:
                    d[y]=d[x]+1
                    q.append(y)
        return d
    seq=[13,15,14,3,9,1,5,7,11]
    seq += [v for v in range(16) if v not in seq]
    for level in range(1,s+1):
        gap=k//2**level
        for chain in chains:
            seq.extend(chain[i] for i in range(gap,k,2*gap))
    assert len(seq)==len(set(seq))==n
    best=distances(seq[0])
    score=max(best)
    terms=[score]
    for v in seq[1:]:
        score+=best[v]
        terms.append(best[v])
        best=list(map(min,best,distances(v)))
    assert terms[:9]==[k*x for x in [14,14,8,4,4,2,2,2,2]]
    assert score==59*k+15*s*k//2
    path_score=30*k+sum(i.bit_count() for i in range(15*k))
    assert path_score==58*k+15*s*k//2
    assert score-path_score==k
    print(s,n,score,path_score,score-path_score)

assert [F(15,k) for k in range(1,16)]==[0,7,11,14,16,18,20,21,22,23,24,25,26,27,28]
for s in range(5):
    check(s)
print("PASS")

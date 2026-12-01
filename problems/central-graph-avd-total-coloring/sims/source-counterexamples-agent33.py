#!/usr/bin/env python3
"""Independent tiny explicit total-coloring certificates against the even path/cycle formula."""
from itertools import combinations

def central(n,kind):
    E=[(j,j+1) for j in range(n-1)]+([(0,n-1)] if kind=='cycle' else [])
    edges=[(u,v) for u,v in combinations(range(n),2) if (u,v) not in E]
    for i,(u,v) in enumerate(E):edges.extend([(u,n+i),(v,n+i)])
    return n+len(E),edges

def solve(n,kind):
    N,edges=central(n,kind);M=N+len(edges);adj=[set() for _ in range(M)]
    def add(a,b):adj[a].add(b);adj[b].add(a)
    for j,(u,v) in enumerate(edges):
        add(u,v);add(u,N+j);add(v,N+j)
        for k,e in enumerate(edges[:j]):
            if u in e or v in e:add(N+j,N+k)
    c=[-1]*M
    # DSATUR, symmetry break first vertex to color 0.
    c[0]=0
    def rec(k):
        if k==M:return True
        v=max((j for j in range(M) if c[j]<0),key=lambda j:(len({c[a] for a in adj[j] if c[a]>=0}),len(adj[j]),-j))
        used={c[a] for a in adj[v] if c[a]>=0}
        bound=min(n,1+max(c)+1)
        for x in range(bound):
            if x not in used:
                c[v]=x
                if rec(k+1):return True
                c[v]=-1
        return False
    assert rec(1)
    assert all(c[a]!=c[b] for a in range(M) for b in adj[a])
    assert len(set(c))==n
    return {'vertex_colors':c[:N], 'edge_colors':list(zip(edges,c[N:]))}

for n in (4,6):
    for kind in ('path','cycle'):
        print(n,kind,solve(n,kind))

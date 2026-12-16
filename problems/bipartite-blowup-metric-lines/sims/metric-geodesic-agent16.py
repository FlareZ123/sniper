#!/usr/bin/env python3
"""Finite diagnostics for the unique-geodesic collision and high-girth bound."""
from collections import deque, Counter
from itertools import combinations
from random import Random


def adjacency(n, edges):
    g = [set() for _ in range(n)]
    for a,b in edges:
        g[a].add(b); g[b].add(a)
    return g


def bfs(g, root, excluded=-1):
    d = [-1]*len(g); w = [0]*len(g)
    d[root]=0; w[root]=1; todo=deque([root])
    while todo:
        v=todo.popleft()
        for u in g[v]:
            if u==excluded: continue
            if d[u]<0:
                d[u]=d[v]+1; todo.append(u)
            if d[u]==d[v]+1: w[u]=min(2,w[u]+w[v])
    return d,w


def line(D,a,b):
    h=D[a][b]
    return tuple(i for i in range(len(D)) if D[a][i]+D[b][i]==h or abs(D[a][i]-D[b][i])==h)


def check(g,T):
    if not g or -1 in bfs(g,0)[0]: return (0,0,0)
    DW=[bfs(g,v) for v in range(len(g))]; D=[x[0] for x in DW]; W=[x[1] for x in DW]
    assert all(not(g[v]&T) for v in T)
    good=[v for v in T if len(g[v])>=2 and sum(x<0 for x in bfs(g,next(iter(g[v])),v)[0])==1]
    pairs=[(u,v) for u,v in combinations(good,2) if D[u][v]==4 and W[u][v]==1]
    counts=Counter(line(D,u,v) for u,v in pairs)
    assert max(counts.values(),default=0)<=2,(g,T,pairs,counts)
    return len(pairs),sum(x==2 for x in counts.values()),1


def check_projection(s,E):
    J=adjacency(s,E)
    if -1 in bfs(J,0)[0]: return (0,0,0,0)
    # only simple triangle-free, C4-free projections
    if any(J[a]&J[b] for a,b in E) or any(len(J[a]&J[b])>1 for a,b in combinations(range(s),2)): return (0,0,0,0)
    q=len(E); T=set(range(s,s+q)); H=adjacency(s+q,[(i,v) for i,(a,b) in enumerate(E,s) for v in (a,b)])
    DW=[bfs(H,v) for v in range(len(H))]; D=[x[0] for x in DW]; W=[x[1] for x in DW]
    good=[i for i in T if sum(x<0 for x in bfs(H,next(iter(H[i])),i)[0])==1]
    edges=[E[i-s] for i in good]; K=adjacency(s,edges)
    # All simple length-three paths in the selected nonbridge-edge subgraph.
    paths=[]; index={frozenset(e):i+s for i,e in enumerate(E)}
    for b,c in edges:
        for a in K[b]-{c}:
            for d in K[c]-{b}:
                assert a!=d
                u,v=index[frozenset((a,b))],index[frozenset((c,d))]
                assert D[u][v]==4 and W[u][v]==1
                paths.append(tuple(sorted((u,v))))
    assert len(set(paths))==len(paths)
    assert 2*len({line(D,u,v) for u,v in paths})>=len(paths)
    # Check the coarser integral 2-core path bound from the manuscript.
    Q=max(0,len(edges)-s)
    assert len(paths)*s*s>=Q*max(0,2*Q-s)**2
    bipartite=all((bfs(J,0)[0][a]-bfs(J,0)[0][b])%2 for a,b in E)
    if bipartite:
        for r in range(s):
            assert len({line(D,r,t) for t in T})>=max(0,q-2*(s-1))
    p,c,_=check(H,T)
    return p,c,len(paths),1


def main():
    rng=Random(20261201); totals=[0]*3; proj=[0]*4
    # General connected labelled bipartite graphs with designated independent T.
    for a,b in [(2,3),(2,4),(3,3),(3,4)]:
        universe=[(i,a+j) for i in range(a) for j in range(b)]
        for mask in range(1,1<<len(universe)):
            g=adjacency(a+b,[e for i,e in enumerate(universe) if mask>>i&1])
            if -1 in bfs(g,0)[0]: continue
            for T in (set(range(a)),set(range(a,a+b))):
                totals=[x+y for x,y in zip(totals,check(g,T))]
    for _ in range(2000):
        a,b=rng.randrange(3,10),rng.randrange(3,10); density=rng.uniform(.15,.55)
        g=adjacency(a+b,[(i,a+j) for i in range(a) for j in range(b) if rng.random()<density])
        T=set()
        order=list(range(a+b)); rng.shuffle(order)
        for v in order:
            if not g[v]&T and rng.random()<.8: T.add(v)
        totals=[x+y for x,y in zip(totals,check(g,T))]
    # Exhaust all labelled simple projections through six vertices.
    for s in range(2,7):
        universe=list(combinations(range(s),2))
        for mask in range(1,1<<len(universe)):
            E=[e for i,e in enumerate(universe) if mask>>i&1]
            proj=[x+y for x,y in zip(proj,check_projection(s,E))]
    # Larger planted bipartite high-girth graphs, using greedy C4 avoidance.
    for _ in range(200):
        a,b=rng.randrange(5,12),rng.randrange(5,12); s=a+b
        K=[set() for _ in range(s)]; E=[]; possible=[(i,a+j) for i in range(a) for j in range(b)]; rng.shuffle(possible)
        for u,v in possible:
            if any(K[z]&K[v] for z in K[u]): continue
            K[u].add(v); K[v].add(u); E.append((u,v))
        proj=[x+y for x,y in zip(proj,check_projection(s,E))]
    print('general bipartite: qualifying pairs, double groups, connected markings:',totals)
    print('projections: qualifying pairs, double groups, paths, connected projections:',proj)

if __name__=='__main__': main()

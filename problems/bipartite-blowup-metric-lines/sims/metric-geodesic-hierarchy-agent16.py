#!/usr/bin/env python3
"""Check generalized line collisions and pure-subdivision good-pair counts."""
from collections import defaultdict, deque
from itertools import combinations
from random import Random

def adjacency(n, edges):
    g=[set() for _ in range(n)]
    for a,b in edges:
        g[a].add(b); g[b].add(a)
    return g

def bfs(g,root,excluded=-1):
    d=[-1]*len(g); w=[0]*len(g); d[root]=0; w[root]=1; todo=deque([root])
    while todo:
        v=todo.popleft()
        for u in g[v]:
            if u==excluded: continue
            if d[u]<0: d[u]=d[v]+1; todo.append(u)
            if d[u]==d[v]+1: w[u]=min(2,w[u]+w[v])
    return d,w

def line(D,a,b):
    h=D[a][b]
    return tuple(i for i in range(len(D)) if D[a][i]+D[b][i]==h or abs(D[a][i]-D[b][i])==h)

def general(g,T):
    if -1 in bfs(g,0)[0]: return (0,0,0)
    W0=[bfs(g,v) for v in range(len(g))]; D=[x[0] for x in W0]; W=[x[1] for x in W0]
    F=[v for v in T if len(g[v])>=2 and sum(x<0 for x in bfs(g,next(iter(g[v])),v)[0])==1]
    G=defaultdict(list)
    for x,y in combinations(F,2):
        d=D[x][y]
        if W[x][y]==1: G[d,line(D,x,y)].append((x,y))
    for (d,L),pairs in G.items():
        assert len(pairs)<=d//2,(g,T,d,pairs,L)
    return sum(map(len,G.values())),sum(len(v)>1 for v in G.values()),1

def projection(s,E):
    J=adjacency(s,E)
    if -1 in bfs(J,0)[0]: return (0,0,0,0,0)
    N=len(E); H=adjacency(s+N,[(i,v) for i,(a,b) in enumerate(E,s) for v in (a,b)])
    D=[bfs(H,v)[0] for v in range(s+N)]
    F=[i for i in range(s,s+N) if sum(x<0 for x in bfs(H,next(iter(H[i])),i)[0])==1]
    q=len(F); bipartite=all((bfs(J,0)[0][a]-bfs(J,0)[0][b])%2 for a,b in E)
    G=defaultdict(list); P=0
    for x,y in combinations(F,2):
        a,b=E[x-s]; c,d=E[y-s]
        if len({a,b,c,d})<4 or D[x][y]!=4: continue
        cross=[(u,v) for u in (a,b) for v in (c,d) if v in J[u]]
        assert cross
        sx=len({u for u,v in cross})==2; sy=len({v for u,v in cross})==2
        for t,z,flag in ((x,y,sx),(y,x,sy)):
            assert flag==all(D[r][z]==3 for r in H[t])
        if sx!=sy: continue
        G[line(D,x,y)].append((x,y,len(cross))); P+=len(cross)
    for L,group in G.items():
        assert len(group)<=(2 if bipartite else 3),(E,L,group)
        assert sum(k for x,y,k in group)<=(4 if bipartite else 12)
    K=adjacency(s,[E[i-s] for i in F]); P0=0
    for b,c in [E[i-s] for i in F]:
        for a in K[b]-{c}:
            for d in K[c]-{b}:
                if a==d: continue
                cross=[(u,v) for u in (a,b) for v in (c,d) if v in J[u]]
                if (len({u for u,v in cross})==2)==(len({v for u,v in cross})==2): P0+=1
    assert P>=P0
    assert 6*P0*s*s>=max(q-2*s,0)**3
    if bipartite:
        assert P0*s*s>=q*max(2*q-s,0)**2
    a,b,_=general(H,set(range(s,s+N)))
    return len(G),P,a,b,1

def main():
    rng=Random(20261201); G=[0]*3; P=[0]*5
    for _ in range(3000):
        a,b=rng.randrange(3,10),rng.randrange(3,10); density=rng.uniform(.1,.45)
        H=adjacency(a+b,[(i,a+j) for i in range(a) for j in range(b) if rng.random()<density])
        T=set(); order=list(range(a+b)); rng.shuffle(order)
        for v in order:
            if not H[v]&T and rng.random()<.8: T.add(v)
        G=[x+y for x,y in zip(G,general(H,T))]
    for s in range(2,6):
        U=list(combinations(range(s),2))
        for mask in range(1,1<<len(U)):
            E=[e for i,e in enumerate(U) if mask>>i&1]
            P=[x+y for x,y in zip(P,projection(s,E))]
    for _ in range(600):
        s=rng.randrange(6,12); density=rng.uniform(.2,.8)
        U=list(combinations(range(s),2)); E=[e for e in U if rng.random()<density]
        P=[x+y for x,y in zip(P,projection(s,E))]
    for _ in range(200):
        a,b=rng.randrange(3,9),rng.randrange(3,9); density=rng.uniform(.3,.9)
        E=[(i,a+j) for i in range(a) for j in range(b) if rng.random()<density]
        P=[x+y for x,y in zip(P,projection(a+b,E))]
    print('general qualifying pairs, multiple groups, connected markings:',G)
    print('projection good lines, good paths, unique-path pairs, multiple unique-path groups, connected projections:',P)

if __name__=='__main__': main()

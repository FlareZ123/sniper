#!/usr/bin/env python3
"""Exact finite diagnostics for the near-polygon witness-count theorem.
Standard library only. Tests every ordered distinct pair, not just distance reps.
The analytic theorem does not depend on these examples.
"""
from collections import deque
from itertools import product, combinations


def from_lines(lines):
    n = 1 + max(v for line in lines for v in line)
    adj = [set() for _ in range(n)]
    for line in lines:
        for u, v in combinations(line, 2):
            assert v not in adj[u]
            adj[u].add(v)
            adj[v].add(u)
    return adj, lines


def hamming(q, n):
    words = list(product(range(q), repeat=n))
    ids = {w:i for i,w in enumerate(words)}
    lines = []
    for j in range(n):
        for t in product(range(q), repeat=n-1):
            lines.append([ids[t[:j]+(a,)+t[j:]] for a in range(q)])
    return from_lines(lines)


def cycle(n):
    return from_lines([(i,(i+1)%n) for i in range(n)])


def fano_flags():
    # Points are nonzero binary vectors; lines are kernels of nonzero functionals.
    flags = [(p,l) for p in range(1,8) for l in range(1,8)
             if (p & l).bit_count()%2 == 0]
    lines = [[i for i,f in enumerate(flags) if f[j]==a]
             for j in (0,1) for a in range(1,8)]
    return from_lines(lines)


def symplectic_binary(n):
    mask=(1<<n)-1
    def perp(x,y):
        return (((x&mask)&(y>>n)).bit_count()+((y&mask)&(x>>n)).bit_count())%2 == 0
    layers=[{frozenset({0})}]
    for _ in range(n):
        nxt=set()
        for s in layers[-1]:
            for x in range(1,1<<(2*n)):
                if x not in s and all(perp(x,y) for y in s):
                    nxt.add(s | frozenset(x^y for y in s))
        layers.append(nxt)
    vertices=sorted(layers[-1], key=lambda s:tuple(sorted(s)))
    lines=[[i for i,v in enumerate(vertices) if h<=v] for h in layers[-2]]
    return from_lines(lines)


def bfs(adj,x):
    d=[-1]*len(adj); d[x]=0; q=deque([x])
    while q:
        u=q.popleft()
        for v in adj[u]:
            if d[v]<0:
                d[v]=d[u]+1; q.append(v)
    assert min(d)>=0
    return d


def min_assignment(cost):
    # Integer Hungarian primal-dual algorithm, square cost matrix.
    n=len(cost); u=[0]*(n+1); v=[0]*(n+1); p=[0]*(n+1); way=[0]*(n+1)
    for i in range(1,n+1):
        p[0]=i; j0=0; used=[False]*(n+1); m=[10**9]*(n+1)
        while True:
            used[j0]=True; i0=p[j0]; delta=10**9; j1=0
            for j in range(1,n+1):
                if used[j]: continue
                cur=cost[i0-1][j-1]-u[i0]-v[j]
                if cur<m[j]: m[j]=cur; way[j]=j0
                if m[j]<delta: delta=m[j]; j1=j
            for j in range(n+1):
                if used[j]: u[p[j]]+=delta; v[j]-=delta
                else: m[j]-=delta
            j0=j1
            if p[j0]==0: break
        while j0:
            j1=way[j0]; p[j0]=p[j1]; j0=j1
    value=sum(cost[p[j]-1][j-1] for j in range(1,n+1))
    assert value==-v[0]
    assert all(u[i+1]+v[j+1]<=cost[i][j] for i in range(n) for j in range(n))
    return value


def check(name, data):
    adj, lines=data; n=len(adj); v=len(adj[0]); h=len(lines[0])-1
    assert all(len(L)==h+1 for L in lines)
    assert all(len(A)==v for A in adj)
    dist=[bfs(adj,x) for x in range(n)]
    D=max(max(row) for row in dist)
    counts={0:(0,0,v)}
    for x in range(n):
        for L in lines:
            vals=[dist[x][y] for y in L]
            assert vals.count(min(vals))==1, (name,x,L,vals)
        for y in range(n):
            d=dist[x][y]
            c=sum(dist[x][z]==d-1 for z in adj[y]); a=sum(dist[x][z]==d for z in adj[y]); b=v-c-a
            assert counts.setdefault(d,(c,a,b))==(c,a,b)
            assert a==(h-1)*c
    pairs=edges=assignments=0
    for x in range(n):
        for y in range(n):
            d=dist[x][y]
            if d==0: continue
            c,a,b=counts[d]
            if d>=2:
                G=[u for u in adj[x] if dist[u][y]==d-1]
                H=[w for w in adj[y] if dist[w][x]==d-1]
                assert all(sum(dist[u][w]==d-2 for w in H)==counts[d-1][0] for u in G)
            M=[u for u in adj[x] if dist[u][y]==d]
            P=[u for u in adj[x] if dist[u][y]==d+1]
            N=[w for w in adj[y] if dist[w][x]==d]
            Q=[w for w in adj[y] if dist[w][x]==d+1]
            mdeg=c-counts[d-1][0]
            pdeg=counts[d+1][0]-c if b else 0
            assert len(M)==len(N)==a and len(P)==len(Q)==b
            for u in M:
                assert sum(dist[u][w]==d-1 for w in N)==mdeg
                assert all(d-1<=dist[u][w]<=d for w in N)
                if not mdeg: assert all(dist[u][w]==d for w in N)
                assert all(dist[u][w]==d+1 for w in Q)
            for u in P:
                assert all(dist[u][w]==d+1 for w in N)
                assert sum(dist[u][w]==d for w in Q)==pdeg
                assert sum(dist[u][w]==d+1 for w in Q)==((h-1)*pdeg)
                if not pdeg: assert all(dist[u][w]==d+2 for w in Q)
            # Exact doubled potential on union of the two closed neighborhoods.
            alpha=int(mdeg>0); beta=int(b>0 and pdeg==0)
            f={x:2*d,y:0}
            def put(u,value):
                assert f.setdefault(u,value)==value
            for u in adj[x]:
                r=dist[u][y]-d
                put(u,2*d-2 if r==-1 else 2*d-alpha if r==0 else 2*d+2*beta)
            for w in adj[y]:
                r=dist[w][x]-d
                put(w,2 if r==-1 else alpha if r==0 else -2*beta)
            for u,w in combinations(f,2):
                assert abs(f[u]-f[w])<=2*dist[u][w], (name,x,y,u,w,f[u],f[w])
                edges+=1
            # Dual expectation, in units of epsilon at rho=1/2 or greater.
            neighbor_delta=sum(f[u] for u in adj[x])-sum(f[w] for w in adj[y])
            savings=2*c+a*alpha-2*b*beta
            assert neighbor_delta==2*(v*d-savings)
            # Actual minimum assignment at zero idleness and uniform closed support.
            # At zero the formula is v*W1; at rho=1/(v+1), (v+1)*W1.
            left=sorted(adj[x]); right=sorted(adj[y])
            at_zero=d*v-savings if d>=2 or beta else 1+b
            assert min_assignment([[dist[u][w] for w in right] for u in left])==at_zero
            left.append(x); right.append(y)
            assert min_assignment([[dist[u][w] for w in right] for u in left])==d*(v+1)-savings
            assignments+=2
            pairs+=1
    print(name,n,'vertices',v,'valency',D,'diameter',pairs,'ordered pairs',edges,'potential inequalities',assignments,'min-cost assignments','c-array', [counts[i][0] for i in range(D+1)])
    return pairs,edges,assignments


if __name__=='__main__':
    cases=[('C6',cycle(6)),('C8',cycle(8)),('H(2,3)',hamming(3,2)),('H(3,3)',hamming(3,3)),('Fano flags',fano_flags()),('Sp(4,2)',symplectic_binary(2)),('Sp(6,2)',symplectic_binary(3))]
    totals=[0,0,0]
    for name,data in cases:
        for j,k in enumerate(check(name,data)): totals[j]+=k
    print('PASS',totals[0],'ordered pairs;',totals[1],'exact potential inequalities;',totals[2],'exact min-cost assignments')

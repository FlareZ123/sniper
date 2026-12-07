#!/usr/bin/env python3
"""Exact diagnostics for permutation-midpoint locally linear construction."""
from itertools import product
from collections import defaultdict, deque
from math import factorial


def inverse(p):
    out = [0]*len(p)
    for i, x in enumerate(p):
        out[x] = i
    return tuple(out)


def positions_gray(k):
    if k == 1:
        return [(0,)]
    result = []
    for j, p in enumerate(positions_gray(k-1)):
        indices = range(k-1, -1, -1) if j % 2 == 0 else range(k)
        result.extend(p[:i] + (k-1,) + p[i:] for i in indices)
    return result


def add(u, v):
    return tuple(a+b for a, b in zip(u, v))


def vectors(k):
    U = list(map(inverse, positions_gray(k)))
    r = factorial(k)
    assert len(U) == len(set(U)) == r
    assert all(sorted(u) == list(range(k)) for u in U)
    for u, v in zip(U, U[1:]):
        dif = [i for i in range(k) if u[i] != v[i]]
        assert len(dif) == 2
        i, j = dif
        assert (u[i], u[j]) == (v[j], v[i]) and abs(u[i]-u[j]) == 1
    W = [add(U[0], U[0])] + [add(u, v) for u, v in zip(U, U[1:])]
    assert len(set(W)) == r
    return U, W


def check_midpoints(k):
    U, W = vectors(k)
    r = len(U)
    found = {w: set() for w in W}
    for i, u in enumerate(U):
        for j, v in enumerate(U):
            w = add(u, v)
            if w in found:
                found[w].add((i,j))
    assert found[W[0]] == {(0,0)}
    for j in range(1,r):
        assert found[W[j]] == {(j-1,j),(j,j-1)}
    return r*r


def plus(u, v, M):
    return tuple((a+b)%M for a,b in zip(u,v))


def graph(k):
    U, W = vectors(k)
    M = 2*k-1
    C = k*(k-1)//2
    H = [p+((-sum(p))%M,) for p in product(range(M),repeat=k-1)]
    sets = [H, [plus(x,U[0],M) for x in H], [plus(x,W[0],M) for x in H]]
    adj = {(i,x):set() for i,S in enumerate(sets) for x in S}
    def edge(a,b):
        assert a != b
        adj[a].add(b)
        adj[b].add(a)
    for i,j,D in [(0,1,U),(1,2,U),(0,2,W)]:
        for x in sets[i]:
            for d in D:
                edge((i,x),(j,plus(x,d,M)))
    r = len(U)
    n = 3*M**(k-1)
    assert len(adj) == n
    assert {len(s) for s in adj.values()} == {2*r}
    assert edges(adj) == n*r
    return adj


def edges(adj):
    return sum(map(len,adj.values()))//2


def components(adj, removed=frozenset()):
    seen = set(removed)
    c = 0
    for a in adj:
        if a in seen:
            continue
        c += 1
        seen.add(a)
        todo = [a]
        while todo:
            u = todo.pop()
            for v in adj[u]-seen:
                seen.add(v)
                todo.append(v)
    return c


def check_links(adj):
    for a, neigh in adj.items():
        degs = {b:len(adj[b]&neigh) for b in neigh}
        assert sorted(degs.values()) == [1,1]+[2]*(len(neigh)-2), (a,degs)
        curr = next(b for b,d in degs.items() if d == 1)
        visited = {curr}
        while True:
            nxt = (adj[curr]&neigh)-visited
            if not nxt:
                break
            assert len(nxt)==1
            curr=nxt.pop()
            visited.add(curr)
        assert visited==neigh
    assert components(adj)==1


def sharpness_gadget():
    E = set()
    def edge(a,b):
        E.add(frozenset((a,b)))
    for t in (0,1):
        def x(i): return ("x",0 if i in (0,1) else t,i%4)
        def y(i): return ("y",t,i%4)
        for i in range(4):
            edge(x(i),x((i+1)%4)); edge(y(i),y((i+1)%4))
            edge(x(i),y(i)); edge(x(i),y((i+1)%4))
    cycle=[("x",0,0),("x",0,3),("x",0,2),("x",0,1),("x",1,2),("x",1,3)]
    for i,(u,v) in enumerate(zip(cycle,cycle[1:]+cycle[:1])):
        ear=("ear",i)
        edge(u,ear); edge(v,ear)
    adj=defaultdict(set)
    for u,v in E:
        adj[u].add(v); adj[v].add(u)
    assert len(adj)==20 and edges(adj)==43
    assert components(adj,set(cycle))==8
    check_links(adj)
    return adj,set(cycle)


def boundary(adj):
    return next((u,v) for u in adj for v in adj[u] if len(adj[u]&adj[v])==1)


def glue(adj, gadget):
    u,v=boundary(adj)
    x,y=boundary(gadget)
    G={a:set(ns) for a,ns in gadget.items()}
    relabel={a: ("dense",a) for a in adj}
    relabel[u]=x; relabel[v]=y
    for a,ns in adj.items():
        G.setdefault(relabel[a],set()).update(relabel[b] for b in ns)
    return G


def pad(G):
    u,v=boundary(G)
    w=("extra",len(G))
    G[w]={u,v}; G[u].add(w); G[v].add(w)


if __name__ == "__main__":
    num=sum(check_midpoints(k) for k in range(2,7))
    assert num==533416
    gadget,S=sharpness_gadget()
    for k in range(2,5):
        G=graph(k)
        check_links(G)
        H=glue(G,gadget)
        assert len(H)==len(G)+18 and edges(H)==edges(G)+42
        assert components(H,S)>=8
        check_links(H)
        for _ in range(3):
            pad(H)
        assert len(H)==len(G)+21 and edges(H)==edges(G)+48
        assert components(H,S)>=8
        check_links(H)
        print(f"k={k}: n={len(G)}, m={edges(G)}, glued/padded n={len(H)}, separator components={components(H,S)}")
    print(f"PASS {num} ordered permutation pairs; full all-vertex links, connectivity, sizes and separator checks for k=2,3,4")

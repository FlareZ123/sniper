#!/usr/bin/env python3
"""Exact certificate for the connected 36-vertex AP-three witness (stdlib only)."""
from itertools import product
from math import gcd
from functools import reduce

MOTIFS = (
    ((0,0),(0,1),(1,0),(1,2),(2,1),(2,3),(3,2),(3,4),(4,3),(4,4)),
    ((0,0),(0,1),(1,0),(1,1),(2,1),(2,2),(2,3),(3,2),(3,3),(3,4),(4,4),(4,5),(5,4),(5,5)),
    ((0,0),(0,1),(1,0),(1,2),(2,1),(2,2),(2,3),(3,3),(4,3),(4,4),(4,5),(5,4),(5,6),(6,5),(6,6)),
)

def canonical(values):
    a = sorted(set(values))
    if len(a) != 4:
        return None
    a = [x-a[0] for x in a]
    g = reduce(gcd, a)
    a = tuple(x//g for x in a)
    return min(a, tuple(a[-1]-x for x in reversed(a)))

def candidates(n):
    p = set()
    for a in range(1, n//2+1):
        for b in range(-n, n+1):
            if gcd(a,b) != 1:
                continue
            for values in ((0,a,2*a,b), (0,a,b,a+b)):
                q = canonical(values)
                if q is not None:
                    p.add(q)
    B = 10*n+1  # collision-free evaluation of the two generic formal palettes
    p.update(((0,1,2,B), (0,1,B,B+1)))
    return sorted(p)

def graph(edges):
    vertices = sorted({(0,i) for i,j in edges} | {(1,j) for i,j in edges})
    idx = {v:k for k,v in enumerate(vertices)}
    sides = [v[0] for v in vertices]
    adj = [set() for v in vertices]
    for i,j in edges:
        u,v = idx[0,i],idx[1,j]
        adj[u].add(v)
        adj[v].add(u)
    return sides,adj

def embeds(edges, palette):
    """Exhaustive rooted connected-order integer-coordinate search."""
    sides,adj = graph(edges)
    n = len(sides)
    a = set(palette)
    root = max(range(n), key=lambda v:len(adj[v]))
    order = [root]
    while len(order) < n:
        done = set(order)
        v = max((v for v in range(n) if v not in done),
                key=lambda v:(len(adj[v]&done),len(adj[v]),-v))
        assert adj[v]&done, 'disconnected motif'
        order.append(v)
    x = {root:0}
    visited = 0
    def rec(k):
        nonlocal visited
        visited += 1
        if k == n:
            return True
        v = order[k]
        u = next(w for w in order[:k] if w in adj[v])
        sign = 1 if sides[v] == 0 else -1
        for c in palette:
            z = x[u]+sign*c
            if any((z == x[w] if sides[v] == sides[w]
                    else (((z-x[w])*sign in a) != (w in adj[v]))) for w in order[:k]):
                continue
            x[v] = z
            if rec(k+1):
                return True
            del x[v]
        return False
    return rec(1), visited

def joined_graph():
    edges=set()
    off=0
    for k,m in enumerate(MOTIFS):
        width=1+max(max(e) for e in m)
        assert set(i for i,j in m)==set(j for i,j in m)==set(range(width))
        if k:
            edges.add((off,off-1))
        edges.update((i+off,j+off) for i,j in m)
        off+=width
    return off,edges

def check_five(width,edges):
    # D indexed by (rung-sum, plus-present, minus-present)
    ds={10:(26,8,14,10),11:(27,11,13,9),12:(26,10,8,12)}
    r=[5 if (i,i) in edges else 6 for i in range(width)]
    C2=[r[0]]
    for i in range(width-1):
        plus=(i+1,i) in edges
        minus=(i,i+1) in edges
        C2.append(C2[-1]+ds[r[i]+r[i+1]][2*plus+minus])
    assert all((c+x)%2==0 for c,x in zip(C2,r))
    U=[(c+x)//2 for c,x in zip(C2,r)]
    V=[(c-x)//2 for c,x in zip(C2,r)]
    assert len(set(U))==len(set(V))==width
    A={0,1,5,10,12}
    actual={(i,j) for i,j in product(range(width),repeat=2) if U[i]-V[j] in A}
    assert actual==edges
    assert {U[i]-V[j] for i,j in edges}==A
    return U,V

def main():
    orders=[len(graph(m)[0]) for m in MOTIFS]
    assert orders==[10,12,14]
    assert all(abs(i-j)<=1 for m in MOTIFS for i,j in m)
    assert {(0,0),(0,1),(1,0),(1,1)} <= set(MOTIFS[1])
    n=max(orders)
    P=candidates(n)
    assert len(P)==133
    results=[];nodes=0
    for m in MOTIFS:
        good=set()
        for A in P:
            yes,vis=embeds(m,A);nodes+=vis
            if yes:good.add(A)
        results.append(good)
    assert list(map(len,results))==[131,51,83]
    assert results[1]&results[2]=={(0,1,2,4)}
    assert not set.intersection(*results)
    width,edges=joined_graph()
    sides,adj=graph(edges)
    assert width==18 and len(sides)==36 and max(map(len,adj))==3
    assert all(abs(i-j)<=1 for i,j in edges)
    U,V=check_five(width,edges)
    print('motif orders:',orders,'candidate palettes:',len(P))
    print('feasible palette counts:',list(map(len,results)),'common:',len(set.intersection(*results)))
    print('motifs 1 and 2 common:',sorted(results[1]&results[2]),'DFS states:',nodes)
    print('joined graph vertices:',len(sides),'edges:',len(edges),'five-colour U,V:',U,V)
    print('PASS')

if __name__=='__main__':
    main()

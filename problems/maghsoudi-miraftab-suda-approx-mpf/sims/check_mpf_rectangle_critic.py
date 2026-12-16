#!/usr/bin/env python3
"""Independent integer adjacency-product replay for rectangular deletion."""
from itertools import combinations
from math import isqrt


def graph(n, edges):
    g = [0] * n
    for u, v in edges:
        assert 0 <= u < n and 0 <= v < n and u != v
        g[u] |= 1 << v
        g[v] |= 1 << u
    return g


def cliques_bridge(a, b):
    return graph(a+b, [*combinations(range(a), 2),
                       *combinations(range(a,a+b),2), (0,a)])


def bipartite_bridge(r):
    return graph(4*r, [(i,j) for s in (0,2*r)
                        for i in range(s,s+r) for j in range(s+r,s+2*r)]
                       + [(0,3*r)])


def is_connected(adj):
    seen, todo = 1, [0]
    while todo:
        u = todo.pop()
        new = adj[u] & ~seen
        seen |= new
        while new:
            bit = new & -new
            todo.append(bit.bit_length()-1)
            new ^= bit
    return seen == (1 << len(adj))-1


def replay(F,G,A,B, *, connected=False, min_degree=None, bipartition=None):
    # A and B are sets of deleted coordinate values, not masks of witnesses.
    W = [(i,j) for i in range(len(F)) for j in range(len(G))
         if not (i in A and j in B)]
    n = len(W)
    H, K, T = [0]*n,[0]*n,[0]*n
    for u,(i,j) in enumerate(W):
        for v,(k,l) in enumerate(W):
            f, g = (F[i] >> k)&1, (G[j] >> l)&1
            if f and j==l: H[u] |= 1 << v
            if g and i==k: K[u] |= 1 << v
            if f and g: T[u] |= 1 << v
    errors = []
    for u in range(n):
        for v in range(n):
            p = (H[u]&K[v]).bit_count()
            t = (T[u]>>v)&1
            assert p <= t, (W[u], W[v], p, t)
            if p != t: errors.append((W[u],W[v]))
    fc = [(i,k) for i in range(len(F)) if i not in A for k in A if F[i]>>k&1]
    gc = [(j,l) for j in B for l in range(len(G)) if l not in B and G[j]>>l&1]
    expected = {((i,j),(k,l)) for i,k in fc for j,l in gc}
    assert len(errors)==len(fc)*len(gc) and set(errors)==expected
    twice_edges = sum(x.bit_count() for x in T)
    assert twice_edges%2==0 and (twice_edges//2)%2 == (len(fc)*len(gc))%2
    if connected: assert is_connected(T)
    if min_degree is not None: assert min(x.bit_count() for x in T)>=min_degree
    if bipartition is not None:
        for u,(_,j) in enumerate(W):
            for v,(_,l) in enumerate(W):
                assert not (T[u]>>v&1) or bipartition(j)!=bipartition(l)
    return n*n, len(errors), min(x.bit_count() for x in T)


def all_graphs(n):
    edges=list(combinations(range(n),2))
    for mask in range(1<<len(edges)):
        yield graph(n,[e for i,e in enumerate(edges) if mask>>i&1])


def cuts(n):
    for mask in range(1,(1<<n)-1):
        yield {i for i in range(n) if mask>>i&1}


def main():
    cases=positions=0
    for fsize,gsize in [(2,2),(3,3),(4,3)]:
        for F in all_graphs(fsize):
            for G in all_graphs(gsize):
                for A in cuts(fsize):
                    for B in cuts(gsize):
                        p,_,_=replay(F,G,A,B)
                        cases+=1; positions+=p
    print(f'PASS arbitrary cuts: {cases} cases, {positions} ordered entries')
    cases=positions=0
    for r in range(3,13):
        p,e,m=replay(cliques_bridge(r,r),cliques_bridge(r,r),set(range(r)),set(range(r)),connected=True,min_degree=(r-1)**2)
        assert p==(3*r*r)**2 and e==1 and m==(r-1)**2
        cases+=1; positions+=p
        p,e,m=replay(cliques_bridge(r,r),bipartite_bridge(r),set(range(r)),set(range(2*r)),connected=True,min_degree=r*(r-1),bipartition=lambda j:(j//r)%2)
        assert p==(6*r*r)**2 and e==1 and m==r*(r-1)
        cases+=1; positions+=p
    for n in range(45,241):
        r=isqrt(n//5); d=r+n%r; c=(n-(2*r+1)*d)//r
        assert c>=r+1 and r*c+(2*r+1)*d==n
        p,e,m=replay(cliques_bridge(r+1,r),cliques_bridge(c,d),set(range(r+1)),set(range(c)),connected=True,min_degree=(r-1)**2)
        assert p==n*n and e==1
        cases+=1; positions+=p
    print(f'PASS explicit families: {cases} graphs, {positions} ordered entries')


if __name__=='__main__': main()

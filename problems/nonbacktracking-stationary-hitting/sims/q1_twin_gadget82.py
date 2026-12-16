#!/usr/bin/env python3
"""Exact rational diagnostics for A82's clique-replaced hypergraph theorem.

The analytic proof is all-order. The finite sweep is only a regression.
No external packages are required.
"""
from fractions import Fraction as Q
from itertools import combinations


def solve(A, b):
    n = len(b)
    W = [list(map(Q, row)) + [Q(v)] for row, v in zip(A, b)]
    for i in range(n):
        pivot = next(j for j in range(i, n) if W[j][i])
        W[i], W[pivot] = W[pivot], W[i]
        p = W[i][i]
        W[i] = [x / p for x in W[i]]
        for j in range(n):
            if i != j and W[j][i]:
                c = W[j][i]
                W[j] = [x - c*y for x, y in zip(W[j], W[i])]
    return [row[-1] for row in W]


def graph_from_blocks(N, k, blocks):
    adj = [set() for _ in range(N+k*len(blocks))]
    def add(u, v):
        adj[u].add(v)
        adj[v].add(u)
    for i, block in enumerate(blocks):
        gadget = range(N+i*k, N+(i+1)*k)
        for u, v in combinations(gadget, 2):
            add(u, v)
        for u in block:
            for v in gadget:
                add(u, v)
    return adj


def edge_marginals(adj):
    n = len(adj)
    d = list(map(len, adj))
    L = [[Q(0) for _ in range(n)] for _ in range(n)]
    edges = []
    for u in range(n):
        for v in adj[u]:
            if u < v:
                R = 1-Q(1,d[u])-Q(1,d[v])
                assert R > 0
                c = 1/R
                edges.append((u,v,c))
                L[u][u] += c
                L[v][v] += c
                L[u][v] -= c
                L[v][u] -= c
    grounded = [row[:-1] for row in L[:-1]]
    out = {}
    for u,v,c in edges:
        b = [Q(int(i==u)-int(i==v)) for i in range(n-1)]
        V = solve(grounded, b) + [Q(0)]
        out[u,v] = c*(V[u]-V[v])
    assert sum(out.values()) == n-1
    return out


def conditional_returns(adj, target):
    arcs = [(u,v) for u,ns in enumerate(adj) for v in ns if v != target]
    loc = {a:i for i,a in enumerate(arcs)}
    A = [[Q(int(i==j)) for j in range(len(arcs))] for i in range(len(arcs))]
    for i,(u,v) in enumerate(arcs):
        for w in adj[v]-{u,target}:
            A[i][loc[v,w]] -= Q(1,len(adj[v])-1)
    h = solve(A,[1]*len(arcs))
    return {v:1+h[loc[target,v]] for v in adj[target]}


def internal_p(k,r,d):
    E = r+k-1
    D = d*k
    R = 1-Q(1,E)-Q(1,D)
    R0 = 1-Q(2,E)
    return 2*R/(k*R+r*R0)


def scalar_sweep():
    found = []
    tested = 0
    for k in range(2,31):
        for r in range(2,41):
            for d in range(1,51):
                E,D = r+k-1,d*k
                if D < 3:
                    continue
                p = internal_p(k,r,d)
                h = Q(2,E)-p
                assert h > 0
                N = Q(2*r,D*(2*r+k-1))/h
                tested += 1
                if N >= r and N.denominator == 1:
                    found.append((k,r,d,int(N)))
                if k >= 3:
                    assert N < r
    assert found == [(2,2,3,2)]
    print('scalar parameter triples:', tested, 'exception:', found)


def main():
    scalar_sweep()
    G = graph_from_blocks(2,2,[(0,1)]*3)
    d = list(map(len,G)); m = sum(d)//2
    assert sorted(d)==[3]*6+[6]*2 and m==15
    p = edge_marginals(G)
    assert all(p[u,v]==Q(1,d[u])+Q(1,d[v])-Q(1,m) for u,v in p)
    for v in range(len(G)):
        assert set(conditional_returns(G,v).values()) == {Q(2*m,d[v])}
    print('exception: n=8, m=15, degrees 3^6 6^2, 15 edge marginals and 30 conditional returns PASS')
    # Formula for a nontrivial incidence pattern, not just repeated blocks.
    G = graph_from_blocks(4,3,list(combinations(range(4),2)))
    p = edge_marginals(G)
    for (u,v),z in p.items():
        if u>=4 and v>=4:
            assert z==internal_p(3,2,3)
    print('nontrivial K4-block incidence pattern: internal clique-edge formula PASS')

if __name__ == '__main__':
    main()

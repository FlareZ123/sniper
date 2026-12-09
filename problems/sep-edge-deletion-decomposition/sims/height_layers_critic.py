#!/usr/bin/env python3
"""Exact small-order regression for the height-layer half-open and shelling formulas.

Requires networkx. No floating point, no use of a triangulation package.
For each marked edge in a connected graph through n=5 with connected deletion,
construct a coherent boundary triangulation via signed tree bases and heights 2^j.
Check the two opposite perturbation counts, closed-face h-polynomials,
height-refining shelling, and the original Ehrhart identity independently.
"""
from collections import Counter
from itertools import combinations, product
from math import comb
import networkx as nx


def potential(n, edges, values):
    adj = [[] for _ in range(n)]
    for (u, v), a in zip(edges, values):
        adj[u].append((v, -a))
        adj[v].append((u, a))
    out = [None] * n
    out[-1] = 0
    stack = [n - 1]
    while stack:
        u = stack.pop()
        for v, a in adj[u]:
            if out[v] is None:
                out[v] = out[u] + a
                stack.append(v)
    assert all(x is not None for x in out)
    return out


def eval_root(a, r):
    return a[r[0]] - a[r[1]]


def dot(a, x):
    return sum(u * v for u, v in zip(a, x))


def tree_coeffs(n, S, x):
    # Coefficient of r=(u,v) is net charge on the u-side after deleting r.
    out = []
    for r in S:
        adj = [[] for _ in range(n)]
        for s in S:
            if s != r:
                u, v = s
                adj[u].append(v)
                adj[v].append(u)
        seen = {r[0]}
        stack = [r[0]]
        while stack:
            for v in adj[stack.pop()]:
                if v not in seen:
                    seen.add(v)
                    stack.append(v)
        assert r[1] not in seen
        out.append(sum(x[u] for u in seen))
    return out


def h_faces(facets, d):
    if not facets:
        return [0] * (d + 1)
    faces = {frozenset(c) for f in facets for k in range(d + 1)
             for c in combinations(f, k)}
    h = [0] * (d + 1)
    for f in faces:
        for j in range(d - len(f) + 1):
            h[len(f) + j] += (-1)**j * comb(d - len(f), j)
    return h


def ehrhart_h(n, edges):
    d = n - 1
    roots = []
    for u, v in edges:
        a = tuple((i == u) - (i == v) for i in range(d))
        roots.extend((a, tuple(-x for x in a)))
    pts = {(0,) * d}
    counts = [1]
    for _ in range(d):
        pts |= {tuple(a + b for a, b in zip(x, r)) for x in pts for r in roots}
        counts.append(len(pts))
    return [sum((-1)**j * comb(d + 1, j) * counts[k-j]
                for j in range(k + 1)) for k in range(d+1)]


def check(G, e):
    n = len(G)
    d = n - 1
    H = G.copy()
    H.remove_edge(*e)
    edges = list(H.edges())
    roots = [r for u, v in edges for r in ((u, v), (v, u))]
    weights = {r: 2**j for j, r in enumerate(roots)}
    v = [int(i == e[0]) - int(i == e[1]) for i in range(n)]
    simplices = []
    for T in combinations(edges, d):
        if not nx.is_tree(nx.Graph(T)) or len(set(sum((list(r) for r in T), []))) != n:
            continue
        for signs in product((False, True), repeat=d):
            S = tuple(r[::-1] if flip else r for r, flip in zip(T, signs))
            a = potential(n, S, [1]*d)
            if any(eval_root(a, r)>1 for r in roots):
                continue
            b = potential(n, S, [weights[r] for r in S])
            if any(eval_root(a, r)==1 and eval_root(b,r)>weights[r] for r in roots):
                continue
            assert all(eval_root(a,r)!=1 or eval_root(b,r)!=weights[r] or r in S for r in roots)
            p = dot(a,v)
            simplices.append((frozenset(S), a, b, p))
    assert simplices
    # Generic integer charge z: all proper nonempty cuts nonzero; dot products
    # with distinct integral facet potentials (last coordinate 0) distinguish.
    maxpot = max(abs(x) for _,a,b,_ in simplices for x in a+b)
    base = 2*maxpot+2
    z = [base**i for i in range(d)]
    z.append(-sum(z))
    # Order lexicographically by coefficients of alpha_eps(v + eta*z)
    # with 0 < eta << eps << 1; final tie impossible for distinct normals.
    order = sorted(simplices, key=lambda item:(item[3],dot(item[2],v),dot(item[1],z),dot(item[2],z)), reverse=True)
    keys = [(p,dot(b,v),dot(a,z),dot(b,z)) for _,a,b,p in order]
    assert len(set(keys))==len(keys)
    previous=[]
    for S, a, b, p in order:
        if previous:
            common = [S & U for U in previous]
            ridges = [r for r in common if len(r)==d-1]
            assert ridges and all(any(f <= r for r in ridges) for f in common)
        previous.append(S)
    plus, minus = Counter(), Counter()
    M = max(p for _,_,_,p in simplices)
    assert M >= 2
    for S,a,b,p in simplices:
        if p<2:
            continue
        S=tuple(S)
        c=tree_coeffs(n,S,v)
        zc=tree_coeffs(n,S,z)
        assert all(x in (-1,0,1) for x in c) and all(zc)
        assert sum(c)==p
        mp=sum(x<0 or (x==0 and y<0) for x,y in zip(c,zc))
        mm=sum(x<0 or (x==0 and y>0) for x,y in zip(c,zc))
        assert mp+mm==d-p
        plus[p,mp]+=1
        minus[p,mm]+=1
    rhs=[0]*(d+1)
    old=[0]*(d+1)
    for p in range(M,1,-1):
        h=h_faces([S for S,a,b,k in simplices if k>=p],d)
        layer=[x-y for x,y in zip(h,old)]
        assert layer==[plus[p,j] for j in range(d+1)]==[minus[p,j] for j in range(d+1)]
        assert all(layer[j]==(layer[d-p-j] if 0<=d-p-j<=d else 0) for j in range(d+1))
        for j,value in enumerate(layer):
            if value:
                for k in range(1,p):
                    rhs[j+k]+=2*value
        old=h
    hG=ehrhart_h(n,G.edges()); hH=ehrhart_h(n,H.edges())
    assert rhs==[a-b for a,b in zip(hG,hH)]
    return len(simplices),M-1


def main():
    cases=simplex_count=layers=0
    for G in nx.graph_atlas_g():
        if not 3<=len(G)<=5 or not nx.is_connected(G):
            continue
        bridges={frozenset(e) for e in nx.bridges(G)}
        for e in G.edges():
            if frozenset(e) in bridges:
                continue
            s,k=check(G,e)
            cases+=1; simplex_count+=s; layers+=k
    print(f'PASS: {cases} marked-edge cases, {simplex_count} coherent boundary simplices, {layers} height indices; exact shelling, both sign counts, h-polynomials, Ehrhart difference')

if __name__=='__main__':
    main()

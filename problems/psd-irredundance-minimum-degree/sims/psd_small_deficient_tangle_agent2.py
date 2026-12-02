#!/usr/bin/env python3
"""Exact diagnostics for the compact deficient-tangle witness (Agent 2)."""
from itertools import combinations


def clique(vertices):
    return {tuple(sorted(e)) for e in combinations(vertices, 2)}


def witness(r):
    q = r // 2 + 1
    h = r - q + 1
    C = set(range(q))
    D = list(range(q, q + r))
    a, b, w = range(q + r, q + r + 3)
    U = set(D[1:]) | {b, w}
    core = clique(C)
    tail = clique(U)
    triangle = clique({a, b, D[0]})
    rows = []
    for i, d in enumerate(D):
        support = C if i < h else {i - h, i - h + 1}
        rows.append({tuple(sorted((d, c))) for c in support})
    E = core | tail | triangle | set.union(*rows)
    V = C | set(D) | {a, b, w}
    S = set(D[1:]) | {a, b}
    F = V - C
    G = {v: set() for v in V}
    for u, v in E:
        G[u].add(v)
        G[v].add(u)
    return q, h, C, D, a, b, w, V, E, G, S, F, core, tail, triangle, rows


def components(G, W):
    W = set(W)
    while W:
        todo = [W.pop()]
        comp = set(todo)
        while todo:
            for v in G[todo.pop()] & W:
                W.remove(v)
                todo.append(v)
                comp.add(v)
        yield comp


def closure(G, S):
    B = set(S)
    while True:
        new = set()
        for K in components(G, set(G) - B):
            for v in B:
                hit = G[v] & K
                if len(hit) == 1:
                    new.update(hit)
        if not new:
            return B
        B |= new


def middle(E, A):
    return len(set().union(*map(set, A)) & set().union(*map(set, E - A)))


def test(r):
    q,h,C,D,a,b,w,V,E,G,S,F,core,tail,triangle,rows = witness(r)
    assert len(V) == r + r//2 + 4
    assert len(S) == r+1 and closure(G,S) == F
    assert closure(G,S-{a}) == F-{a,D[0]}
    assert closure(G,S-{b}) == S-{b}
    for d in D[1:]:
        assert closure(G,S-{d}) == (S-{d})|{D[0]}
    for x in C:
        assert a in closure(G,(S-{a})|{x})
    for x in F-S:
        assert x in closure(G,S)
    # Prefix cuts of a spine; local groups are independently supported.
    blocks = [core, rows[0]|triangle, *rows[1:], tail]
    A = set()
    for block in blocks[:-1]:
        A |= block
        assert middle(E,A) <= r+1
    for group in [core,tail,triangle,*rows]:
        assert len(set().union(*map(set,group))) <= r+1
    assert middle(E, rows[0]|triangle) <= r+1
    # Contract the special module; verify minimum degree and small cuts.
    M = {v: D[0] if v in {a,b,w} else v for v in V}
    H = {v: set() for v in C|set(D)}
    for u,v in E:
        u,v=M[u],M[v]
        if u != v:
            H[u].add(v)
            H[v].add(u)
    assert min(map(len,H.values())) >= r+1
    cuts=0
    if r<=8:
        for k in range(r+1):
            for Z in combinations(H,k):
                assert len(list(components(H,set(H)-set(Z)))) == 1
                cuts+=1
    return len(S),len(C),cuts


if __name__ == '__main__':
    p=x=c=0
    for r in range(2,81):
        a,b,d=test(r);p+=a;x+=b;c+=d
    print(f'PASS: 79 orders; {p} seed-deletion closures; {x} outside additions; {c} minor deletion cuts; all spine prefix/support bounds.')

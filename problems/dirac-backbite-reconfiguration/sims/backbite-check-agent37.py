#!/usr/bin/env python3
"""Exact reverse reachability, explicit n=10 obstruction, and block family checks."""
from collections import deque
from math import factorial

def canon(p):
    p = tuple(p)
    return min(p, p[::-1])

def edge(u, v):
    return tuple(sorted((u, v)))

def path_edges(p):
    return frozenset(edge(u, v) for u, v in zip(p, p[1:]))

def cycle_edges(p):
    return path_edges(p) | {edge(p[-1], p[0])}

def moves(p, E):
    for x in (p, p[::-1]):
        for i in range(2, len(x)):
            if edge(x[0], x[i]) in E:
                yield canon(x[:i][::-1] + x[i:])

def reachable(start, E):
    q = deque([canon(start)])
    seen = set(q)
    while q:
        p = q.popleft()
        for y in moves(p, E):
            if y not in seen:
                seen.add(y)
                q.append(y)
    return seen

def reverse_census(n):
    # Reverse exactly the moves which add a target-cycle edge in the forward direction.
    C = cycle_edges(tuple(range(n)))
    q = deque(canon(tuple((i + j) % n for j in range(n))) for i in range(n))
    seen = set(q)
    while q:
        p = q.popleft()
        for x in (p, p[::-1]):
            for i in range(2, n):
                if edge(x[i-1], x[i]) in C:
                    y = canon(x[:i][::-1] + x[i:])
                    if y not in seen:
                        seen.add(y)
                        q.append(y)
    assert len(seen) == factorial(n) // 2, (n, len(seen))
    return len(seen)

def ten_vertex():
    C = tuple(range(10))
    P = (3,4,0,1,2,7,8,9,5,6)
    E = cycle_edges(C) | path_edges(P)
    S = {canon(p) for p in (P,
        (1,0,4,3,2,7,8,9,5,6),
        (3,4,0,1,2,7,6,5,9,8),
        (1,0,4,3,2,7,6,5,9,8))}
    assert len(S) == 4
    assert all(path_edges(p) <= E for p in S)
    assert reachable(P, E) == S
    assert canon(C) not in S
    return len(E), len(S), len(reachable(C, E))

def block_family(k, ell):
    n = k*ell
    L = lambda i: (i % k)*ell
    R = lambda i: L(i)+ell-1
    f = lambda i: edge(R(i),L(i+1))
    b = lambda i: edge(R(i),L(i-1))
    a = lambda i: edge(L(i),L(i)+1)
    z = lambda i: edge(R(i)-1,R(i))
    internal = {edge(L(i)+j,L(i)+j+1) for i in range(k) for j in range(ell-1)}
    Cp = internal | {f(i) for i in range(k)}
    Cm = internal | {b(i) for i in range(k)}
    E = Cp | Cm
    expected = {frozenset(Cp-{e}) for e in Cp}
    for i in range(k):
        expected.add(frozenset(Cp-{f(i),a(i-1)}|{b(i)}))
        expected.add(frozenset(Cp-{f(i-2),z(i)}|{b(i)}))
        expected.add(frozenset(Cp-{f(i),a(i-1),z(i+2)}|{b(i),b(i+2)}))
    p = tuple(range(n))
    q = tuple(L(i)+j for i in [0]+list(range(k-1,0,-1)) for j in range(ell))
    assert cycle_edges(p)==Cp and cycle_edges(q)==Cm
    S=reachable(p,E); T=reachable(q,E)
    assert {path_edges(x) for x in S}==expected
    assert len(S)==len(T)==n+3*k
    assert not S&T
    adjacency=[[] for _ in range(n)]
    for u,v in E:
        adjacency[u].append(v); adjacency[v].append(u)
    all_paths=set()
    def dfs(p, used):
        if len(p)==n:
            all_paths.add(canon(p)); return
        for v in adjacency[p[-1]]:
            if not (used>>v)&1:
                dfs(p+(v,),used|(1<<v))
    for u in range(n): dfs((u,),1<<u)
    assert all_paths == S|T
    return len(S),len(T)

if __name__ == '__main__':
    for n in range(3,10): print('reverse census',n,reverse_census(n),flush=True)
    print('order ten:',ten_vertex(),flush=True)
    for k in range(4,11):
        for ell in (3,4): print('block family:',k,ell,block_family(k,ell),flush=True)

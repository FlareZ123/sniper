#!/usr/bin/env python3
"""Exact diagnostic for the split directed-grid skew-number-two family."""
from collections import deque


def grid(h):
    s, t = (0, 0), (h-1, h-1)
    cells = [(i, j) for i in range(h) for j in range(h)]
    R = {('r', v) for v in cells if v != t}
    C = {('c', v) for v in cells if v != s}
    E = {(('r', v), ('c', v)) for v in cells if v not in (s, t)}
    for i, j in cells:
        for u in [(i+1, j), (i, j+1)]:
            if u[0] < h and u[1] < h:
                E.add((('r', (i, j)), ('c', u)))
    path = [(i, 0) for i in range(h)] + [(h-1, j) for j in range(1, h)]
    M = {(('r', u), ('c', v)) for u, v in zip(path, path[1:])}
    M |= {(('r', v), ('c', v)) for v in cells if v not in path}
    return R, C, E, M, {('r', s), ('c', t)}


def subdivide(R, C, E, M, step):
    R, C = set(R), set(C)
    F, N = set(), set()
    for idx, (r, c) in enumerate(sorted(E, key=repr)):
        a, b = ('new-r', step, idx), ('new-c', step, idx)
        R.add(a); C.add(b)
        F.update([(r,b), (a,b), (a,c)])
        if (r,c) in M:
            N.update([(r,b), (a,c)])
        else:
            N.add((a,b))
    return R,C,F,N


def verify(R, C, E, M, seeds):
    assert R.isdisjoint(C) and len(R) == len(C)
    adj = {v:set() for v in R|C}
    for u,v in E:
        assert u in R and v in C
        adj[u].add(v); adj[v].add(u)
    assert all(2 <= len(a) <= 3 for a in adj.values())
    assert M <= E and {u for u,v in M} == R and {v for u,v in M} == C
    assert len(M) == len(R) == len(C)
    assert len(seeds & R) == len(seeds & C) == 1
    white = set(adj)-seeds
    deg = {v:len(a & white) for v,a in adj.items()}
    todo = deque(v for v in adj if deg[v] == 1)
    forces = 0
    while todo:
        u = todo.popleft()
        if deg[u] != 1: continue
        v, = adj[u] & white
        white.remove(v); forces += 1
        for w in adj[v]:
            deg[w] -= 1
            if deg[w] == 1: todo.append(w)
    assert not white and forces == len(adj)-2
    # Iterative articulation-point check, also establishes connectedness.
    root = next(iter(adj)); disc = {root:0}; low = {root:0}; parent = {}
    stack = [(root, iter(adj[root]))]; children = {root:0}; art = set()
    while stack:
        u, it = stack[-1]
        v = next(it, None)
        if v is None:
            stack.pop()
            if u == root:
                if children[u] > 1: art.add(u)
            else:
                p = parent[u]; low[p] = min(low[p],low[u])
                if p != root and low[u] >= disc[p]: art.add(p)
            continue
        if v not in disc:
            parent[v] = u; children[u] = children.get(u,0)+1
            disc[v] = low[v] = len(disc); children[v] = 0
            stack.append((v,iter(adj[v])))
        elif parent.get(u) != v:
            low[u] = min(low[u],disc[v])
    assert len(disc) == len(adj) and not art
    return len(adj), len(E), forces


def main():
    totals = [0,0,0]
    count = 0
    for h in (2,3,4,5,8,12,20):
        R,C,E,M,seeds = grid(h)
        assert len(R)+len(C) == 2*h*h-2
        assert sum(sum(v in e for e in E)==2 for v in R|C) == 4*h-2
        for step in range(3):
            vals = verify(R,C,E,M,seeds)
            totals = [a+b for a,b in zip(totals,vals)]; count += 1
            if step < 2: R,C,E,M = subdivide(R,C,E,M,step)
    print('PASS',count,'graphs;',totals[0],'vertices;',totals[1],'edges;',totals[2],'literal legal skew forces; all perfectly matched, 2-connected, degrees 2/3')

if __name__ == '__main__':
    main()

#!/usr/bin/env python3
"""Literal checks of bounded-discrepancy cyclic-only gap; standard Python."""
from itertools import combinations

for m in range(3, 31):
    C = [(t, i) for i in range(1, m+1) for t in ('a', 'b')]
    C += [(t, i) for i in range(1, m) for t in ('x', 'y')]
    rows = {v: {v} for v in C}
    for i in range(1, m+1):
        a,b = ('a', i), ('b', i)
        rows[a].add(b)
        rows[b].add(a)
        if i < m:
            x,y,an = ('x', i), ('y', i), ('a', i+1)
            rows[a] |= {x,y,an}
            rows[x].add(an)
            rows[y].add(an)
            if i < m-1:
                rows[x].add(('y', i+1))
                rows[y].add(('x', i+1))
    deg = {v: sum(v in r for r in rows.values()) for v in C}
    assert sum(abs(len(rows[v])-deg[v]) for v in C) == 10
    assert min(map(len,rows.values())) >= 2 and max(map(len,rows.values())) <= 5
    assert min(deg.values()) >= 2 and max(deg.values()) <= 5

    def close(S):
        W = set(C)-set(S)
        while True:
            old = len(W)
            for r in rows.values():
                z = r & W
                if len(z) == 1:
                    W -= z
            if len(W) == old:
                return not W

    assert close([('a',1),('x',1),('y',1)])
    assert close([('a',i) for i in range(1,m+1)])
    for j in range(1,m+1):
        W = {('a',j),('b',j)} | {(t,i) for i in range(1,j) for t in ('x','y')}
        assert all(len(r&W) != 1 for r in rows.values())
    for t in ('x','y'):
        W = {(t,1),('x',2),('y',2)} | {(u,j) for u in ('a','b') for j in (2,3)}
        assert all(len(r&W) != 1 for r in rows.values())
    if m <= 10:
        assert not any(close(s) for s in combinations(C,2))
print('PASS m=3..30 analytic witness checks; all pairs exhaustively tested m=3..10')

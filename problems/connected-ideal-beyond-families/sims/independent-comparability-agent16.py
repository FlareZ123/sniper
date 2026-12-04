#!/usr/bin/env python3
from itertools import combinations
from functools import lru_cache


def verify(n, edges, r):
    V = frozenset(range(n))
    A = {v: {u for u in V if (min(u, v), max(u, v)) in edges} for v in V}

    def connected(S):
        if not S:
            return False
        seen = {min(S)}
        while True:
            new = seen | (set().union(*(A[v] for v in seen)) & S)
            if new == seen:
                return seen == S
            seen = new

    R = tuple(map(frozenset, combinations(range(n), r)))
    F = frozenset(s for s in R if connected(s))
    D = frozenset(R) - F
    assert len(F) > 1
    assert all(any(s.isdisjoint(A[v] | {v}) for s in F) for v in V)
    assert all(s & t or any(A[v] & t for v in s) for s, t in combinations(F, 2))
    color = {}
    for v in sorted(V):
        if v in color:
            continue
        color[v] = 0
        todo = [v]
        while todo:
            u = todo.pop()
            for w in A[u]:
                if w not in color:
                    color[w] = 1 - color[u]
                    todo.append(w)
                assert color[w] != color[u]
    sub = tuple(map(frozenset, combinations(range(n), r - 1)))

    @lru_cache(None)
    def eliminate(C):
        if not C:
            return ()
        for e in sub:
            star = frozenset(s for s in C if e <= s)
            if not star:
                continue
            N = frozenset().union(*star)
            if any(s <= N and s not in C for s in R):
                continue
            ans = eliminate(C - star)
            if ans is not None:
                return (e,) + ans
        return None

    seq = eliminate(D)
    assert seq is not None
    remaining = set(D)
    for e in seq:
        star = {s for s in remaining if e <= s}
        assert star
        N = frozenset().union(*star)
        assert all(frozenset(q) in remaining for q in combinations(sorted(N), r))
        remaining -= star
    assert not remaining
    order = []
    todo = set(F)
    while todo:
        for g in sorted(todo, key=lambda s: sum(1 << v for v in s)):
            singleton_diffs = set().union(*(h - g for h in order if len(h-g)==1))
            if all((h-g) & singleton_diffs for h in order):
                order.append(g)
                todo.remove(g)
                break
        else:
            raise AssertionError('greedy shelling stuck')
    assert len(order) == len(F) and set(order) == set(F)
    for i, g in enumerate(order):
        for h in order[:i]:
            assert any(len(k-g)==1 and k-g <= h-g for k in order[:i])
    label = lambda s: ''.join(map(str, sorted(s)))
    print('n=',n,'m=',len(edges),'r=',r,'connected=',len(F),'disconnected=',len(D),'steps=',len(seq),sep='')
    print('elimination:', ' '.join(map(label,seq)))
    print('linear quotient order:', ' '.join(map(label,order)))
    print('PASS')


if __name__ == '__main__':
    author = {(0,6),(0,7),(1,5),(1,7),(2,6),(3,5),(3,7),(4,5),(4,6)}
    new = {(0,1),(1,2),(2,3),(3,4),(4,5),(0,5),(0,6),(3,7)}
    verify(8, author, 4)
    verify(8, new, 4)

#!/usr/bin/env python3
"""Exact finite regression of the sequential pairwise-cap law; standard library."""
from collections import Counter, defaultdict
from fractions import Fraction as F
from functools import lru_cache
from itertools import permutations
from math import perm, prod


def make_profile(d, edges):
    n = max(max(e) for e in edges) + 1
    rows = [[] for _ in range(n)]
    for c, (i, j) in enumerate(edges):
        assert i != j
        rows[i].append(c)
        rows[j].append(c)
    order = sorted(range(n), key=lambda i: -len(rows[i]))
    rows = [rows[i] for i in order]
    c = len(edges)
    for row in rows:
        while len(row) < d:
            row.append(c)
            c += 1
    return tuple(tuple(r) for r in rows)


def check_profile(d, edges):
    assert len(edges) < d
    rows = make_profile(d, edges)
    n, P = len(rows), len(edges)
    backs = [{c:j for j in range(i) for c in rows[i] if c in rows[j]}
             for i in range(n)]
    priv = [sum(c >= P for c in row) for row in rows]
    perms = list(permutations(range(d)))

    @lru_cache(None)
    def law(i, desigs):
        L = rows[i]
        a = dict(desigs)
        m = Counter(a.values())
        M = [[F(1,d) for j in range(d)] for c in L]
        free = [r for r,c in enumerate(L) if c not in a]
        forward = [c for c in L if c < P and c not in a]
        for r,c in enumerate(L):
            if c in a:
                j0 = a[c]
                for j in range(d):
                    if j != j0:
                        t = F(m[j], d*max(m[j],m[j0]))
                        M[r][j] -= t
                        M[r][j0] += t
        assert all(sum(row) == 1 for row in M)
        assert all(sum(row[j] for row in M) == 1 for j in range(d))
        assert min(min(row) for row in M) >= 0
        out = defaultdict(F)
        while any(M[0]):
            pm = next(pm for pm in perms if all(M[r][j] > 0 for r,j in enumerate(pm)))
            wt = min(M[r][j] for r,j in enumerate(pm))
            for r,j in enumerate(pm):
                M[r][j] -= wt
            board = [-i-1]*d
            for r,c in enumerate(L):
                if c in a:
                    board[pm[r]] = c
            fl = [pm[r] for r in free]
            # Uniform free-name symmetry; private identities marginalized.
            for labels in permutations(fl, len(forward)):
                b = board.copy()
                for j,c in zip(labels, forward):
                    b[j] = c
                out[tuple(b)] += wt/perm(len(fl),len(forward))
        assert sum(out.values()) == 1
        return tuple(out.items())

    D = defaultdict(F)
    count, mass = 0, F(0)
    def dfs(X,p):
        nonlocal count,mass
        i = len(X)
        if i == n:
            count += 1
            mass += p
            for j in range(d):
                col = tuple(row[j] for row in X)
                if len(set(col)) == n:
                    # Common uniform label and independent private identities.
                    weight = p/(d*prod(priv[-c-1] for c in col if c < 0))
                    D[frozenset(col)] += weight
            return
        desigs = tuple(sorted((c,X[j].index(c)) for c,j in backs[i].items()))
        for y,q in law(i,desigs):
            dfs(X+[y],p*q)
    dfs([tuple(c if c < P else -1 for c in rows[0])],F(1))
    assert mass == 1
    maxratio = max(D.values(),default=F(0))*d**n
    assert maxratio <= 1, (d,edges,maxratio)
    return count,len(D),maxratio,law.cache_info().currsize


if __name__ == "__main__":
    cases = [
        (3,[(0,1),(0,1)],(3,5,1,1)),
        (4,[(0,1),(1,2),(2,0)],(45,14,1,5)),
        (5,[(0,1),(0,1),(1,2),(2,0)],(60,22,1,6)),
        (5,[(0,1),(1,2),(2,3),(3,0)],(1920,37,1,11)),
        (6,[(0,1),(1,2),(2,0),(1,3),(3,0)],(4084,59,1,13)),
        (6,[(0,1),(0,1),(1,2),(2,0),(1,3)],(702,54,1,8)),
        (7,[(0,1),(0,1),(1,2),(1,2),(2,0),(2,0)],(1013,63,1,43)),
        (5,[(0,1),(0,1),(2,3),(2,3)],(392,25,1,22)),
        (6,[(0,1),(0,1),(1,2),(2,3),(2,3)],(3480,55,1,32)),
    ]
    for d,edges,expected in cases:
        got = check_profile(d,edges)
        assert got == expected, (got,expected)
        print(d,edges,got)
    print("PASS")

#!/usr/bin/env python3
"""Exact finite regression for the analytic pseudoforest theorem; no external packages."""
from collections import Counter
from fractions import Fraction
from math import comb
import sys


def iter_boards(m, n):
    def rec(L, U, l, u):
        if len(L) == m:
            yield tuple(L), tuple(U)
            return
        for a in range(l, n+1):
            for b in range(max(a,u), n+1):
                yield from rec(L+[a], U+[b], a, b)
    yield from rec([], [], 0, 0)


def check_board(m, n, L, U):
    d = m+n
    edges = [(i,j) for i in range(m) for j in range(L[i], U[i])]
    if len(edges)>d:
        return None
    par = list(range(d))
    def root(x):
        while par[x] != x:
            par[x] = par[par[x]]
            x = par[x]
        return x
    for i,j in edges:
        par[root(i)] = root(m+j)
    v = Counter(root(i) for i in range(d))
    e = Counter(root(i) for i,j in edges)
    if any(e[k]>v[k] for k in v):
        return None
    w = [1]+[0]*m
    end = []
    for a,b in edges:
        cur = [0,1]+[0]*(m-1)
        for (i,j),prev in zip(edges,end):
            if i<a and j<b:
                for s in range(2,m+1):
                    cur[s] += prev[s-1]
        end.append(cur)
        for s in range(1,m+1):
            w[s] += cur[s]
    D = d-1
    lin = sum(((-1)**s*Fraction(x,comb(D,s)) for s,x in enumerate(w) if x),Fraction(0))
    assert lin>=0,(m,n,L,U,w)
    if len(edges)==d:
        assert d>=4
        bound = Fraction(w[2],comb(D,2))-(Fraction(w[3],comb(D,3)) if m>=3 else 0)-Fraction(1,D)
        assert bound>=0,(m,n,L,U,w,bound)
        assert (bound==0)==(d==4)
    star = (len(edges)==d-1 and d>=2 and
            (any(sum(i==a for i,j in edges)==d-1 for a in range(m)) or
             any(sum(j==b for i,j in edges)==d-1 for b in range(n))))
    square = d==4 and len(edges)==4
    assert (lin==0)==(star or square),(m,n,L,U,w,lin,star,square)
    p = [0]*(d+1)
    for s,x in enumerate(w):
        if not x:
            continue
        f = [1]
        for c in range(-s,d-s):
            g = [0]*(len(f)+1)
            for i,z in enumerate(f):
                g[i] += c*z
                g[i+1] += z
            f = g
        for i,z in enumerate(f):
            p[i] += x*z
    assert all(z>=0 for z in p),(m,n,L,U,w,p)
    return len(edges)==d,lin==0


def main(N=12):
    total = Counter()
    for d in range(1,N+1):
        counts = Counter()
        for m in range(d//2+1):
            for L,U in iter_boards(m,d-m):
                counts["boards"] += 1
                r = check_board(m,d-m,L,U)
                if r is not None:
                    counts["pseudoforest"] += 1
                    counts["all-unicyclic"] += r[0]
                    counts["zero linear"] += r[1]
        total.update(counts)
        print(d,dict(counts),flush=True)
    print("total",dict(total))


if __name__=="__main__":
    main(int(sys.argv[1]) if len(sys.argv)>1 else 12)

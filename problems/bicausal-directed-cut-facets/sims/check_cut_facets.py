#!/usr/bin/env python3
"""Exact directed-cut facet certificates for Baumeler--Tselentis--Wolf."""
from fractions import Fraction
from itertools import combinations
from math import gcd, lcm

def arcs(n):
    return [(u, v) for u in range(n) for v in range(n) if u != v]

def cut_rows(n, edges):
    return [[int(bool(s & (1 << u)) and not bool(s & (1 << v)))
             for u, v in edges] for s in range(1, (1 << n)-1)]

def rank(rows):
    pivots = {}
    for row in rows:
        x = list(map(Fraction, row))
        for j in sorted(pivots):
            c = x[j]
            if c:
                x = [a-c*b for a,b in zip(x,pivots[j])]
        j = next((i for i,a in enumerate(x) if a), None)
        if j is not None:
            pivots[j] = [a/x[j] for a in x]
    return len(pivots)

def certificate(n, edges, c, rhs):
    assert len(edges) == len(set(edges)) == len(c)
    assert all(0 <= u < n and 0 <= v < n and u != v for u,v in edges)
    assert rhs > 0 and min(c) > 0
    rows = cut_rows(n, edges)
    sums = [sum(a*b for a,b in zip(row,c)) for row in rows]
    assert min(sums) == rhs, (n,edges,c,rhs,min(sums))
    tight = [row for row,s in zip(rows,sums) if s == rhs]
    assert rank(tight) == len(edges), (n,edges,c,rhs)
    return len(tight)

def cylinder(k,r):
    assert k >= 2 and r >= 2
    p = [(g*r+t,g*r+(t+1)%r) for g in range(k) for t in range(r)]
    q = [(g*r+t,((g+1)%k)*r+((t+(k+1 if g==k-1 else 0))%r))
         for g in range(k) for t in range(r)]
    return k*r, p+q, [r-1]*len(p)+[1]*len(q), r

def wedge(blocks):
    # Glue vertex 0 of each block, leaving all other vertices distinct.
    D = lcm(*(b[3] for b in blocks))
    n = 1; E=[]; w=[]
    for ni,ei,ci,di in blocks:
        def relabel(v): return n+v-1 if v else 0
        E.extend([(relabel(u),relabel(v)) for u,v in ei])
        w.extend([c*(D//di) for c in ci]); n+=ni-1
    assert gcd(*w,D) == 1
    return n,E,w,D

def exact_small_three():
    n=3; E=arcs(n); d=len(E); R=cut_rows(n,E)
    augmented = [(row,1) for row in R] + [([int(i==j) for j in range(d)],0) for i in range(d)]
    def solve(rows):
        m=[list(map(Fraction,a))+[Fraction(b)] for a,b in rows]
        for i in range(d):
            j=next((j for j in range(i,d) if m[j][i]),None)
            if j is None: return None
            m[i],m[j]=m[j],m[i]; p=m[i][i]; m[i]=[x/p for x in m[i]]
            for j in range(d):
                if j!=i and m[j][i]:
                    p=m[j][i]; m[j]=[x-p*y for x,y in zip(m[j],m[i])]
        return tuple(row[-1] for row in m)
    V=set()
    for idx in combinations(range(len(augmented)),d):
        x=solve([augmented[i] for i in idx])
        if x is not None and min(x)>=0 and all(sum(a*b for a,b in zip(r,x))>=1 for r in R):
            V.add(x)
    assert len(V)==5 and all(set(x)<={0,1} for x in V)
    return len(V)

if __name__ == '__main__':
    runs=0; tight=0
    for k in range(2,7):
        for r in range(2,9):
            if k*r<=16:
                t=certificate(*cylinder(k,r)); runs+=1; tight+=t
    for blocks in [[cylinder(2,2),(2,[(0,1),(1,0)],[1,1],1)],
                   [cylinder(2,2),cylinder(2,3)],
                   [cylinder(2,2),cylinder(2,3),cylinder(2,4)]]:
        b=wedge(blocks); t=certificate(*b); runs+=1; tight+=t
    print('PASS',runs,'exact certificates,',tight,'tight cut rows; B3 vertices',exact_small_three())

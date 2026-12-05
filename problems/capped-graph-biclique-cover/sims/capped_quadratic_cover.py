#!/usr/bin/env python3
"""Independent executable construction/check of the A14 capped cover theorem.
Enumerate all ordered capped graphs through n=6 and seeded samples up to n=64.
The output is supporting evidence, not the proof of the asymptotic theorem.
"""
from collections import defaultdict
from random import Random
import argparse


def capped_extensions(rows, j):
    # rows[i] is the bitset of right neighbors already present, all < j.
    # If r is selected, every i<r with an edge i-t, r<t<j is forced.
    pred = [sum(1 << i for i in range(r) if rows[i] >> (r + 1))
            for r in range(j)]
    for mask in range(1 << j):
        if all(not (mask >> r & 1) or pred[r] & ~mask == 0
               for r in range(j)):
            yield [rows[i] | ((mask >> i & 1) << j) for i in range(j)] + [0]


def all_capped(n):
    def rec(rows):
        if len(rows) == n:
            yield rows
        else:
            for nxt in capped_extensions(rows, len(rows)):
                yield from rec(nxt)
    yield from rec([])


def random_capped(n, rng):
    rows = []
    for j in range(n):
        mask = 0
        p = rng.random()
        for r in reversed(range(j)):
            if rng.random() < p:
                mask |= 1 << r
            if mask >> r & 1:
                for i in range(r):
                    if rows[i] >> (r + 1):
                        mask |= 1 << i
        rows = [rows[i] | ((mask >> i & 1) << j) for i in range(j)] + [0]
    return rows


def ancestors(a, b, x, side=None):
    while b-a > 1:
        m = (a+b)//2
        right = x >= m
        if side is None or right == side:
            yield (a,b)
        if right:
            a = m
        else:
            b = m


def canonical(a,b,l,r):
    # All intervals half-open. [l,r) lies in [a,b).
    if l >= b or r <= a or l >= r:
        return
    if l <= a and b <= r:
        yield a,b
        return
    m = (a+b)//2
    yield from canonical(a,m,l,r)
    yield from canonical(m,b,l,r)


def all_nodes(a,b,x):
    yield from ancestors(a,b,x)
    yield x,x+1


def cover(rows):
    n = len(rows)
    N = 1 << max(0,(n-1).bit_length())
    rows = rows+[0]*(N-n)
    h = N.bit_length()-1
    bicliques = []
    counts = [0]*N
    
    def edge(i,j):
        return bool(rows[i] >> j & 1)
    def emit(S,T):
        if S and T:
            assert not set(S)&set(T)
            bicliques.append((tuple(S),tuple(T)))
            for i in S: counts[i]+=1
            for j in T: counts[j]+=1
    def cut(a,b):
        if b-a <= 1:
            return
        m = (a+b)//2
        f = {i: next((j for j in range(m,b) if edge(i,j)), None)
             for i in range(a,m)}
        r = {j: next((i for i in range(m-1,a-1,-1) if edge(i,j)),None)
             for j in range(m,b)}
        ell = {i: max([i]+[t-1 for t in range(i+1,m) if edge(i,t)])
               for i in range(a,m)}
        p = {j: min([j]+[t+1 for t in range(m,j) if edge(t,j)])
             for j in range(m,b)}
        # Left forced: row interval and query point r_j.
        X,Y = defaultdict(list),defaultdict(list)
        for i in range(a,m):
            for B in canonical(a,m,i,ell[i]+1): X[B].append(i)
        for j in range(m,b):
            if r[j] is not None:
                for B in all_nodes(a,m,r[j]): Y[B].append(j)
        for B in X.keys() & Y.keys(): emit(X[B],Y[B])
        # Right forced: query point f_i and column interval.
        X,Y = defaultdict(list),defaultdict(list)
        for i in range(a,m):
            if f[i] is not None:
                for C in all_nodes(m,b,f[i]): X[C].append(i)
        for j in range(m,b):
            for C in canonical(m,b,p[j],j+1): Y[C].append(j)
        for C in X.keys() & Y.keys(): emit(X[C],Y[C])
        # Residual (possibly overlaps forced cover): two independently filtered
        # dyadic comparison partitions.
        X,Y = defaultdict(list),defaultdict(list)
        for i in range(a,m):
            if f[i] is None: continue
            Bs = [B for B in ancestors(a,m,i,False) if B[1]-1 > ell[i]]
            old = ell[i]-i+1
            new = max([1]+[t-i for t in range(i+1,b) if edge(i,t)])
            assert len(Bs) <= new.bit_length()-old.bit_length()+1
            for B in Bs:
                for C in ancestors(m,b,f[i],False): X[B,C].append(i)
        for j in range(m,b):
            if r[j] is None: continue
            Cs = [C for C in ancestors(m,b,j,True) if C[0] < p[j]]
            old = j-p[j]+1
            new = max([1]+[j-t for t in range(a,j) if edge(t,j)])
            assert len(Cs) <= new.bit_length()-old.bit_length()+1
            for C in Cs:
                for B in ancestors(a,m,r[j],True): Y[B,C].append(j)
        for key in X.keys() & Y.keys(): emit(X[key],Y[key])
        cut(a,m); cut(m,b)
    cut(0,N)
    got = [0]*N
    for S,T in bicliques:
        mask = sum(1 << j for j in T)
        for i in S:
            assert all(i<j for j in T)
            assert mask & ~rows[i] == 0, ('false positive',i,S,T)
            got[i] |= mask
    assert got==rows, ('missing edge',rows,got)
    # Loose explicit bound: two point-interval families (<=4h+4 at each
    # cut), plus residual membership <= 2h^2 for each orientation.
    assert max(counts,default=0) <= 8*h*h+4*h
    return sum(counts),max(counts,default=0)


def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--exhaustive',type=int,default=6)
    ap.add_argument('--samples',type=int,default=100)
    args=ap.parse_args()
    for n in range(1,args.exhaustive+1):
        total=0; mx=0
        for rows in all_capped(n):
            w,_=cover(rows); total+=1; mx=max(mx,w)
        print(f'n={n}: all {total} capped graphs passed; max constructed weight={mx}',flush=True)
    rng=Random(20261205)
    for n in (7,8,16,32,64):
        mx=0
        for _ in range(args.samples):
            w,_=cover(random_capped(n,rng)); mx=max(mx,w)
        print(f'n={n}: {args.samples} seeded samples passed; max constructed weight={mx}',flush=True)

if __name__=='__main__': main()

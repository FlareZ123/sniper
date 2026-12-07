#!/usr/bin/env python3
"""Exact certificate for two-endpoint MAK rank codes; standard library only."""
from itertools import permutations, product, combinations
from collections import Counter

def mak(w):
    return sum(1 + sum(x < w[i] for x in w[i+2:])
               + sum(x < w[i+1] for x in w[:i])
               for i in range(len(w)-1) if w[i] > w[i+1])

def digit(x, remaining, c, mode):
    m = len(remaining)
    if not m:
        return 0
    t = sum(y < x for y in remaining)
    k = 1 + sum(y < c for y in remaining)
    s,l,h = mode
    if t < k:
        return (m+1-k if s else 0) + (k-1-t if l else t)
    return (0 if s else k) + (m-t if h else t-k)

def F(w, L, R):
    if len(w) <= 1:
        return 0
    first = digit(w[0], w[1:], w[1], L)
    if len(w) == 2:
        return first
    return mak(w[1:-1]) + first + digit(w[-1], w[1:-1], w[-2], R)

def std(w):
    return tuple(1+sum(y<x for y in w) for x in w)

ROWS = [
    ("1234",3,0), ("1423",12,1), ("12354",-2,1),
    ("12453",-12,2), ("12534",12,2), ("51234",-2,1),
    ("51243",-12,2), ("123456",5,0), ("123465",2,1),
    ("123564",12,2), ("123645",-14,3), ("126345",2,3),
    ("145623",6,1), ("156234",2,2), ("162345",-4,3),
    ("612345",2,1), ("612354",12,2),
]
L0, R0 = (0,0,1), (1,1,0)

def pattern_count(w, p, mask):
    k = len(p)
    n = len(w)
    result = 0
    for inds in combinations(range(n), k):
        if mask & 1 and inds[0] != 0:
            continue
        if mask & (1<<k) and inds[-1] != n-1:
            continue
        if any(mask & (1<<i) and inds[i] != inds[i-1]+1
               for i in range(1,k)):
            continue
        if std(tuple(w[i] for i in inds)) == p:
            result += 1
    return result

def main():
    rows = [(tuple(map(int,w)),a,b) for w,a,b in ROWS]
    assert all(F(w,L0,R0)==b for w,a,b in rows)
    assert sum(a*b for w,a,b in rows)==-2
    dots=[]
    for k in range(1,5):
        for p in permutations(range(1,k+1)):
            for mask in range(1<<(k+1)):
                d=sum(a*pattern_count(w,p,mask) for w,a,b in rows)
                assert d>=0,(p,mask,d)
                dots.append(d)
    assert len(dots)==884 and min(dots)==0 and max(dots)==233
    assert sum(d>0 for d in dots)==221
    modes=list(product(range(2),repeat=3))
    for m in range(1,17):
        for k in range(1,m+1):
            for mode in modes:
                outputs=[]
                for x in range(1,m+2):
                    v=tuple(y for y in range(1,m+2) if y!=x)
                    outputs.append(digit(x,v,v[k-1],mode))
                assert sorted(outputs)==list(range(m+1))
    w4=list(permutations(range(1,5)))
    assert len({tuple(F(w,L,R) for w in w4)
                for L in modes for R in modes})==64
    for n in range(1,8):
        words=list(permutations(range(1,n+1)))
        target=Counter(sum(w[i]>w[j] for i in range(n)
                           for j in range(i+1,n)) for w in words)
        assert all(Counter(F(w,L,R) for w in words)==target
                   for L in modes for R in modes)
    print("PASS 884 exact separating columns; 221 positive, max 233; F=-2")
    print("PASS 1088 conditional rank maps; 64 distinct S4 signatures; S1..S7 all 64")

if __name__=="__main__":
    main()

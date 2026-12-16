#!/usr/bin/env python3
"""Literal closure versus positive-variation DP and SCC-block compiler."""
from itertools import combinations
from random import Random

def deficiency(rows, n):
    allm = (1 << n) - 1
    for k in range(n + 1):
        for seed in combinations(range(n), k):
            white = allm ^ sum(1 << x for x in seed)
            while white:
                before = white
                for row in rows:
                    w = row & white
                    if w and w & (w-1) == 0:
                        white ^= w
                if white == before:
                    break
            if not white:
                return k
    raise AssertionError('all columns can be seeded')

def variations(rows):
    n = len(rows)
    allm = (1 << n)-1
    assert all(r >> i & 1 for i, r in enumerate(rows))
    f = [sum(bool(rows[i] & (allm ^ s)) for i in range(n) if s >> i & 1) for s in range(allm + 1)]
    v = [0] + [n+1]*allm
    w = v.copy()
    for s in range(1, allm+1):
        for i in range(n):
            if s >> i & 1:
                t = s ^ (1 << i)
                v[s] = min(v[s], v[t] + max(0, f[s]-f[t]))
                w[s] = min(w[s], max(w[t], f[s]))
    return v[-1], w[-1]

def block(rows, n):
    # One 2-cycle per row vertex and per column vertex.
    m = len(rows)
    a = [3 << (2*i) for i in range(m+n) for _ in range(2)]
    for i, r in enumerate(rows):
        for j in range(n):
            if r >> j & 1:
                a[2*i] |= 1 << (2*(m+j))
    return a

def check():
    count=0
    for n in range(1,5):
        arcs=[(i,j) for i in range(n) for j in range(n) if i!=j]
        for mask in range(1<<len(arcs)):
            a=[1<<i for i in range(n)]
            for k,(i,j) in enumerate(arcs):
                if mask>>k&1:a[i]|=1<<j
            b=deficiency(a,n)
            v,w=variations(a)
            assert b==v and w<=b,(a,b,v,w)
            count+=1
    rng=Random(20261205)
    for n in range(5,9):
        for _ in range(100):
            a=[(1<<i)|rng.randrange(1<<n) for i in range(n)]
            b=deficiency(a,n)
            v,w=variations(a)
            assert b==v and w<=b
            count+=1
    print('variation vs literal seed optimum:',count)
    bc=0
    for m,n in [(1,1),(1,3),(2,2),(2,3),(3,2),(3,3)]:
        cases=range(1<<(m*n)) if m*n<=6 else rng.sample(range(1<<(m*n)),64)
        for mask in cases:
            a=[(mask>>(i*n))&((1<<n)-1) for i in range(m)]
            b=deficiency(a,n)
            ur=n-b
            g=block(a,n)
            assert deficiency(g,len(g))==m+n-ur,(m,n,a,ur)
            bc+=1
    print('exact SCC-block compiler:',bc)
    for m in range(1,6):
        # Cyclic ring of hub and two-vertex blocks: 2-in/out regular,
        # exact one-sided deficiency m+1.
        a=[1<<i for i in range(3*m)]
        for i in range(m):
            h,x,y=3*i,3*i+1,3*i+2
            h2=3*((i+1)%m)
            a[h]|=(1<<x)|(1<<y)
            a[x]|=(1<<y)|(1<<h2)
            a[y]|=(1<<x)|(1<<h2)
        assert deficiency(a,len(a))==m+1
    print('regular strong width-two family: m=1..5 PASS')
if __name__=='__main__':check()

#!/usr/bin/env python3
"""Exact finite structural diagnostic for the Director bilinear blow-up.
The all-L lower bounds are analytical; this is not exhaustive domination search.
"""
from itertools import combinations
from collections import deque

def mate(x):
    first = next(i for i in range(6) if x >> i & 1)
    bits = [(x >> i) & 1 for i in range(6)]
    i = first + 1
    while i + 1 < 6:
        bits[i], bits[i + 1] = bits[i + 1], bits[i]
        i += 2
    if i < 6:
        bits[i] ^= 1
    return sum(b << i for i, b in enumerate(bits))

def dot(x, y):
    return (x & y).bit_count() & 1

def main():
    assert sorted(mate(x) for x in range(1,64)) == list(range(1,64))
    assert all(mate(mate(x)) == x and dot(x,mate(x)) for x in range(1,64))
    assert all(sum(dot(x,y) for y in range(1,64)) == 32 for x in range(1,64))
    # Every collection of <=3 vectors has at least seven nonzero
    # orthogonal vectors (even if some vectors are dependent).
    rank_checks = 0
    for a in range(4):
        for xs in combinations(range(1,64),a):
            annihilator = sum(all(not dot(x,y) for x in xs) for y in range(1,64))
            assert annihilator >= (1 << (6-a))-1
            rank_checks += 1
    for L in range(1,1001):
        t = 8*L
        m = t*(t-1)//2
        h = 2+2*L*(t-1)
        assert 0 < h <= m
        assert 2+32*m-h == 126*L*(t-1)
        assert 3*(12*L-1)>2*(16*L)
    # Construct exact L=1 graph (bitset adjacency; no duplicate insertions).
    t=8
    pairs=list(combinations(range(t),2))
    m=len(pairs)
    h=16
    N=t+126*m
    adj=[0]*N
    def add(a,b):
        assert a != b and not ((adj[a]>>b)&1)
        adj[a] |= 1<<b
        adj[b] |= 1<<a
    def z(side,x,i):
        return t+(side*63+x-1)*m+i
    for side in range(2):
        for x in range(1,64):
            for i,(a,b) in enumerate(pairs):
                add(a,z(side,x,i)); add(b,z(side,x,i))
    for x in range(1,64):
        for y in range(1,64):
            if dot(x,y):
                for i in range(m):
                    for j in range(m):
                        if y==mate(x) and (j-i)%m<h:
                            continue
                        add(z(0,x,i),z(1,y,j))
    assert N==3536 and all(a.bit_count()==882 for a in adj)
    # The insertion routine checks loops/duplicates and constructs symmetric edges.
    visited=1
    todo=deque([0])
    while todo:
        a=todo.popleft()
        new=adj[a]&~visited
        visited |= new
        while new:
            bit=new & -new
            todo.append(bit.bit_length()-1)
            new ^= bit
    assert visited.bit_count()==N
    # Total domination upper labeling: seven cores plus four pair vertices.
    mask=(1<<(t-1))-1
    for a in range(0,t,2):
        mask |= 1<<z(0,1,pairs.index((a,a+1)))
    assert mask.bit_count()==11 and all(a&mask for a in adj)
    # DR upper labeling: all cores have value two, all others zero.
    core=(1<<t)-1
    assert all((adj[v]&core).bit_count()==2 for v in range(t,N))
    assert 2*core.bit_count()==16
    print(f"PASS: {rank_checks} annihilator checks; 1000 parameter checks; N={N}, degree=882, connected; exhibited gamma_t<=11, gamma_dR<=16. Lower bounds analytic.")

if __name__=="__main__":
    main()

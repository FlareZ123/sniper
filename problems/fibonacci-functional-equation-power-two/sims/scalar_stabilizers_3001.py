#!/usr/bin/env python3
"""Exact scalar-stabilizer exclusion for P2548 at p=3001; Python 3.10+."""
from collections import Counter
from math import isqrt, gcd
P, A, B, G = 3001, 123, 2879, 14
assert all(P % k for k in range(2, isqrt(P)+1))
assert all((a*a-a-1) % P == 0 for a in (A,B)) and A != B
E = {pow(G,i,P): i for i in range(P-1)}
assert len(E) == P-1

def order(a):
    return (P-1) // gcd(E[a], P-1)
assert order(A) == order(B) == 100
assert order(A*pow(B,-1,P)%P) == 25
assert order(pow(A,25,P)) == 4

def instance(ell):
    n = (P-1)//(4*ell)
    masks, anchors = Counter(), set()
    for i in range(120):
        r = pow(G,i,P)
        xs = [(pow(A,t,P)+r*pow(B,t,P))%P for t in range(25)]
        if 0 in xs: continue
        q = [E[x]%n for x in xs]
        if len(set(q)) != 25: continue
        anchors.add(sum(1<<j for j in q))
        for u in range(n):
            masks[sum(1<<((j+u)%n) for j in q)] += 1
    block_size = len({E[pow(A,t,P)]%n for t in range(100)})
    pure = {sum(1<<((E[pow(A,t,P)]+u)%n) for t in range(block_size))
            for u in range(n)}
    assert sum(x.bit_count() for x in pure) == n
    assert sum(pure) == (1<<n)-1
    assert set(masks.values()) == {2}
    return n,masks,anchors,pure

def clique(cand,k):
    global nodes
    nodes += 1
    if k==0: return True
    while len(cand)>=k:
        v = cand[-1]; cand = cand[:-1]
        if clique([w for w in cand if not w&v],k-1): return True
    return False

def extendible(cand,used,pure):
    global nodes
    nodes += 1
    if all(not (used&b) or used&b==b for b in pure): return True
    while cand:
        v=cand[-1]; cand=cand[:-1]
        if extendible([w for w in cand if not w&v],used|v,pure): return True
    return False

for ell,expected in [(1,(750,36750,98,30,14)),(3,(250,4500,36,10,9)),(5,(150,2550,34,30,15))]:
    n,masks,anchors,pure=instance(ell)
    min_hit=min(sum(bool(m&b) for b in pure) for m in masks)
    got=(n,len(masks),len(anchors),len(pure),min_hit)
    print('ell,n,masks,distinct anchors,blocks,min hit:',ell,*got,flush=True)
    assert got==expected, (got,expected)
    if ell==1: continue
    nodes=0
    for a in sorted(anchors):
        cand=[v for v in masks if not v&a]
        if ell==3:
            assert not clique(cand,min_hit-1)
        else:
            assert not extendible(cand,a,pure)
    print('all anchors excluded, recursion nodes:',nodes,flush=True)
assert pow(2,100,375)==1
assert pow(2,50,375)!=1 and pow(2,20,375)!=1

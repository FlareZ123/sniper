#!/usr/bin/env python3
"""Finite exact replay for the centered closed-neighborhood ratio invariant.
Pure Python, no graph or numerical libraries. Not a substitute for the proof.
"""
from fractions import Fraction as F
from itertools import combinations
from random import Random

def subsets(mask):
    s = mask
    while True:
        yield s
        if not s:
            return
        s = (s - 1) & mask

def bits(mask):
    while mask:
        x = mask & -mask
        yield x.bit_length() - 1
        mask ^= x

def closed(n, edges):
    N = [1 << i for i in range(n)]
    for i, j in edges:
        N[i] |= 1 << j
        N[j] |= 1 << i
    return N

def bound(delta):
    t = F(1, delta + 1)
    r = t * (1 - t)**delta * (1 + t / 4)
    l = t * (1 - t) * (1 + t / 4)
    b = t - t*t/3
    assert l <= b < t <= F(1, 3)
    assert l * (1 + (l/(1-l))**2) <= b
    assert l * (1-t)/(1-l) <= b
    assert r / (1-b)**delta <= t
    assert r / (1-t)**(delta+1) < 1
    return r, l, b, t

def degree(N, L, v):
    return sum(bool(N[w] & (1 << v)) for w in bits(L))

def kind(N, S, L, v, delta):
    d = degree(N, L, v)
    if d <= delta-1:
        return 'L'
    if d == delta:
        if not (L >> v & 1):
            return 'A'
        miss = N[v] & ~L
        if N[v].bit_count() == delta+1 and miss.bit_count() == 1 and not (miss & S):
            return 'B'
    return 'root'

def test_state(N, S, L, delta, params):
    r, l, b, t = params
    n = S.bit_count()
    p, q = -r.numerator, r.denominator
    weighted = [p**k * q**(n-k) for k in range(n+1)]
    Z = 0
    Zi = {v:0 for v in bits(S)}
    for U in subsets(S):
        if any((N[w]&S)&~U == 0 for w in bits(L)):
            continue
        z = weighted[U.bit_count()]
        Z += z
        for v in bits(U):
            Zi[v] += z
    assert Z != 0
    calls = 0
    for v in bits(S):
        kv = kind(N,S,L,v,delta)
        zout = Z-Zi[v]
        assert zout != 0
        R = abs(F(Zi[v],zout))
        assert R <= {'L':l,'A':t,'B':b,'root':r/(1-t)**(delta+1)}[kv]
        E = [w for w in bits(L) if N[w]>>v&1]
        if any(N[w]&S == 1<<v for w in E):
            assert Zi[v]==0
            continue
        if v in E:
            E.remove(v); E.insert(0,v)
        active = L & ~sum(1<<w for w in E)
        for w in E:
            childS = S & ~(1<<v)
            members = list(bits(N[w]&childS))
            if w in members:
                members.remove(w); members.insert(0,w)
            for u in members:
                if any(not (N[j]&childS) for j in bits(active)):
                    break
                ku = kind(N,childS,active,u,delta)
                assert ku != 'root', (N,S,L,v,w,u,active)
                if kv == 'A':
                    assert ku != 'A'
                if w == v:
                    assert ku == 'L'
                if kv == 'B' and (N[v]&S).bit_count()==2 and w != v and (N[v]&S)==((1<<v)|(1<<w)):
                    assert u==w and N[v]&childS == 1<<u and active>>v&1
                    break
                calls+=1
                childS &= ~(1<<u)
            active |= 1<<w
    return calls

def main():
    for d in range(2,101):
        bound(d)
    rng=Random(3112026)
    states=calls=graphs=0
    for n in range(1,9):
        edges=list(combinations(range(n),2))
        masks=range(1<<len(edges)) if n<=4 else [rng.getrandbits(len(edges)) for _ in range(30)]
        for m in masks:
            N=closed(n,[e for i,e in enumerate(edges) if m>>i&1]); graphs+=1
            delta=max(2,max(x.bit_count()-1 for x in N)); params=bound(delta)
            for S in (subsets((1<<n)-1) if n<=4 else [rng.randrange(1<<n) for _ in range(20)]):
                available=sum(1<<w for w in range(n) if N[w]&S)
                labels=subsets(available) if n<=4 else [rng.getrandbits(n)&available for _ in range(10)]
                for L in labels:
                    calls += test_state(N,S,L,delta,params); states+=1
    print(f'{graphs} graphs, {states} exact restricted states, {calls} nontrivial child-class checks')
    print('99 rational parameter tests passed; all partition functions and ratio bounds verified at negative boundary activity.')

if __name__=='__main__':
    main()

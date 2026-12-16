#!/usr/bin/env python3
"""Exact order >=5 three-residue AP exclusion for the three-clique palette.
All rational parameters are covered by equality events, not a label cutoff.
Run: python3 three_residue_ap_agent40.py [first_shape last_shape_exclusive]
The proof explains why the 117 shapes and finite denominator list are exhaustive.
"""
from itertools import combinations, product
from math import gcd
import sys


def shapes(n):
    """AP, or one missing interior slot in an AP of n+1 slots."""
    return [tuple(range(n))] + [tuple(x for x in range(n+1) if x != h)
                               for h in range(1, n)]


def restricted(X):
    return {a+b for a,b in combinations(X, 2)}


def ordinary(X,Y):
    return {a+b for a in X for b in Y}


def anchors():
    for t in range(11,17):
        for a in range(1,t-1):
            for b in range(1,t-a):
                c = t-a-b
                if a < c:
                    continue
                L = (max(0,2*a-3), a+b-1, max(a+c-1,2*b-3),
                     b+c-1, max(0,2*c-3))
                slack = 3*t-5-sum(L)
                if slack < 0:
                    continue
                assert slack in (0,1) and a>=2 and b>=4
                Y = tuple(range(b))
                for X,Z in product(shapes(a),shapes(c)):
                    if max(X)==a and max(Z)==c:
                        continue
                    for k in range(1-max(X)-max(Z),2*b-2):
                        W = tuple(z+k for z in Z)
                        P = (restricted(X),ordinary(X,Y),
                             ordinary(X,W)|restricted(Y),ordinary(Y,W),
                             restricted(W))
                        rem = 3*t-5-sum(map(len,P))
                        if rem >= 0:
                            assert rem in (0,1)
                            yield (t,a,b,c,k,X,Y,W,P,rem)


def affine_candidates(P):
    """Doubled vertex from the three distinct sums of a known triangle."""
    F = {(s,l) for s,G in enumerate(P) for l in G}
    return {(s+t-u,x+y-z) for (s,x),(t,y) in combinations(F,2)
            for u,z in F if (u,z) not in ((s,x),(t,y))}


def build(anchor,C,p,q):
    t,a,b,c,k,X,Y,W,P,rem = anchor
    # Coordinates are scaled by 2q, including the edge-sum values.
    A = {2*(j*p+i*q) for j,S in enumerate((X,Y,W)) for i in S}
    D = {2*(j*p+i*q) for j,S in enumerate(P) for i in S}
    assert len(A)==t and len(D)==3*t-5-rem
    vertices = sorted({j*p+i*q for j,i in C}-A)
    ind = {x:i for i,x in enumerate(vertices)}
    adj = [sum(1<<ind[y] for z in D if (y:=z-x) in ind and x!=y)
           for x in vertices]
    mask = (1<<len(vertices))-1
    # A true clique has at most rem missing known edges at each vertex.
    while True:
        low = 0
        m = mask
        while m:
            bit = m & -m
            m ^= bit
            if (adj[bit.bit_length()-1]&mask).bit_count() < t-1-rem:
                low |= bit
        if not low:
            break
        mask ^= low
    return vertices,adj,mask


def clique_masks(adj,mask,k):
    """Enumerate all k-cliques as bitsets, in increasing vertex order."""
    def visit(left,k,chosen):
        if k==0:
            yield chosen
            return
        while left.bit_count() >= k:
            bit = left & -left
            left ^= bit
            i = bit.bit_length()-1
            new = left & adj[i]
            if new.bit_count() >= k-1:
                yield from visit(new,k-1,chosen|bit)
    yield from visit(mask,k,0)


def search(vertices,adj,mask,t,rem):
    """Returns a disjoint pair, if found, and statistics.
    With rem=1 the additional sum is arbitrary but must be common to both
    cliques. Any such sum induces a matching, not an arbitrary missing edge.
    """
    known = list(clique_masks(adj,mask,t))
    for i,x in enumerate(known):
        for y in known[:i]:
            if not (x&y):
                return (x,y),len(known),0,len(known)
    if not rem:
        return None,len(known),0,len(known)
    # Any missing pair in a realized clique has t-2 common KNOWN neighbors.
    colors = {}
    m = mask
    while m:
        bx = m & -m
        m ^= bx
        i = bx.bit_length()-1
        m2 = m & ~adj[i]
        while m2:
            by = m2 & -m2
            m2 ^= by
            j = by.bit_length()-1
            common = mask & adj[i] & adj[j]
            if common.bit_count() >= t-2:
                colors.setdefault(vertices[i]+vertices[j],[]).append((i,j,common))
    maxcount = len(known)
    for pairs in colors.values():
        ext = adj.copy()
        for i,j,common in pairs:
            ext[i] |= 1<<j
            ext[j] |= 1<<i
        # All t-cliques using this extra color contain some missing pair.
        found = set(known)
        for i,j,common in pairs:
            for rest in clique_masks(ext,common,t-2):
                z = rest | (1<<i) | (1<<j)
                if z in found:
                    continue
                for x in found:
                    if not (z&x):
                        return (z,x),len(known),len(colors),len(found)+1
                found.add(z)
        maxcount = max(maxcount,len(found))
    return None,len(known),len(colors),maxcount


def params(C,rem):
    # Doubled vertex slopes lie in [-4,8]. Pair-sum slopes lie in [-8,16].
    # Known edge colors and anchor vertices are among those expressions.
    # Intercept differences in any comparison have absolute value <=B.
    B = 2*(max(l for s,l in C)-min(l for s,l in C))
    # In the no-extra case only vertex equality (slope difference <=12)
    # and known-edge comparisons (<=16) matter. Otherwise <=24 covers
    # comparisons between any two possible extra edge colors as well.
    qmax = 24 if rem else 16
    for q in range(5,qmax+1):
        for p in range(-B,B+1):
            if gcd(p,q)==1:
                yield p,q
    yield 1,25  # a generic parameter; no nonconstant comparison can vanish


def main():
    arr = list(anchors())
    assert len(arr)==117
    first,last = (map(int,sys.argv[1:]) if len(sys.argv)>1 else (0,len(arr)))
    assert 0<=first<last<=len(arr)
    total=0
    maxknown=maxcolors=maxcliques=0
    for j in range(first,last):
        anchor = arr[j]
        t,a,b,c,k,X,Y,W,P,rem = anchor
        C = affine_candidates(P)
        assert min(s for s,l in C)>=-4 and max(s for s,l in C)<=8
        # Every doubled anchor vertex is a candidate (triangle identity).
        assert all((2*s,2*l) in C for s,S in enumerate((X,Y,W)) for l in S)
        cases=0
        for p,q in params(C,rem):
            vertices,adj,mask = build(anchor,C,p,q)
            pair,known,colors,cliques = search(vertices,adj,mask,t,rem)
            if pair is not None:
                print('COUNTEREXAMPLE',j,anchor,p,q,
                      [[vertices[i] for i in range(len(vertices)) if z>>i&1]
                       for z in pair],flush=True)
                raise AssertionError('disjoint packing survived')
            cases+=1
            maxknown=max(maxknown,known)
            maxcolors=max(maxcolors,colors)
            maxcliques=max(maxcliques,cliques)
        total+=cases
        print(j,t,a,b,c,k,rem,cases,flush=True)
    print('PASS',first,last,'parameter cases',total,'max known cliques',maxknown,
          'max extra colors',maxcolors,'max cliques for one palette',maxcliques,
          flush=True)


if __name__=='__main__':
    main()

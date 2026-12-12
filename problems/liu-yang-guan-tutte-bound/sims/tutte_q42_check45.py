#!/usr/bin/env python3
"""Deterministic exact finite tests for Liu-Yang-Guan Q4.2 (Agent 45).
Not the proof: exhausts every subset of each generated matroid and tests
both endpoint coefficient bounds with integer arithmetic.
"""
from itertools import combinations, product
from math import comb
from random import Random
from collections import Counter

RNG = Random(450261034985)


def C(a, b):
    return comb(a, b) if 0 <= b <= a else 0


def bound(n, r, g, c, k, t):
    j = r-k-g+2
    sigma = (t if k == r-g+1 else 1 if k == r-g+2 else 0) if n <= r+c else 0
    return (C(n-k-1, r-k) - C(n-k-g+1, j) + C(n-c-k-g+1, j)
            + t*(C(n-k-g, j)-C(n-c-k-g, j)) + sigma)


def rank_vectors(vectors, p, dimension):
    basis = {}
    for vector in vectors:
        v = list(vector)
        for i in range(dimension):
            if not v[i]:
                continue
            if i in basis:
                x = v[i]
                v = [(a-x*b) % p for a,b in zip(v,basis[i])]
            else:
                x = pow(v[i], -1, p)
                basis[i] = tuple(x*a % p for a in v)
                break
    return len(basis)


def projective_points(p, dimension):
    for v in product(range(p), repeat=dimension):
        if any(v) and next(x for x in v if x) == 1:
            yield v


def vector_matroids():
    for p,r,nmax,num in [(2,3,7,30),(2,4,11,45),(2,5,12,25),
                           (3,3,10,80),(3,4,10,50),(5,3,10,50)]:
        pts = list(projective_points(p,r))
        for _ in range(num):
            n = RNG.randrange(r+1,min(nmax,len(pts))+1)
            vectors = RNG.sample(pts,n)
            ranks = [rank_vectors((vectors[i] for i in range(n) if mask>>i&1),p,r)
                     for mask in range(1<<n)]
            if ranks[-1] == r:
                yield n,r,ranks,f'GF({p})'


def rank3_matroids():
    # Any family of rank-2 lines of size >=3 meeting pairwise in <=1
    # defines a simple rank-3 matroid after completing unspecified pairs.
    for n in range(5,12):
        for _ in range(100):
            lines = []
            for _ in range(RNG.randint(2,30)):
                L = sum(1<<i for i in RNG.sample(range(n),RNG.randint(3,min(n-1,6))))
                if all((L&J).bit_count()<=1 for J in lines):
                    lines.append(L)
            if not lines:
                continue
            ranks = [min(2,A.bit_count()) if A.bit_count()<=2 or any(A&L==A for L in lines)
                     else 3 for A in range(1<<n)]
            assert ranks[-1] == 3
            yield n,3,ranks,'rank3 line systems'


def paving_matroids():
    # A rank-r truncation of U_{r-1,h} plus a free matroid:
    # exact source examples, including both sides of the criterion.
    for r in range(3,7):
        for h in range(r+1,10):
            for a in range(1,min(5,13-h)+1):
                n = h+a
                mask = (1<<h)-1
                ranks = [min(r,min(r-1,(A&mask).bit_count())+(A&~mask).bit_count())
                         for A in range(1<<n)]
                yield n,r,ranks,'single large flat truncation'
    # Sparse paving, rank-r circuit hyperplanes meet in at most r-2.
    for r in range(3,6):
        for _ in range(40):
            n = RNG.randrange(r+2,11)
            H = []
            for _ in range(40):
                A = sum(1<<i for i in RNG.sample(range(n),r))
                if all((A&B).bit_count()<=r-2 for B in H):
                    H.append(A)
            H = set(H)
            ranks = [r-1 if A in H else min(r,A.bit_count()) for A in range(1<<n)]
            yield n,r,ranks,'sparse paving'


def check(n,r,ranks):
    g = min((A.bit_count() for A,rr in enumerate(ranks) if rr<A.bit_count()),default=n+1)
    if g>r:
        return None
    assert g>=3
    c = sum(A.bit_count()==g and rr<g for A,rr in enumerate(ranks))
    d=g-1
    flats = set()
    for A,rr in enumerate(ranks):
        if A.bit_count()==d:
            assert rr==d
            flats.add(sum(1<<i for i in range(n) if ranks[A|1<<i]==d))
    b = sum(C(F.bit_count()-1,d) for F in flats)
    assert c == sum(C(F.bit_count(),g) for F in flats)
    assert (b<c) == any(F.bit_count()>=g+1 for F in flats)
    # Independently enumerate distinct smallest broken circuits.
    bc = {A ^ (A & -A) for A,rr in enumerate(ranks) if A.bit_count()==g and rr<g}
    assert len(bc)==b
    T = [[0]*(r+1) for t in (0,1)]
    for A,rr in enumerate(ranks):
        j=r-rr
        nullity=A.bit_count()-rr
        for k in range(j+1):
            v=(-1)**(j-k)*C(j,k)
            T[0][k]+=(-1)**nullity*v
            if nullity==0:
                T[1][k]+=v
    assert T[0][r-d] == C(n-r+d-1,d)-b
    assert T[1][r-g] == C(n-r+g-1,g)-c
    assert all(v>=0 for seq in T for v in seq)
    ok0=all(T[0][k]<=bound(n,r,g,c,k,0) for k in range(r+1))
    ok1=all(T[1][k]<=bound(n,r,g,c,k,1) for k in range(r+1))
    assert ok1, (n,r,g,c,b,T)
    assert ok0 == (b>=min(c,n-r)), (n,r,g,c,b,T)
    assert (T[0][r-d]<=bound(n,r,g,c,r-d,0)) == ok0
    assert all(T[0][k]<=bound(n,r,g,b,k,0) for k in range(r+1))
    return b<c,ok0,g


def main():
    counter=Counter(); cases=0; skipped=0; coeffs=0
    for gen in (vector_matroids(),rank3_matroids(),paving_matroids()):
        for n,r,ranks,family in gen:
            result=check(n,r,ranks)
            if result is None:
                skipped+=1; continue
            excluded,passes,g=result
            cases+=1; coeffs+=2*(r+1)
            counter[family,excluded,passes]+=1
    for (family,excluded,passes),count in sorted(counter.items()):
        print(f'{family:30s} excluded={excluded!s:5s} passes={passes!s:5s}: {count}')
    print(f'{cases} nonuniform simple matroids; {skipped} uniform skipped; {coeffs} endpoint coefficient comparisons; all exact assertions pass.')
    print('Excluded-restriction passing:',sum(v for (f,e,p),v in counter.items() if e and p))
    print('Excluded-restriction failing:',sum(v for (f,e,p),v in counter.items() if e and not p))

if __name__=='__main__': main()

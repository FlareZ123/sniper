#!/usr/bin/env python3
"""Independent numerical checks of the strengthened s<=4 theorem.

The proof is analytic. The rectangular and layer checks enumerate all their
finite numerical relaxations; the finite-group profiles are regression only.
"""
from functools import lru_cache
from itertools import product, combinations, combinations_with_replacement
from random import Random
from math import comb
from bounded_spectrum_agent131 import Group


@lru_cache(None)
def degree_patterns(a,b,k):
    return tuple(v for v in combinations_with_replacement(range(1,b+1),a)
                 if sum(v)==k)


def kneser_lower(f,b,D):
    return min(d*((f+d-1)//d+(b+d-1)//d-1) for d in D)


@lru_cache(None)
def fiber_cost(a,b,k,D):
    return min((sum(kneser_lower(f,b,D) for f in v)
                for v in degree_patterns(a,b,k)), default=10**9)


def rectangle_relaxation():
    profiles = surviving = 0
    for k in range(9,37):
        for s in (3,4):
            for a,b in product(range(1,7),repeat=2):
                if not k <= a*b <= k+s:
                    continue
                # Assign all local orders that can improve f+b-1<=11 to
                # one of the two coprime kernels, or to neither.
                for p3,p5,p7,p9 in product(range(3),repeat=4):
                    if p9 and p3 != p9:
                        continue
                    assignments = (p3,p5,p7,p9)
                    DX = tuple([1]+[d for d,p in zip((3,5,7,9),assignments) if p==1])
                    DY = tuple([1]+[d for d,p in zip((3,5,7,9),assignments) if p==2])
                    allowed = [1]
                    for pp in ((1,3,9) if p9 else ((1,3) if p3 else (1,)),
                               (1,5) if p5 else (1,), (1,7) if p7 else (1,)):
                        allowed = [x*y for x in allowed for y in pp]
                    if any(k<=d<=k+s for d in allowed):
                        continue
                    profiles += 1
                    # Independently minimizing the two degree sequences is
                    # a relaxation of actual bipartite graph realizability.
                    if max(fiber_cost(b,a,k,DX),fiber_cost(a,b,k,DY)) <= k+s:
                        surviving += 1
    assert surviving==0
    return profiles,surviving


def layer_relaxation():
    profiles=0
    for k in (6,7,8):
        for c in (3,4,5):
            for n in (2,3):
                for fs in degree_patterns(n,c,k):
                    low=sum(min(f+c-1,5) for f in fs)
                    # With two layers the second split gives a new layer,
                    # containing at least the larger input layer's size.
                    if n==2:
                        low+=max(fs)
                    assert low>k+4,(k,c,fs,low)
                    profiles+=1
    return profiles


def group_regressions():
    rng=Random(13115122026)
    profiles=small=0
    maxima={1:0,2:0,3:0,4:0}
    for moduli in ((9,), (3,3), (3,5), (3,7), (3,3,3), (3,9), (27,),
                   (3,11), (3,13), (3,3,5), (5,5), (7,7), (3,15), (3,3,7)):
        G=Group(moduli)
        for k in range(3,min(12,G.n)+1):
            if k in G.divisors:
                continue
            nsets=comb(G.n-1,k-1)
            if G.n<=15:
                sets=((0,*a) for a in combinations(range(1,G.n),k-1))
            else:
                sets=((0,*rng.sample(range(1,G.n),k-1)) for _ in range(min(nsets,100)))
            for A in sets:
                for h in range(3,min(16,G.exp+3)):
                    r=len(G.restricted(A,h));s=r-k
                    profiles+=1
                    if not (0<=s<=4) or any(k<=d<=r for d in G.divisors):
                        continue
                    assert s>=1 and k<=s+1,(moduli,A,h,k,s)
                    maxima[s]=max(maxima[s],k)
                    small+=1
    cosets=0
    for p in (5,7,11,13):
        G=Group((3,p))
        A=tuple(t*p+x for t in range(3) for x in (0,1))
        for h in range(3,3*p+4):
            assert len(G.restricted(A,h))>=12
            cosets+=1
    return profiles,small,tuple(maxima[s] for s in (1,2,3,4)),cosets


if __name__=='__main__':
    print('rectangle numerical profiles and survivors:',rectangle_relaxation())
    print('layer numerical profiles:',layer_relaxation())
    print('group profiles, small-excess checks, maximal k by s, two-coset checks:',group_regressions())

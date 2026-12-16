#!/usr/bin/env python3
"""Exact diagnostics for local weighted-cover and quadratic row-model theorems.

No numerical optimizer or random sampling is needed for the four/five-label
moment claims. Random seeded checks below are diagnostics, not proof.
"""
from collections import Counter, defaultdict
from fractions import Fraction as Q
from itertools import combinations, combinations_with_replacement
from functools import lru_cache
from math import factorial, prod
import random

@lru_cache(None)
def minimal_covers(k, J, supports):
    found = set()
    through = [tuple(S for S in supports if S >> j & 1) for j in range(k)]
    def rec(C, chosen):
        missing = J & ~C
        if not missing:
            for i, S in enumerate(chosen):
                other = 0
                for h, T in enumerate(chosen):
                    if h != i:
                        other |= T
                if not S & J & ~other:
                    return
            found.add(tuple(sorted(chosen)))
            return
        j = (missing & -missing).bit_length() - 1
        for S in through[j]:
            rec(C | S, chosen + (S,))
    rec(0, ())
    return found

def moments(k, x):
    supports = tuple(sorted(S for S in x if S and x[S]))
    return [sum((prod(x[S] for S in C) for C in minimal_covers(k,J,supports)),Q(0)) for J in range(1<<k)]

def mobius(k, w):
    p = w.copy()
    for j in range(k):
        for S in range(1<<k):
            if not S >> j & 1:
                p[S] -= p[S | (1<<j)]
    return p

def inclusion(p, J):
    return sum(v for S,v in enumerate(p) if S & J == J)

def homogeneous_moment(k, J):
    """Expand w_J(x)*(sum x)^(k-|cover|), termwise, to degree k."""
    out = defaultdict(int)
    for C in minimal_covers(k,J,tuple(range(1,1<<k))):
        r = k-len(C)
        for extra in combinations_with_replacement(range(1<<k),r):
            coefficient = factorial(r)//prod(factorial(n) for n in Counter(extra).values())
            out[tuple(sorted(C+extra))] += coefficient
    return out

def exact_four_label_mobius():
    k=4; moments=[homogeneous_moment(k,J) for J in range(1<<k)]
    counts=[]
    for b in range(k+1):
        S=(1<<b)-1; p=defaultdict(int)
        for J in range(1<<k):
            if J & S == S:
                for key,c in moments[J].items():
                    p[key]+=(-1)**((J^S).bit_count())*c
        assert min(p.values())>=0
        counts.append(sum(c>0 for c in p.values()))
    assert counts==[2590,1366,966,1319,2747]
    return counts

def quadratic_model(k,x):
    p=[x.get(S,Q(0)) for S in range(1<<k)]
    for A,B in combinations(sorted(S for S in x if S and x[S]),2):
        if A&B in (A,B):
            continue
        v=x[A]*x[B]
        p[A|B]+=v; p[A&B]+=v; p[A]-=v; p[B]-=v
    assert min(p)>=0 and sum(p)==1
    return p

def check_examples():
    x={17:Q(1,5),22:Q(2,5),15:Q(1,5),12:Q(1,5)}
    w=moments(5,x); p=mobius(5,w)
    assert p[20]==-Q(2,125),p
    assert sum(p)==1
    print('Five-target moment obstruction P({C,E})=',p[20])
    rng=random.Random(1804); tested=0
    for k in range(1,8):
        for _ in range(100):
            s=rng.randrange(1,10)
            x={S:Q(n,s) for S,n in Counter(rng.randrange(1<<k) for _ in range(s)).items()}
            w=moments(k,x); p=quadratic_model(k,x)
            d=1-x.get(0,Q(0))
            for J in range(1<<k):
                a=prod(w[1<<j] for j in range(k) if J>>j&1)
                assert w[J]>=a
                assert inclusion(p,J)>=a-d**3
                if J.bit_count()<=2:
                    assert inclusion(p,J)==w[J]
            tested+=1
    print('Local weighted-cover and quadratic-model diagnostics:',tested)

if __name__=='__main__':
    print('Four-label nonnegative homogeneous coefficients, by exact subset size:',exact_four_label_mobius())
    check_examples()

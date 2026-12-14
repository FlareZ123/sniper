#!/usr/bin/env python3
"""Exact regression of the strict third-cluster and common-denominator lifts.
Requires only Python 3 and strict_rational_circle110.py in the same directory.
The manuscript proves the general results; these are finite examples only.
"""
from fractions import Fraction as F
from itertools import combinations, combinations_with_replacement
from random import Random
from strict_rational_circle110 import add, sub, norm2, dist2, scale, grid, lift, verify


def count_triples(P, unique_distances=False, unique_sums=False):
    n = len(P)
    assert len(set(P)) == n
    D = {(i,j): dist2(P[i],P[j]) for i,j in combinations(range(n),2)}
    if unique_distances:
        d = [v for v in D.values() if v != 1]
        assert len(d) == len(set(d))
    if unique_sums:
        s = [add(P[i],P[j]) for i,j in combinations_with_replacement(range(n),2)]
        assert len(s) == len(set(s))
    Fcount = 0
    for i,j,k in combinations(range(n),3):
        a,b,c = sorted([D[i,j],D[i,k],D[j,k]])
        assert 4*a*b*(1-c) != (a+b-c)**2
        # All circumdiameter-one triples were excluded. The minimum enclosing
        # ball can have diameter one only when a unit side is its diameter.
        if c == 1 and a+b <= c:
            Fcount += 1
    return sum(v == 1 for v in D.values()), Fcount


def main():
    rng = Random(112)
    X,C = grid(2)
    for _ in range(100):
        o = (F(rng.randrange(-50,51)),F(rng.randrange(-50,51)))
        ans = lift(X,C,o,F(1,4096))
        if ans is not None and verify(X,C,*ans) is not None:
            A,B = ans
            break
    else: raise AssertionError('no base lift')
    for _ in range(100):
        E = [(F(rng.randrange(-100,101),8192),F(rng.randrange(-100,101),8192),
              F(-3,2)+F(rng.randrange(-100,101),8192)) for _ in range(8)]
        try: U,N = count_triples(A+B+E,True,True)
        except AssertionError: continue
        assert U==16 and N>=8*16
        print('third cluster:',len(A+B+E),'points',U,'unit pairs',N,'triples')
        break
    else: raise AssertionError('no strict third-cluster lift')
    for _ in range(100):
        A = [(F(rng.randrange(-100,101),8192),F(rng.randrange(-100,101),8192),F(0)) for _ in range(8)]
        B = [add(a,(0,0,1)) for a in A]
        E = [(F(rng.randrange(-100,101),8192),F(rng.randrange(-100,101),8192),F(1,2)) for _ in range(8)]
        try: U,N = count_triples(A+B+E)
        except AssertionError: continue
        assert U==8 and N>=64
        assert all((8192*x).denominator==1 for p in A+B+E for x in p)
        print('three planes:',len(A+B+E),'points',U,'unit pairs',N,'triples; denominator <=8192')
        break
    else: raise AssertionError('no strict three-plane matching lift')
    print('PASS')

if __name__ == '__main__': main()

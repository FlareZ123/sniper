#!/usr/bin/env python3
"""Exact finite diagnostics for the Critic's weight-sensitive Plotkin lemma."""
from collections import defaultdict
from fractions import Fraction
from itertools import combinations
from random import Random

def distance(u, v):
    return max((u & ~v).bit_count(), (v & ~u).bit_count())

def check(code, L):
    k = len(code)
    assert k >= 2 and len(set(code)) == k
    a = min(distance(u,v) for u,v in combinations(code,2))
    eps = 4*a-L
    if eps <= 0:
        return False
    # k <= 8*(4L/eps)^(3/2), squared and cleared.
    assert k*k*eps**3 <= 4096*L**3, (L,k,a)
    h = Fraction(eps,4)
    D = Fraction(L,2)+h
    bins = defaultdict(list)
    for u in code:
        w = u.bit_count()
        offset = Fraction(2*w-L,2)
        bins[(offset >= 0, int(abs(offset)//h))].append(u)
    for (_,j), words in bins.items():
        q = len(words)
        mu = Fraction(sum(u.bit_count() for u in words),q)
        z = mu-Fraction(L,2)
        actual = sum(((u^v).bit_count()) for u,v in combinations(words,2))
        by_columns = sum(c*(q-c) for c in
                         (sum((u>>i)&1 for u in words) for i in range(L)))
        assert actual == by_columns
        assert Fraction(q*(q-1),2)*D <= actual
        assert actual <= q*q*(mu-mu*mu/L)
        assert q*(h+2*z*z/L) <= D
        assert q*(h+2*j*j*h*h/L) <= D
    return True

def main():
    total=above=0
    for L in range(1,5):
        for mask in range(1<<(1<<L)):
            if mask.bit_count()<2:
                continue
            code=[u for u in range(1<<L) if (mask>>u)&1]
            above += check(code,L)
            total += 1
    rng=Random(20261215)
    for L in (5,7,12,20,32,64,96,128):
        for _ in range(120):
            a=rng.randrange(L//4+1,L+1)
            code=[]
            for __ in range(250):
                u=rng.getrandbits(L)
                if all(distance(u,v)>=a for v in code):
                    code.append(u)
                if len(code)>=40:
                    break
            if len(code)>=2:
                above += check(code,L)
                total += 1
        above += check([0,(1<<L)-1],L)
        total += 1
    # Simplex words: all linear forms on the nonzero binary vectors.
    for d in range(2,8):
        L=(1<<d)-1
        code=[sum(((x&s).bit_count()&1)<<(s-1) for s in range(1,L+1))
              for x in range(1<<d)]
        above += check(code,L)
        total += 1
    print(f"PASS: {total} exact binary-code cases; {above} strictly above Plotkin.")
if __name__=="__main__":
    main()

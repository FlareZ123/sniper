#!/usr/bin/env python3
"""Exact unit contradictions for the two-neutral-actual-pair descent theorem.

No packages, no field-prime loop, no probabilistic or floating arithmetic.
Matrices are relaxations with independent Fourier coefficients, so a unit
integer row dependence proves impossibility in every field.
"""
from fractions import Fraction as F
from itertools import combinations, product
from math import gcd, lcm

SHAPES = ((4,5,6,8), (4,5,8,10), (4,5,8,12), (4,5,8,14))
Y = range(16)
def dot(a,b):
    return (a & b).bit_count() % 2

def profiles(E):
    U = sorted(set(range(4,16))-set(E))
    for Q in combinations(U,2):
        G = [sum(dot(w,u)*(1-2*(u in Q)) for u in U) for w in Y]
        if min(G) < 0:
            continue
        masks = [sum(dot(w,e)<<i for i,e in enumerate(E)) for w in Y]
        Z = sorted({masks[w] for w in Y if G[w] == 0})
        O = sorted({masks[w] for w in Y if G[w] <= 1})
        yield Q,Z,O

def matrix(Z,O,active,good):
    linear = [(i,w) for i in range(4) for w in Z]
    A = []
    for y in Y:
        A.append([(-1)**dot(w,y) for w in O]
                 + [((y>>i)&1)*(-1)**dot(w,y) for i,w in linear]
                 + [(y==0)-(y==15)])
    for y in good:
        A.append([0]*len(O)
                 + [(i==active)*(-1)**dot(w,y) for i,w in linear]
                 + [0])
    return A

def dual(A):
    """Produce an integer row dependence with nonzero RHS, or None."""
    n = len(A[0])-1
    basis = {}
    for i,r in enumerate(A):
        v = list(map(F,r))
        c = {i:F(1)}
        for j,(b,d) in sorted(basis.items()):
            t = v[j]
            if t:
                v = [x-t*y for x,y in zip(v,b)]
                for k,e in d.items():
                    c[k] = c.get(k,F(0))-t*e
        j = next((j for j in range(n) if v[j]),None)
        if j is not None:
            t = v[j]
            basis[j] = ([x/t for x in v],{k:e/t for k,e in c.items() if e})
            continue
        if v[-1]:
            den = lcm(*(x.denominator for x in c.values()))
            C = [int(c.get(k,0)*den) for k in range(len(A))]
            g = gcd(*C)
            C = [x//g for x in C]
            # Independent exact check of the integer certificate.
            assert all(sum(x*r[j] for x,r in zip(C,A)) == 0 for j in range(n))
            value = sum(x*r[-1] for x,r in zip(C,A))
            assert value
            return abs(value), C
    return None

def main():
    # Literal gap and mask certificates for degree-zero descent and the
    # one-unequal-pair weighted-omission argument.
    tables = (
        (((7,15),(0,)),),
        (((6,7),(0,15)),((6,12),(0,6)),((6,14),(0,10)),((7,13),(0,5))),
        (((6,7),(0,12)),((6,10),(0,5)),((6,14),(0,9))),
        (((6,7),(0,)),),
    )
    degree_zero = (
        ((7,15),),
        ((6,7),(6,14),(7,13)),
        ((6,7),(6,10),(6,14)),
        ((6,7),),
    )
    count = 0
    max_support = 0
    for E,table,cover in zip(SHAPES,tables,degree_zero):
        P = list(profiles(E))
        byQ = {Q:tuple(Z) for Q,Z,O in P}
        for Q,Z in table:
            assert byQ[Q] == Z, (E,Q,Z)
        for y in Y:
            assert any(all(dot(z,y)==0 for z in byQ[Q]) for Q in cover)
        for active in range(4):
            a = 1<<active
            I = [1<<j for j in range(4) if j != active]
            for b in product((0,1),repeat=3):
                good = [a,15^a]+[j^(a if k else 0) for j,k in zip(I,b)]
                good += [15^y for y in good[2:]]
                assert len(set(good)) == 8
                witnesses = []
                for Q,Z,O in P:
                    A = matrix(Z,O,active,good)
                    D = dual(A)
                    if D and D[0] == 1:
                        witnesses.append((sum(bool(c) for c in D[1]),Q))
                assert witnesses, (E,active,b)
                support,Q = min(witnesses)
                max_support = max(max_support,support)
                count += 1
        print("shape", E, "32 unit contradictions")
    assert count == 128
    assert max_support <= 12
    print("PASS:", count, "unit integer contradictions; maximum witness support",max_support)

if __name__ == "__main__":
    main()

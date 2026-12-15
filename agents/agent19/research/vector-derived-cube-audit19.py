#!/usr/bin/env python3
"""Independent audit of the cube-translation step in Agent 6's vector-derived proof.

This is an algebraic identity check, not a counterexample to the full group theorem.
For a class-two additive law with E-equivariant bracket and fixed b, the cross-term
change in the BCH cube is (1-g^2)[c,b], not automatically zero.
"""
from itertools import product

P = 3

def add(x, y):
    return tuple((a + b) % P for a, b in zip(x, y))

def sub(x, y):
    return tuple((a - b) % P for a, b in zip(x, y))

def scale(k, x):
    return tuple((k * a) % P for a in x)

def N(x):
    # The standard transvection nilpotent on A = <z,a>, with N(a)=z.
    z, a = x
    return (a, 0)

def g(x):
    return add(x, N(x))

def g2(x):
    return g(g(x))

def cross_sum(beta):
    # Sum_{0<=u<v<=2} (g^u beta - g^v beta).
    orbit = [beta, g(beta), g2(beta)]
    total = (0, 0)
    for u, v in ((0, 1), (0, 2), (1, 2)):
        total = add(total, sub(orbit[u], orbit[v]))
    return total

def bch_correction(beta):
    # BCH has coefficient 1/2 on the sum of pairwise brackets; 1/2=2 in F_3.
    return scale(2, cross_sum(beta))

def main():
    for beta in product(range(P), repeat=2):
        expected = N(beta)
        assert bch_correction(beta) == expected
        direct = sub(beta, g2(beta))
        assert direct == expected

    beta = (0, 1)  # a non-fixed derived value
    assert N(beta) == (1, 0)
    assert bch_correction(beta) == (1, 0)
    assert bch_correction((1, 0)) == (0, 0)

    print("PASS: all 9 transvection values satisfy correction=(1-g^2)beta=N(beta)")
    print("WITNESS: beta=a gives nonzero central correction z; only beta in ker(N)=<z> cancels")
    print("SCOPE: proves the manuscript's cross-term cancellation needs [C,D] subset Z;")
    print("       it does not by itself construct a counterexample satisfying every group hypothesis.")

if __name__ == "__main__":
    main()

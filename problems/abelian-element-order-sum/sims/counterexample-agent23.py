#!/usr/bin/env python3
"""Exact independent checks of the Tărnăuceanu–Fodor counterexample."""
from itertools import product
from math import gcd, lcm, prod

G={2:(5,2,2)+(1,)*7,3:(2,)*4,7:(2,)}
H={2:(8,)+(1,)*8,3:(2,)+(1,)*6,7:(1,1)}

def psi_formula(p, parts):
    sizes=[p**sum(min(j,a) for a in parts)
           for j in range(max(parts)+1)]
    return 1+sum(p**j*(sizes[j]-sizes[j-1])
                 for j in range(1,len(sizes)))

def psi_direct(p,parts):
    moduli=[p**a for a in parts]
    orders=[[m//gcd(m,x) for x in range(m)] for m in moduli]
    return sum(lcm(*x) for x in product(*orders))

def order(g):
    return prod(p**sum(parts) for p,parts in g.items())

def exponent(g):
    return prod(p**max(parts) for p,parts in g.items())

def main():
    for g, expected in [(G,[1406975,58561,2101]),(H,[11185151,45925,337])]:
        vals=[psi_formula(p,parts) for p,parts in g.items()]
        assert vals==expected
        assert vals==[psi_direct(p,parts) for p,parts in g.items()]
        print(vals,prod(vals),order(g),exponent(g))
    assert order(G)==order(H)==21069103104
    assert exponent(G)!=exponent(H)
    assert prod(psi_formula(p,l) for p,l in G.items())==prod(psi_formula(p,l) for p,l in H.items())==173109506110475

if __name__=="__main__":
    main()

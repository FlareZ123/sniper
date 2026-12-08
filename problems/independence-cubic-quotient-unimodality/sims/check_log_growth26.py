#!/usr/bin/env python3
"""Exact small-graph checks of the fractional-Holder inequality (not a proof)."""
from fractions import Fraction
from math import comb, factorial

def independence_counts(n, edges):
    out = [0] * (n + 1)
    for mask in range(1 << n):
        if all(mask & e != e for e in edges):
            out[mask.bit_count()] += 1
    return out

def p(counts, y):
    n = len(counts)-1
    return sum(c*y**(n-i)*(1-y)**i for i,c in enumerate(counts))

def check():
    checked = 0
    graphs = 0
    for n in range(1,6):
        possible = [(1<<i)|(1<<j) for i in range(n) for j in range(i+1,n)]
        for g in range(1<<len(possible)):
            counts = independence_counts(n,[e for j,e in enumerate(possible) if g>>j&1])
            for y in (Fraction(1,2),Fraction(2,3),Fraction(4,5)):
                vals={m:p(counts,y**m) for m in range(2,6)}
                for m in range(3,6):
                    for r in range(2,m):
                        assert vals[m]**r <= vals[r]**m, (n,g,y,m,r)
                        checked += 1
            graphs += 1
    # Rational enclosure of exp(2): remaining terms have ratio at most 2/13.
    lo=sum(Fraction(2**j,factorial(j)) for j in range(12))
    hi=lo+Fraction(2**12,factorial(12))/(1-Fraction(2,13))
    assert Fraction(7389,1000)<lo<hi<Fraction(7390,1000)
    # The lower constant squared is 2(E-3)/(E-1), increasing in E>1.
    assert 2*(lo-3)/(lo-1)>Fraction(1172,1000)**2
    assert 2*(hi-3)/(hi-1)<Fraction(1173,1000)**2
    print(f"PASS: {graphs} labeled graphs, {checked} exact fractional-Holder inequalities; 1.172 < lower constant < 1.173")

if __name__ == '__main__':
    check()

#!/usr/bin/env python3
"""Exact rational certificate for the retained-witness-row entropy theorem.
No floating point is used in the assertions. Standard Python 3 only.
"""
from fractions import Fraction as F
from itertools import product

def ln_bounds(x, terms=16):
    assert 1 <= x <= 2
    t = (x - 1) / (x + 1)
    lo = 2 * sum((t ** (2*j+1) / (2*j+1) for j in range(terms)), F(0))
    hi = lo + 2*t**(2*terms+1) / ((2*terms+1)*(1-t*t))
    return lo, hi

def log2_bounds(x):
    assert x >= 1
    k = 0
    while x >= 2:
        x /= 2
        k += 1
    a, b = ln_bounds(x)
    c, d = ln_bounds(F(2))
    return k+a/d, k+b/c

def entropy_upper(x):
    assert 0 < x < 1
    return x*log2_bounds(1/x)[1] + (1-x)*log2_bounds(1/(1-x))[1]

def block_polynomial():
    counts = [0]*5
    for a,b,c,d in product((0,1), repeat=4):
        v = a*b+c*d+a*c+b*d
        counts[v] += 1
    assert counts == [7,4,4,0,1]
    return counts

def main():
    h=F(247,1000); r=F(13,400); g=F(139,2000)
    tau=F(41,1000); b=F(1232,100000); E=F(311,100000)
    J=F(571,100000); d=F(1,2000); q=1-r; z=F(1,42)
    assert entropy_upper(tau) < h
    assert entropy_upper(d)/2 < E
    assert entropy_upper(2*d)/2 < J
    assert log2_bounds(4/(3+z))[0] > F(403,1000)
    counts = block_polynomial()
    poly = sum((F(c)*z**i for i,c in enumerate(counts)), F(0))
    assert log2_bounds(16/poly)[0] > F(1172,1000)
    assert log2_bounds(F(42))[1] < F(5393,1000)
    assert d < b*F(99,100)*tau
    assert d < F(2,5)*tau*tau
    assert 7*g < 1 and r/2 < h
    S=h*r+b
    L=F(403,1000)*g*(1-2*g)+F(1172,1000)*g*g/2-F(5393,1000)*d
    margins=[F(1,2)-2*h-E,
             F(1,2)-q*q/2-2*h*r-b*q-E,
             F(1,2)-(q*q+r*r)/2-b-E,
             L-S-E,
             F(1,2)-F(1,4)-F(7,2)*g+F(17,4)*g*g-S-J]
    assert all(v > F(7,10000) for v in margins)
    for i,v in enumerate(margins):
        print(f'margin {i+1}: {v}')
    print('all exact rational entropy, block, and margin checks PASS')

if __name__ == '__main__':
    main()

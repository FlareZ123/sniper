#!/usr/bin/env python3
"""Exact checks of the finite algebra in block-anti-concentration-agent112.md.
No Monte Carlo evidence for the asymptotic probability bounds is claimed.
"""
from itertools import product, combinations
from random import Random
from functools import reduce
from operator import xor


def flip(xs):
    s = reduce(xor, xs, 0)
    return [x ^ s for x in xs]


def add(z,w): return (z[0]+w[0],z[1]+w[1])
def sub(z,w): return (z[0]-w[0],z[1]-w[1])
def phase(a): return ((1,0),(0,1),(-1,0),(0,-1))[a%4]
def phase_sum(xs):
    xs=list(xs); return (sum(x[0] for x in xs),sum(x[1] for x in xs))


def qafter(a,b):
    qs = (sum(a)+2*sum(b[i][j] for i,j in combinations(range(6),2)))%4
    return [(a[i]+qs+2*(a[i]+sum(b[i][j] for j in range(6) if j!=i)))%4 for i in range(6)]


def change(a,b):
    return sub(phase_sum(phase(-x) for x in qafter(a,b)),phase_sum(phase(-x) for x in a))


# Actual bit transformation and its mod-four invariant.
for bits in product(range(2),repeat=6):
    ys=flip(bits)
    assert sum(ys)%4==sum(bits)%4
    assert flip(ys)==list(bits)
    assert ys==[x^(sum(bits)%2) for x in bits]
print('PASS: all 64 coordinate vectors preserve weight mod 4 and flip is involutive')

b=[[int({i,j}=={0,1}) for j in range(6)] for i in range(6)]
assert change([0]*6,b)==(-8,0)
assert change([1]*6,b)==(0,8)
assert qafter([0]*6,[[0]*6 for _ in range(6)])==[0]*6
print('PASS: exact real/imaginary/neutral derivative witness blocks')


def shift_formula(M,a,b):
    return [[(M[i][j]+a*sum(M[s][j] for s in range(6))+b*sum(M[i])+a*b*sum(map(sum,M)))%2 for j in range(6)] for i in range(6)]


def shift_literal(M,a,b):
    return [[sum((int(i==s)+a)*M[s][t]*(int(j==t)+b) for s in range(6) for t in range(6))%2 for j in range(6)] for i in range(6)]


def signs(M,a,b): return sum(1-2*v for row in shift_formula(M,a,b) for v in row)
def mixed(M): return signs(M,1,1)-signs(M,1,0)-signs(M,0,1)+signs(M,0,0)

assert mixed([[0]*6 for _ in range(6)])==0
for s,t in product(range(6),repeat=2):
    assert mixed([[int(i==s and j==t) for j in range(6)] for i in range(6)])==-32
rng=Random(112513649)
for _ in range(512):
    M=[[rng.randrange(2) for j in range(6)] for i in range(6)]
    for a,b in product(range(2),repeat=2):
        assert shift_formula(M,a,b)==shift_literal(M,a,b)
print('PASS: all 36 singleton cross witnesses, zero witness, 2048 exact cross-shift matrix comparisons')


def par(x): return x.bit_count()%2


def twist(G,k,g):
    return phase_sum(phase(sum(par(u&v) for v in G)+2*par(u&g)) for u in range(1<<k))


def direct_coeff(G,k,j):
    # Coefficient in (1+t)^n W(i(1-t)/(1+t)), as Gaussian integer.
    out=(0,0)
    from math import comb
    n=len(G)
    for u in range(1<<k):
        w=sum(par(u&v) for v in G)
        z=phase(w)
        c=sum((-1)**s*comb(w,s)*comb(n-w,j-s) for s in range(j+1) if s<=w and j-s<=n-w)
        out=add(out,(c*z[0],c*z[1]))
    return out

# Test actual whole-generator polynomials, including all 4 independent
# choices of two disjoint flips. These are exact seeded finite identities,
# not numerical approximations or random-asymptotic tests.
for k in range(1,7):
    for _ in range(15):
        G=[rng.randrange(1<<k) for _ in range(12+k)]
        for a,b in product(range(2),repeat=2):
            H=(flip(G[:6]) if a else G[:6])+(flip(G[6:12]) if b else G[6:12])+G[12:]
            for u in range(1<<k):
                assert sum(par(u&v) for v in G)%4==sum(par(u&v) for v in H)%4
            assert direct_coeff(H,k,0)==twist(G,k,0)
            assert direct_coeff(H,k,1)==phase_sum(twist(G,k,v) for v in H)
            assert direct_coeff(H,k,2)==phase_sum(twist(G,k,v^w) for v,w in combinations(H,2))
print('PASS: 360 exact whole-generator tests of invariant q and first two coefficient identities')

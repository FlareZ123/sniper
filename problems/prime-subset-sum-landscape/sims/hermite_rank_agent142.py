#!/usr/bin/env python3
"""Exact Gaussian polynomial norm diagnostics for the Hermite rank theorem."""
from fractions import Fraction as F
from math import factorial
from random import Random


def moment(n):
    if n%2:
        return 0
    p=1
    for j in range(1,n,2):
        p*=j
    return p


def add(a,b):
    out=[0]*max(len(a),len(b))
    for i,x in enumerate(a):
        out[i]+=x
    for i,x in enumerate(b):
        out[i]+=x
    while len(out)>1 and not out[-1]:
        out.pop()
    return out


def scale(a,c):
    return [c*x for x in a]


def shift(a):
    return [0]+a


def inner(a,b):
    return sum(x*y*moment(i+j) for i,x in enumerate(a) for j,y in enumerate(b))


def hermite(n):
    H=[[1],[0,1]]
    for k in range(1,n):
        H.append(add(shift(H[k]),scale(H[k-1],-k)))
    return H[:n+1]


def derivative(a):
    return [i*a[i] for i in range(1,len(a))] or [0]


if __name__=="__main__":
    H=hermite(26)
    count=0
    for i,h in enumerate(H):
        assert len(h)==i+1 and h[-1]==1
        assert h==[(-1)**(i+j)*x for j,x in enumerate(h)]
        for j,g in enumerate(H):
            assert inner(h,g)==(factorial(i) if i==j else 0)
            count+=1
        if i:
            assert derivative(h)==scale(H[i-1],i)
        if i+1<len(H):
            assert shift(h)==add(H[i+1],scale(H[i-1],i)) if i else shift(h)==H[1]
    rng=Random(142)
    mixed=0
    for k in range(1,21):
        for trial in range(20):
            lower=[F(rng.randrange(-7,8),rng.randrange(1,8)) for _ in range(k)]
            Q=add(H[k],lower)
            norm=inner(Q,Q)
            assert norm==factorial(k)+inner(lower,lower)
            assert norm>=factorial(k)
            assert inner(shift(Q),shift(Q))<=4*(k+1)*norm
            assert inner(derivative(Q),derivative(Q))<=k*norm
            mixed+=1
    print(f"HERMITE_RANK_142_PASS orthogonal_pairs={count} mixed_polynomials={mixed}")

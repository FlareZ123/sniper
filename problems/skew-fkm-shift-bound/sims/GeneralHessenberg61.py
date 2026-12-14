#!/usr/bin/env python3
"""Exact four-row Hessenberg quotient and integral carry helper."""
from math import prod
from DenseFour61 import blocks
from DenseOuterPairs61 import shape, literal
from DenseFourComplete61 import factors, mul, carry


def quotient(m, x, k, z, t, s0, s1):
    assert 1 <= x <= m and 1 <= k <= m and 1 <= z <= m
    assert x+k <= m+1 and k+z <= m+1
    words, mult = shape(m, x, k, z)
    common = factors([m, x, k, z])
    d = 3*m-x-k-z+3
    out = [0]*(d+1)
    for C in range(8):
        fs = factors(words[C])
        assert all(fs[h] >= n for h,n in common.items())
        fs.subtract(common)
        pol = [mult[C]*t**C.bit_count()]
        for h, n in fs.items():
            for _ in range(n):
                pol = mul(pol, [t+h*s0, h*s1])
        for i,j in blocks(C):
            for h in range(1, j-i):
                pol = mul(pol, [h*s0-t, h*s1])
        assert len(pol) == d+1-C.bit_count()
        for j,c in enumerate(pol):
            out[j] += c
    return out


def small(m, x, k, z, cap=None):
    A = 4*m-x-k-z-1 if cap is None else cap
    d = 3*m-x-k-z+3
    c = quotient(m, x, k, z, 1, -1, 1)
    terms, ok = carry(c, A)
    for t in (2,4):
        v = sum(c*t**(d-b-j)*(t+1)**b*(t+A)**j
                for (b,j),c in terms.items())
        common = prod(prod(range(t+1,t+h)) for h in (m,x,k,z))
        assert t*common*v == literal(m,x,k,z,t), (m,x,k,z,t)
    return ok

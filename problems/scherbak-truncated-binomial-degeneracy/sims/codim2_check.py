#!/usr/bin/env python3
"""Independent exact Wronskian residual checker; no external dependencies.

Coefficient order is ascending. The residual is W_i/x^Z_i in the
increasing-degree flag, using successive binomial block differences.
"""
from fractions import Fraction
from itertools import product, combinations
from math import comb, prod, gcd
from functools import lru_cache


def trim(a):
    a = list(a)
    while a and a[-1] == 0:
        a.pop()
    return a


def rem(a, b):
    a, b = trim(a), trim(b)
    if not b:
        raise ZeroDivisionError
    while a and len(a) >= len(b):
        c = a[-1] / b[-1]
        k = len(a) - len(b)
        for j, v in enumerate(b):
            a[k+j] -= c * v
        a = trim(a)
    return a


def poly_gcd(a, b):
    a = list(map(Fraction, a)); b = list(map(Fraction, b))
    while b:
        a, b = b, rem(a, b)
    return tuple(v/a[-1] for v in a) if a else ()


def derivative(a):
    return tuple(i*v for i,v in enumerate(a) if i)


def evaluate(a, x):
    z = 0
    for v in reversed(a):
        z = z*x + v
    return z


def primitive(a):
    g = gcd(*a)
    return tuple(v//g for v in a)


@lru_cache(None)
def residual(d, ms):
    if not ms:
        return (1,)
    lo = [0] + [m+1 for m in ms[:-1]]
    a = [0]*(ms[-1]-len(ms)+2)
    for ex in product(*(range(l, h+1) for l,h in zip(lo,ms))):
        k = sum(e-l for e,l in zip(ex,lo))
        v = prod(ex[j]-ex[i] for j in range(len(ex)) for i in range(j))
        a[k] += v*prod(comb(d,e) for e in ex)
    assert a[0] and a[-1]
    return primitive(a)


def bad_prefix(d, ms):
    a = residual(d,ms)
    b = residual(d,ms[:-1])
    reasons=[]
    if evaluate(a,-1)==0: reasons.append('singular -1')
    if len(a)>1 and len(poly_gcd(a,derivative(a)))>1: reasons.append('multiple')
    if len(a)>1 and len(b)>1 and len(poly_gcd(a,b))>1: reasons.append('adjacent')
    return reasons


def finite_census(max_d=8):
    counts=[]
    for d in range(1,max_d+1):
        bad=[]
        for k in range(1,d+1):
            for ms in combinations(range(d),k):
                why=bad_prefix(d,ms)
                if why: bad.append((ms,why,residual(d,ms)))
        counts.append((d,2**d-1,bad))
    return counts


def classify_codim2(d,b):
    den = 4*d+(b-1)**2
    num = d*(b+1)**2
    return num%den==0 and b+1<=num//den<=d-1


def codim2_formula(d,b,k):
    if k<b:
        return primitive((k,d))
    u=k+1
    return primitive((u*(u-b),(2*d-b+1)*u-d*(b+1),d*(d-b)))


def check_formula(max_d=24):
    polynomials=0; classifications=0
    for d in range(3,max_d+1):
        for b in range(1,d):
            ms=tuple(m for m in range(1,d) if m!=b)
            observed=False
            for k in range(1,len(ms)+1):
                r=residual(d,ms[:k]); q=codim2_formula(d,b,k)
                assert r==q, (d,b,k,r,q)
                observed |= bool(bad_prefix(d,ms[:k]))
                polynomials+=1
            assert observed==classify_codim2(d,b),(d,b,observed)
            classifications+=1
    return polynomials,classifications


if __name__=='__main__':
    counts=finite_census()
    for d,n,bad in counts:
        print(f'd={d}, nonempty prefixes={n}, bad={len(bad)}')
        for x in bad: print(' ',x)
    assert all(not bad for d,n,bad in counts if d<=7)
    assert any(bad for d,n,bad in counts if d==8)
    print('codim2 formula checks, classifications:',check_formula())
    print('PASS')

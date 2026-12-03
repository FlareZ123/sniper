#!/usr/bin/env python3
"""Exact diagnostics for weighted integer tridiagonal positive-pivot bounds."""
from fractions import Fraction as F
from itertools import product
import argparse
import random


def cont(d, b):
    p, q = 0, 1
    for i,a in enumerate(d):
        p,q = q,a*q-(b[i-1]*p if i else 0)
    return q


def pivots(d,b):
    x, C = None, 1
    for i,a in enumerate(d):
        if i:
            C = b[i-1]*C+1
        if x == 0:
            x = None  # completed invertible zero-pivot pair, correction zero
        elif x is None:
            x = F(a)
        else:
            x = a-F(b[i-1])/x
        yield x,C


def check(d,b,Q):
    for x,C in pivots(d,b):
        if x is None or x == 0:
            continue
        if x>0:
            assert x>=F(1,C),(d,b,x,C)
        else:
            assert -x<=C,(d,b,x,C)
        a=(x.numerator-1)//x.denominator
        u=x-a
        assert 0<u<=1
        for q in range(1,Q+1):
            p=(u.numerator*q-1)//u.denominator
            if p>=0:
                assert (u.numerator*q-p*u.denominator)*C*q>=u.denominator,(d,b,x,C,p,q)


def sharp(b):
    d=tuple(w+1 for w in b)+(1,)
    ps=list(pivots(d,b))
    x,C=ps[-1]
    assert all(x>0 for x,C in ps)
    assert x==F(1,C) and cont(d,b)==1


def coordinate_witness(b,i,strict=False):
    L=len(b)+1
    left=b[:max(0,i-1)]
    right=b[i+1:]
    A=tuple(w+1 for w in left)+(1,) if i else ()
    B=(1,)+tuple(w+1 for w in right) if i<L-1 else ()
    lc=0 if not A else b[i-1]/list(pivots(A,left))[-1][0]
    rc=0 if not B else b[i]/list(pivots(B[::-1],right[::-1]))[-1][0]
    v=lc+rc
    assert int(v)==v
    d=A+(int(v)+int(strict),)+B
    ps=list(pivots(d,b))
    assert all(x>0 for x,C in ps[:-1])
    assert (ps[-1][0]>0) if strict else (ps[-1][0]==0)
    if strict:
        for j in range(L):
            d1=d[:j]+(d[j]-1,)+d[j+1:]
            assert not all(x is not None and x>0 for x,C in pivots(d1,b))
    return d


if __name__=='__main__':
    ap=argparse.ArgumentParser()
    ap.add_argument('--length',type=int,default=6)
    ap.add_argument('--denominators',type=int,default=16)
    ap.add_argument('--random',type=int,default=10000)
    a=ap.parse_args()
    count=0
    for L in range(1,a.length+1):
        for d in product(range(-1,6),*[range(1,6)]*(L-1)):
            check(d,(2,)*(L-1),a.denominators)
            count+=1
    print('uniform signed words',count)
    rng=random.Random(51)
    for _ in range(a.random):
        L=rng.randrange(1,15)
        b=tuple(rng.randrange(1,10) for _ in range(L-1))
        d=(rng.randrange(-1,12),)+tuple(rng.randrange(1,15) for _ in b)
        check(d,b,a.denominators)
        sharp(b)
        if L>=2:
            for i in [0,L-1,rng.randrange(L)]:
                coordinate_witness(b,i)
                coordinate_witness(b,i,True)
    print('weighted random words and sharpness checks',a.random)

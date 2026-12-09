#!/usr/bin/env python3
"""Exact trace diagnostics for the concentrated triple-deficit theorem.
Reuses rational cyclotomic arithmetic from dyadic_deficit_agent101.py.
"""
from fractions import Fraction as F
from itertools import combinations_with_replacement
from math import gcd
from random import Random
from dyadic_deficit_agent101 import Field, single


def trace(h, x):
    # normalized Galois trace in Q[zeta]/(zeta^h+1) is constant coefficient.
    # Each nonconstant monomial has conjugate sum zero: odd roots sum to zero.
    return x[0]


def direct_trace(field, x):
    h=field.h;s=field.zero
    for a in range(1,2*h,2):
        y=field.zero
        for i,v in enumerate(x):
            y=field.add(y,field.scale(field.zeta(a*i),v))
        s=field.add(s,y)
    assert all(v==0 for v in s[1:])
    return s[0]/h


def trace_prod(a,b):
    return a[0]*b[0]-sum(x*y for x,y in zip(a[1:],reversed(b[1:])))

def e2_trace(field, extras, cot):
    s=field.zero;p=F(0)
    for t in extras:
        p+=trace_prod(s,cot[t]);s=field.add(s,cot[t])
    return p


def check():
    phase_checks=profiles=literal=0;rng=Random(10103)
    for h in (2,4,8,16,32):
        field=Field(h);cot={t:field.cot(t) for t in range(1,2*h)}
        for t,x in cot.items():
            H=h//gcd(t,h);sq=field.mul(x,x)
            assert trace(h,sq)==1-H
            if h<=16:assert direct_trace(field,sq)==1-H
            assert trace_prod(x,x)==1-H
            phase_checks+=1
        bound=F(3*h*h-4*h-2,4)
        assert bound<h*h-h
        if h<=4:
            pairs=((ev,od) for ev in combinations_with_replacement(range(2,2*h,2),h+2)
                           for od in combinations_with_replacement(range(1,2*h,2),h-1))
        else:
            pairs=((tuple(rng.randrange(2,2*h,2) for _ in range(h+2)),
                    tuple(rng.randrange(1,2*h,2) for _ in range(h-1))) for _ in range(30))
        for ev,od in pairs:
            extras=ev+od
            v=e2_trace(field,extras,cot)
            assert v<=bound
            if h<=16 and literal<80:
                a=rng.randrange(3,10,2);b=rng.randrange(1,8,2)
                k=(a+b)//2
                assert v<F(2*h*h*k,a-2)-h
                assert not single(h,a,b,3,extras)
                literal+=1
            profiles+=1
    print('PASS:',phase_checks,'individual exact traces;',profiles,'profile traces;',literal,'literal coefficient checks')

if __name__=='__main__':check()

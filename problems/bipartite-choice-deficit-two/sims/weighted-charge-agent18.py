#!/usr/bin/env python3
"""Exact rational algebra checks for finite-core weighted extension bound."""
from fractions import Fraction as F
from math import factorial
from random import Random

def bound(a,n):
    return a/(1+a-a/n)

def check():
    for n in range(3,21):
        for k in range(101):
            a=F(k,100); t=a/n
            for b in (F(0),a):
                tangent=(b-t*t)/(1-t)**2
                assert (1+a)*b>=tangent
            den=(n-a)*(n+(n-1)*a)
            lhs=1-1/(n-a)-F(n-1)/(n+(n-1)*a)
            rhs=a*(n*(n-2)-(n-1)*a)/den
            assert lhs==rhs>=0
    rng=Random(18)
    for n in (3,4,5,6,9,20):
        for _ in range(500):
            bs=[rng.randrange(11) for _ in range(n)];tot=sum(bs)
            if not tot: continue
            a=F(rng.randrange(101),100)
            bs=[a*F(b,tot) for b in bs]
            A=sum(b*min(1+a,1/(1-b) if b<1 else 1+a) for b in bs)
            assert A>=a/(1-a/n)
            assert A/(1+A)>=bound(a,n)
    eu=sum(F(1,factorial(i)) for i in range(7))+F(1,5040)*F(8,7)
    assert eu<F(2719,1000)
    p=F(1719,2719)
    assert p**3<F(455,1000)*F(5,9)==F(91,360)
    assert p**3<F(11,16)**2*F(6,11)==F(33,128)
    assert p*p<F(161,400)
    print('PASS: 1818 tangent/derivative endpoint cases; 3000 group allocations; rational structural margins')
    print('upper p^3 =',p**3,'one-core margin =',F(91,360)-p**3,'two-core margin =',F(33,128)-p**3)

if __name__=='__main__':check()

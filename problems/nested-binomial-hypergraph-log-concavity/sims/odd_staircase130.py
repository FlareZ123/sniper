#!/usr/bin/env python3
"""Exact rational checks for the odd-count staircase theorem."""
from fractions import Fraction as F
from odd_polylog130 import exp_bounds


def B(t,k):
    p=F(1)
    for i in range(1,k+1): p*=1+t/i
    return p


def derivative(t,k,d):
    t=F(t); b=B(t,k); c=b*(1+t/(k+1))
    s=sum((b/(b+i) for i in range(d)),F(0))
    z=sum((c/(c+i) for i in range(d)),F(0))
    a=sum((1/(t+i) for i in range(1,k+1)),F(0))
    return b, s, (k+1)*s*a-k*z*(a+1/(t+k+1))


def main():
    assert exp_bounds(F(14,10))[0]>4
    assert F(3,2)-F(14,10)==F(1,10)
    assert F(1,10)*F(2,5)/(47*69*94)>F(1,10**7)
    assert F(1,10)/(47*69)>F(48,10**11)
    assert 6*exp_bounds(F(1))[1]<17
    assert F(11,900)*(1+F(1,45000))<F(13,1000)
    assert F(3,2)/900*(1+F(1,45000))<F(2,1000)
    assert F(98,100)*F(99,100)/121>F(1,1000)
    assert exp_bounds(F(21))[1]<F(10**11,50)
    assert F(3,1)/(F(5,4)*3-F(1,4))==F(6,7)
    assert F(21,7)-F(13,7)>1
    assert F(5,4)*2/(1+F(5,4)*2)>F(1,2)
    # The derivative inequalities themselves are exact rational functions
    # of t,k,d; these examples supplement, rather than replace, the proof.
    checked=0
    for t in (F(49), F(101,2), F(99), F(501,2)):
        for k in (3,7,30,100,1000):
            for d in (2,5,11):
                b,s,h=derivative(t,k,d)
                if b>=900*d*(t+1):
                    assert h>F(d,1000)/(t+1)**2
                    checked+=1
    print('staircase scalar checks PASS;',checked,'exact rational derivative cases PASS')

if __name__=='__main__': main()

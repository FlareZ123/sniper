#!/usr/bin/env python3
"""Exact scalar checks for the log-square rising-edge theorem.

No numerical root search. All transcendental endpoint comparisons use
rational Taylor enclosures. The analytic proofs and inherited bulk remain
separate written arguments.
"""
from fractions import Fraction as F
from math import prod, factorial


def exp_bounds(x, N=100):
    x = F(x)
    assert 0 <= x < N + 2
    term = total = F(1)
    for i in range(1, N + 1):
        term *= x / i
        total += term
    first = term*x/(N+1)
    return total, total + first/(1-x/(N+2))


def above(x, y):
    assert exp_bounds(x)[0] > F(y), (x, y)


def below(x, y):
    assert exp_bounds(x)[1] < F(y), (x, y)


def main():
    above(1, 2)
    below(1, F(11,4))
    below(F(19,4), 128)
    below(F(1,2), 2)
    below(F(38,25), 5)
    below(F(151,100), 5)
    below(2, 8)
    above(F(32,5), 576)
    above(F(19,25), F(17,8))
    above(F(7,10), F(400,199))
    above(F(9,100)*64, F(101,99)*F(9,2))
    assert 2**64 > 1000*64**4
    assert F(15,32)*F(19,4)-F(1,8) > 2
    assert 1+F(65,64)**2/2 < F(38,25)
    assert 25*F(65,64) < 36
    assert F(5,16) < F(1,3)
    assert 1+F(81,64)**2/2 < 2
    assert 2**32 > 16**2*128  # e^16 >16 sqrt(128)
    assert F(1,8)+F(22,25)*64 < F(9,10)*64
    assert F(1,12)+F(51,128) < F(1,2)
    assert 2*F(15,16)**64 < 1
    assert F(32,41)-F(2,64) > F(1,3)
    assert F(5,256)<F(1,50)
    assert F(405,512)<F(4,5)
    assert F(1,64)**9 < F(1,2000)
    assert F(1,64)+F(1,4096*64)<F(1,32)
    q=F(1,1000); l=3*q
    s0=q/(1-q); s1=q/(1-q)**2; s2=q*(1+q)/(1-q)**3
    assert 2*s0+s1/4+q < F(1,100)
    assert l/(1-l)+s0+q < 6*q
    assert l/(1-l)+F(5,4)*s0+s1/4+q < 8*q
    assert 1+F(5,4)+l/(1-l)+F(5,4)*s0+s1/4 < 3
    assert l/(1-l)**2+F(5,4)*s0+F(3,2)*s1+s2/4 < F(1,50)
    assert F(9,10)/(2*F(51,50)**2)-F(3,100)>F(1,3)
    assert F(3,2*1000)<F(1,100)
    assert F(142,100)*(1-F(4,1000))>F(140,100)
    assert F(65,2**64)<F(1,1000)
    # Exact finite regression of the factor curvature identity, not a proof.
    checked=0
    for T in (F(5,2), F(49), F(4096), F(12345,2)):
        B=lambda k: prod(T+i for i in range(k))/factorial(k)
        for k in range(2,25):
            v=B(k); g=(T-1)/((k+1)*(T+k-1))
            for j in (0,1,7,64,1000):
                f=(1-j*(T-2)/v)/(1+j/v)**2
                assert (B(k-1)+j)*(B(k+1)+j)/(v+j)**2 == 1-g*f
                checked+=1
    print(f'PASS: exact endpoint/geometric inequalities; {checked} factor identities')


if __name__ == '__main__':
    main()

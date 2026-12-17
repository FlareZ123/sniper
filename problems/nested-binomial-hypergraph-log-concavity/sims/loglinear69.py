#!/usr/bin/env python3
"""Exact scalar checks for the adaptive log-linear odd-root theorem.

These check the explicit constants in the proof, not the analytic
Rouche argument or the inherited parity-free bulk theorem.
"""
from fractions import Fraction as F


def exp_bounds(x, N=120):
    x = F(x)
    assert 0 <= x < N+2
    term = total = F(1)
    for i in range(1, N+1):
        term *= x/i
        total += term
    return total, total+(term*x/(N+1))/(1-x/(N+2))


def above(x,y):
    assert exp_bounds(x)[0] > F(y), (x,y)


def below(x,y):
    assert exp_bounds(x)[1] < F(y), (x,y)


def main():
    # Elementary logarithm and exponential comparisons.
    below(F(129,100), F(40,11))
    below(F(189,100), F(20,3))
    below(F(23,10), 10)
    above(4, F(176,5))
    above(F(11,100)*64, 1000)
    below(F(11,20), F(7,4))
    below(F(31,20), 5)
    above(F(32,5), 576)
    below(F(151,100), 5)
    below(1,F(11,4))
    above(F(99,100), F(8,3))
    above(7,1000)
    above(F(1,1000),1)  # positive endpoint
    below(F(5,7)+F(1,1000), F(41,20))
    below(F(3,4)+F(1,1000), F(17,8))
    below(F(4,5)+F(1,1000), F(9,4))
    below(F(1001,1000),F(11,4))
    below(F(1,4000*128), F(10001,10000))
    # B_b / T > 1000 d: three bands, use monotonicity in T.
    rA=F(83,160)*F(229,100)-F(3,32)+F(171,320)*F(83,160)/(2*F(51,20))
    rB=F(67,160)*F(289,100)-F(3,32)
    rC=F(59,160)*F(33,10)-F(3,32)
    assert min(rA,rB,rC)>F(111,100)
    assert F(126,225)/F(49,32)-F(1,2000)>F(1,3)
    assert F(1,64)+F(1,128000)<F(1,32)
    assert F(3,4000)+F(1,256000)<F(1,1000)
    assert 2*F(99,100)**128<1
    assert 576**2 > (2*5)**2*128
    assert (F(65,64)+F(2,64))/(4000*2)<F(1,100)
    # Bounds x/L, x/T from x/T <= (j+1)/(T+j-1)*exp(R/(2d)).
    factor=F(10001,10000)
    def rmax(c): return F(49,32)/(c+F(3,2)-F(1,64))*factor
    bands=[(F(2),F(5,2),F(97,100),F(44,100)),
           (F(5,2),F(3),F(103,100),F(39,100)),
           (F(3),F(4),F(9,8),F(7,20)),
           (F(4),F(8),F(13,10),F(7,25)),
           (F(8),None,F(31,20),F(1,5))]
    for lo,hi,x,r in bands:
        assert rmax(lo)<r
        if hi is not None: assert hi*rmax(hi)<x
        else: assert F(3,2)+F(3,64)<x
    # For k<b: A_k*x^k <= exp(L*(f^2/(2c)+f(1+log(x/f)))).
    # Each row has c lower endpoint, f upper bound for b/L, x upper,
    # logarithm ceiling, exponent ceiling, and the resulting base term/d.
    rows=[(F(2),F(11,20),F(97,100),F(57,100),F(94,100),F(1,40),F(44,100),F(36,205)),
          (F(5,2),F(11,20),F(103,100),F(63,100),F(957,1000),F(7,100),F(39,100),F(72,425)),
          (F(3),F(9,20),F(9,8),F(92,100),F(9,10),F(1,500),F(7,20),F(4,25)),
          (F(4),F(2,5),F(13,10),F(6,5),F(9,10),F(1,500),F(7,25),F(36,275)),
          (F(8),F(2,5),F(31,20),F(136,100),F(954,1000),F(6,100),F(1,5),F(36,275))]
    for i,(c,f,x,logcap,expcap,base,r,p) in enumerate(rows):
        above(logcap,x/f)
        assert f*f/(2*c)+f*(1+logcap)<=expcap
        above((1-expcap)*64,1/base)
        assert base+r*r/2 < F(19,20)*p
        if i<4: assert F(3,8)*r < F(19,20)*p
        else: assert F(101,1000)<F(19,20)*p
    assert (F(1001,1000)*F(1,1000)+F(7,1000))<F(1,100)
    assert F(9,10)/(2*F(7,4)**2)-F(3,100)>F(1,10)
    assert F(3,2000)<F(1,100)
    assert F(1,20)-F(1,32)==F(3,160)
    assert F(3,160)*1000*64**3>6
    assert F(31,20)<F(1000,1000)*64**3
    print('PASS: log-linear exact scalar replay; five prefix bands and three tail bands')

if __name__ == '__main__': main()

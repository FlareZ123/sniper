#!/usr/bin/env python3
"""Exact scalar checks for high-girth-cavity-agent13.md. Standard library only."""
from fractions import Fraction as Q
from math import factorial

def exp_bounds(t, n):
    """For nonnegative rational t, sum through n, bound geometric positive tail."""
    assert t >= 0 and t < n + 2
    a=sum((t**k/Q(factorial(k)) for k in range(n+1)), Q(0))
    tail=t**(n+1)/factorial(n+1)/(1-t/Q(n+2))
    return a,a+tail

def log2_bounds(n=12):
    t=Q(1,3)
    a=2*sum((t**(2*k+1)/(2*k+1) for k in range(n+1)),Q(0))
    return a,a+2*t**(2*n+3)/((2*n+3)*(1-t*t))

wl,wu=Q(14,25),Q(56715,100000)
assert wl*exp_bounds(wl,24)[1]<1<wu*exp_bounds(wu,24)[0]
assert wl*(1-wl)/(1+wl)<Q(4,25)
log2lo,log2hi=log2_bounds()
assert 2*log2lo-1>Q(8,21)
assert log2hi<Q(693148,1000000)
s,a=Q(13,50),Q(4,25)
assert s==Q(13,8)*a
assert (1-s)*(1-s-a)-a>0
assert (1-s+s*s/2)*(s+a+a*s*s/(1-s))-a*s<Q(3,10)<wl*wl
eta=Q(361,100000)
assert exp_bounds(Q(45,8),60)[0]*eta>1
# log(10000)<10 follows from exp(10)>10000
assert exp_bounds(Q(10),40)[0]>10000
rate=Q(693148,1000000)*(wu*wu+eta)+Q(1,15000)+Q(60,2**32)
assert rate<Q(2256,10000), (float(rate),rate)
# p<exp(-0.45866): 1-1/e < exp(-0.45866)
ehi=exp_bounds(Q(1),24)[1]
assert (1-1/ehi)*exp_bounds(Q(45866,100000),24)[1]<1
assert Q(2256,10000)*67<Q(45866,200000)*66
assert Q(2256,10000)<Q(45866,200000)
print('PASS: all rational cavity and girth-66 scalar inequalities')
print('rate upper =',rate, '(< 2256/10000)')

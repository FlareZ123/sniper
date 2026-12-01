#!/usr/bin/env python3
"""Exact rational three-atom Dickman perturbation; no floating point."""
from fractions import Fraction as Q
from itertools import combinations_with_replacement

def log_interval(z):
    assert 1<=z<=2
    t=(z-1)/(z+1)
    L=2*sum((t**(2*j+1)/Q(2*j+1) for j in range(10)),Q(0))
    U=L+2*t**21/(21*(1-t*t))
    return L,U

a=Q(5093,10000)
b=[Q(4340,10000),Q(4530,10000),Q(4907,10000)]
s=[Q(1044,10000),Q(2026,10000),Q(2425,10000)]
assert Q(1,2)<a<1 and Q(1,3)<min(b)<=max(b)<a
terms=[(Q(0),Q(1))]+list(zip(b,s))
terms += [(b[i]+b[j],s[i]*s[j]/(2 if i==j else 1))
          for i,j in combinations_with_replacement(range(len(b)),2)]
assert max(y for y,w in terms)<1

def rho_low(z):
    assert 0<z<2*a
    return 1 if z<=a else 1-log_interval(z/a)[1]

for x in sorted({y for y,w in terms if y>0}|{Q(1)}):
    L=sum(w*rho_low(x-y) for y,w in terms if y<x)
    assert L>=1
    print('left limit',x,'slack >=', (L-1)*10**6//1,'* 10^-6')
# log gain = log(1/a) - sum s > 0.1252, beats old exponent
L=log_interval(1/a)[0]-sum(s)
assert L>Q(313,2500)>Q(58397592449,480000000000)
print('C_* <= (5093/10000) exp(gamma+5495/10000) < exp(gamma-313/2500)')

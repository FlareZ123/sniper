"""Exact rational constants for locally sparse branch packing; no dependencies."""
from fractions import Fraction as Q
from math import comb

def exp_upper(x, n=16):
    term = total = Q(1)
    for k in range(1, n+1):
        term *= x/k
        total += term
    # Ratio of successive terms after the first omitted term is <= x/(n+2).
    assert x < n+2
    return total + term*x/(n+1)/(1-x/(n+2))

d=128
C,L=Q(16,5),Q(48,5)
x=Q(36,d*d)
assert 36*(1-x)**(2*d-2) > Q(512,25)
assert d*comb(d-1,27)*(2*C/d/(1-x)**d)**27 < Q(1,160)
assert 160*Q(7,10)**33 < Q(1,160)
assert 160+Q(378*128,101) < 27*36
assert 1/(1-Q(36,1)/(160-Q(36,160))) < Q(13,10)
assert 2*Q(11,4)*C*Q(13,10)/(Q(5,24)*160) < Q(7,10)
pi=Q(159,160)
B=C/(1-2*C*L/d)
assert 1/(pi*(1-B/d)*(1-L/d)) < Q(23,20)
assert exp_upper(Q(23,20)) < C*pi

D=8192
C,L=Q(5),Q(16,3)
pi=Q(1023,1024)
assert 64*(1-Q(128,D)) > 50
assert Q(64,D)/(1-Q(64,D*D)) < Q(1,101)
assert 1010*Q(11,4)/D < Q(1,2)
assert Q(3,2)*D*Q(1,2)**81 < Q(1,1024)
for lam,eps,jmax,pmin,emax in [
    (Q(1),Q(1,360),Q(7,5),Q(21,25),Q(41,10)),
    (Q(3,2),Q(1,4000),Q(25,16),Q(197,200),Q(24,5)),
]:
    a=2*L*L*eps
    A=a+(2*C*L*lam+C)/D
    assert A<1
    J=(lam+a)/((1-A)*pi*(1-L/D))
    P0=1-a/(1-L/D)**2
    assert J<jmax and P0>pmin
    assert exp_upper(jmax)<emax
    assert pi*pmin/emax>Q(1,5)
print("All exact rational inequalities passed.")

#!/usr/bin/env python3
"""Exact rational certificate for numerical inequalities in Agent 7's two sign proofs.
All logarithmic comparisons use the atanh series with a rigorous geometric tail.
The external Laurent/Bugeaud theorems and analytic monotonicity arguments are
separate hypotheses/proof obligations in the manuscript.
"""
from fractions import Fraction as F

def log_unit(x, n=40):
    assert 1 <= x <= 2
    z = (x-1)/(x+1)
    lower = 2*sum((z**(2*j+1)/F(2*j+1) for j in range(n)), F(0))
    upper = lower + 2*z**(2*n+1)/((2*n+1)*(1-z*z))
    return lower, upper

L2,U2 = log_unit(F(2))

def log_bounds(x):
    x=F(x)
    if x<1:
        l,h=log_bounds(1/x)
        return -h,-l
    k=0
    while x>=2:
        k+=1;x/=2
    l,h=log_unit(x)
    return l+k*L2,h+k*U2

def log_gt(x,b):
    assert log_bounds(x)[0]>F(b),(x,b,log_bounds(x))

def log_lt(x,b):
    assert log_bounds(x)[1]<F(b),(x,b,log_bounds(x))

t=F('12.6')
log_gt(2,F(2,3));log_lt(2,'0.7')
log_gt(300000,'12.6');log_lt(300000,13)
log_lt(360000,'12.8');log_lt(6000000,16)
log_lt(3*(t+F('.7')),3*t/10)
assert 1/(t+F('.7'))<F('.3')
assert F('1.3')*t+F('1.08')<F('1.43')*t and 18<F('1.43')*t
C1=F('20.3')*F('1.3')*F('1.43')**2
assert C1+F('.7')/t**4<54
assert F(54*13**3,300000)<F('.4')
assert F('.6')**2*300000**2>2*300000+1
assert F('.7')<F('.056')*t and F('1.78')<F('.142')*t and 14<F('1.142')*t
C2=F('22.1')*F('1.056')*F('1.142')**2
assert C2+F('.7')/t**4<31
assert F(31*13**3,300000)<F('.23')
assert 2/F('.77')<F('2.6')
assert t**2*(F('7.4')*t-88)>1
assert F(88*13**2,300000)<F('.05')
log_gt(F('.77'),'-.27');log_gt(t-F('.27'),'2.5')
log_gt(8,'2.0794');log_lt(8,'2.08')
log_lt(F('2.08'),'.74')
assert 213/F('2.0794')**4<F('11.4')
assert 6*F('2.08')==F('12.48')
assert 2/(t+F('.05'))+2/(t-F('1.07'))<1 and 3/t<1
T=F('12.8')
V=2+F('11.4')*(T+F('.05'))**2*max(T-F('1.07'),F('12.48'))**2+31*T**3
assert V<360000
assert 81*16**4<6000000
assert 2*360000<2**20
Q=2**56
assert 2*Q*F(1,3)**41/(41*(1-F(1,9)))<1
print('all cutoff inequalities certified')
print('F(12.8) =',V)
print('all-even bound at log b <16:',81*16**4)

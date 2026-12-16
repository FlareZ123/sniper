#!/usr/bin/env python3
"""Exact rational arithmetic for the endpoint-atom stability refinement."""
from fractions import Fraction as F

def q(x): return F(str(x))
D0=q('3e-33'); wmax=q('5.5e-17')
assert D0<wmax*wmax
ell=q('.00084'); tau_lo=q('1e-9'); tau_hi=q('2.6e-9')
row=q(69); k_norm=q(5)
assert q('2.798e-9')/(ell/2+(q(611)/q('.5')+row*k_norm)*ell**2/4)/30 > q('1e-7')
assert q('1e-4')*(q('.0008')-tau_hi)**2/4>q('1.5e-11')
assert q(5774)**2*q('3e-8')>1
assert q(5774)+q('1e-8')*wmax/(q('3e-8')*q('1e-9')**2)<6000
assert q(6000)+90+wmax<7000
assert (1+q('1e7'))/q('3e5')+q('3e5')/2+1/(q('1.5e-11')*q('3e5'))<q('4e5')
assert (1+q('1e7'))/5000+q(5000)/8<3000
assert 3000+q('2002')*wmax/8<3001
d=q('.0015'); dist=q('.23')*d
for power,num,lim in [(1,1,120),(2,5,q('2e6')),(3,36,q('4e10'))]:
    assert d*q(num)**2 < q(lim)**2 * dist**(2*power)
for power,num,lim in [(1,1,3000),(2,5,q('5e7')),(3,36,q('9e11'))]:
    assert q(num) < q(lim)*dist**power
weighted_lambda=3001*120+(q('1.1e7')*q('2e6')+1001*q('4e10'))*wmax+q('8e5')*120
assert weighted_lambda<q('9.7e7')
assert weighted_lambda+q('2e6')*6000/2<q('6.2e9')
vertex=2*(3001+(q('1.1e7')+1001)*wmax+q('8e5'))+7000
assert vertex<q('1.62e6')
a=q('2.16'); inv=q(8)/3; c=q('6.2e9')
assert (1+a*inv)/(1-a/3)<25
assert (a*inv*c+q('1.62e6'))/(1-a/3)<q('1.28e11')
assert q(25)/3+inv<=11
assert q('1.28e11')/3+inv*c<=q('5.92e10')
assert 3000+3000*6000+2*q('4e5')<q('1.9e7')
assert ell*q('1.9e7')+2*7000<30000
lambda_gap=2*(3001*3000+(q('1.1e7')*q('5e7')+1001*q('9e11'))*wmax+q('8e5')*3000)
assert lambda_gap<q('4.9e9')
assert ell**2/2*(q(25)/4+138*11+1)<q('.0006')
assert ell**2/2*(q('1.28e11')/4+138*q('5.92e10')+q('4.9e9'))+30000<q('3e6')
assert q('3e6')*wmax < (q('1.99')-q('.67')-6*q('.0006'))*tau_lo*q('.14')
print('PASS: all endpoint-atom stability constants; Delta > 3e-33')

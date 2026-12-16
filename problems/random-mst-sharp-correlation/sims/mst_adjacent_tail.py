#!/usr/bin/env python3
"""Exact scalar checks for adjacent monotonicity at N>=16384.
All exponent estimates via rational Taylor series with positive geometric tail.
"""
from fractions import Fraction as F
from math import factorial
D=10**12

def exp_bounds(x,M=120):
    assert 0<=x<M+2
    s=t=F(1)
    for j in range(1,M+1):
        t=t*x/j
        s+=t
    nxt=t*x/(M+1)
    return s,s+nxt/(1-x/(M+2))

def ceilq(x): return F(-((-x.numerator*D)//x.denominator),D)
def floorq(x): return F((x.numerator*D)//x.denominator,D)
def ext_upper(lam):
    q=ceilq(1/lam)
    for _ in range(12):
        lo,_=exp_bounds(lam*(1-q),30)
        q=ceilq(1/lo)
    return q

# Uniform ordinary tree lower bound (and P lower bound, which has greater linear surplus).
assert all(sum(i*i for i in range(1,k+1))<=(k-1)*(271-k) for k in range(2,21))
assert sum(F(1,k**3) for k in range(1,21))>F(6,5)
# V product >=1 for k<=400, N>=16384, by the logarithmic lower bound.
assert all(sum(i*i for i in range(k))<=2*(2*k+1)*(16384-k) for k in range(3,401))
lb=0
for k in range(3,401):
    a=1; u=0
    for ell in range(1,k+1):
        a*=k-ell+1
        if ell>=3:u+=a*k**(k-ell)
    assert u%(2*k)==0
    lb+=D*(u//(2*k))//k**(k+1)
assert lb>310000000000
print('V partial lower:',lb,'/ 10^12')
# Pseudoforest probability at p=(6/5)/N via saddle Cauchy bound.
assert sum((-1)**(j+1)*F(1,5)**j/j for j in range(1,6))<F(11,60)-F(1,1000)
# exp(3.306)<30, 16384^(3/4)<1450, and 30*1450*exp(-16.384)<1/250.
assert exp_bounds(F(3306,1000),40)[1]<30
assert 1450**4>16384**3
assert 30*1450/exp_bounds(F(16384,1000),120)[0]<F(1,250)
assert F(6,5)/(1-F(6,5*16384))+F(2*(16384+1),16384-3)*F(1,250)<F(1209,1000)
# root-tree tail at m>=16375: m*exp(9-.003m)<1e-8, decreasing in m.
assert F(16375)/exp_bounds(F(3*16375,1000)-9,120)[0]<F(1,10**8)
# Uniform Q leaf integral, k=3,...,10 and c=1.5,...,6.
# q(c)^{A_k} >= exp[-1.001(k-1)c] for N>=16384.
assert F(16384,16384-6)<F(1001,1000)
# Falling factorial >=1-45/N.
assert 1-F(45,16384)>F(997,1000)
qtotal=F(0)
for i in range(150,600):
    a=F(i,100); b=F(i+1,100)
    r=1-ext_upper(F(94,100)*a)-F(1,10**8)
    assert r>0
    for k in range(3,11):
        w=F((k-2)*(k-1)**(k-2),2)
        _,ehi=exp_bounds(F(1001,1000)*(k-1)*b)
        elow=floorq(1/ehi)
        term=F(997,1000)*k*w/factorial(k)*a**k*elow*r/100
        qtotal+=floorq(term)
assert qtotal>F(255,1000)
print('Q lower:',qtotal,'=',float(qtotal))
assert F(6,5)+F(31,100)+qtotal/2-F(1209,1000)>F(2,5)
print('PASS analytic tail')

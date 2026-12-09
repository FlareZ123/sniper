#!/usr/bin/env python3
"""Exact scalar and PGW occupancy inequalities for leaf-weighted curvature.
Compile the companion C++ with -std=c++17 -O3, then supply executable path.
Only rational/integer arithmetic affects assertions; printed decimals aid reading.
"""
from fractions import Fraction as F
from math import factorial
from subprocess import run
from sys import argv
TABLE=[('1.2','1.4','20'),('1.4','1.6','6'),('1.6','1.8','3.8'),
       ('1.8','1.9','3'),('1.9','1.95','2.65'),('1.95','2','2.4'),
       ('2','2.025','2.25'),('2.025','2.05','2.15')]
N=1000; DEPTH=12; D=14; S=10**9; SCALE=10**8
def expneg(x):
    assert 0<=x<32
    s=sum((x**k/F(factorial(k)) for k in range(31)),F(0))
    err=x**31/F(factorial(31))/(1-x/32)
    return 1/(s+err),1/s
def upper_u(t):
    l,h=0,SCALE
    while h-l>1:
        m=(l+h)//2; x=F(m,SCALE)
        if 4*x*x>=t*(1-x*x)**2:h=m
        else:l=m
    return F(h,SCALE)
def gamma_upper(c):
    l,h=0,SCALE
    while h-l>1:
        m=(l+h)//2;x=F(m,SCALE)
        if x>=expneg(c*x)[1]:h=m
        else:l=m
    return F(h,SCALE)
def poisson_lower(c):
    lo=expneg(c)[0]
    return [int(S*lo*c**d/F(factorial(d))) for d in range(D+1)]
for astr,bstr,tstr in TABLE:
    a,b,T=map(F,(astr,bstr,tstr))
    assert 1<=a<=b and T>=1
    lam=b*expneg(b)[0]
    u0,u1,u2=map(upper_u,(T,T/(1+T),F(1,4)))
    assert 0<u2<=u1<=u0<1
    contraction=b*(u2+(u0-u2+lam*(u1-u2))*expneg(lam)[1])
    assert contraction<1
    g=gamma_upper(a)
    target=F(2,3)*(g+a*g*g/2)
    data=[N,DEPTH,T.numerator,T.denominator,D,S,*poisson_lower(a),*poisson_lower(b)]
    out=run([argv[1]],input=' '.join(map(str,data)),text=True,check=True,capture_output=True).stdout.split()
    occ=F(*map(int,out))
    assert occ>target, (a,b,T,occ,target)
    print(astr,bstr,tstr, 'contract<=', f'{float(contraction):.9f}',
          'occupation>=', f'{float(occ):.9f}', 'tail<=', f'{float(target):.9f}',
          'margin>=', f'{float(occ-target):.9f}', flush=True)

#!/usr/bin/env python3
"""Exact rational certificate for narrow-block long-run bound (Agent 64)."""
from fractions import Fraction as F
from math import comb
A=F(6,11); B=F(144,121); q=A*B
# S_N(E) coefficient polynomials, ascending in E; degrees in N 0,1,2.
p=[[F(1),F(1,2),F(1,2)], [F(0),F(1,3),F(1,2),F(1,6)], [F(0),F(-1,4),F(1,4)]]
# N coefficient: E + E(E-1) + E(E-1)(E-2)/6 = E^3/6+E^2/2+E/3.
def val(poly,x): return sum(c*x**i for i,c in enumerate(poly))
def shift(poly,h): return [sum(c*comb(i,j)*h**(i-j) for i,c in enumerate(poly) if i>=j) for j in range(len(poly))]
def mul(u,v):
    z=[F(0)]*(len(u)+len(v)-1)
    for i,x in enumerate(u):
        for j,y in enumerate(v):z[i+j]+=x*y
    return z
M=[1/(1-q)]
for m in range(1,5):M.append(q*sum(comb(m,j)*M[j] for j in range(m))/(1-q))
tail=[4/(1-A)+A/(1-A)**2,1/(1-A)]
coeff=[]
for poly in p:
    small=tail[0]*(val(poly,0)+B*val(poly,1))
    large=B**2*sum(c*M[j] for j,c in enumerate(mul(shift(poly,2),tail)))
    coeff.append(small+large)
print('coefficients', *coeff)
assert all(c<=m for c,m in zip(coeff,[1165,3668,388]))
for a in (2,3):
    for b in (2,3):
        x=121*a*b-144*(b-1); y=121*a*b-144*b*(a-1)
        det=x*y-144**2*(b-1)**2*(a-1)
        assert min(x,y,det)>=0
        print('norm certificate',a,b,x,y,det)
P=lambda N:1165+3668*N+388*N*N
k=200
z=F(P(k+1)*11**(k-1),12**(k-1))+F(2,2**k)
assert z<F(1,2)
assert 11*202**2<12*201**2
print('k=200 bound < 1/2:',float(z))

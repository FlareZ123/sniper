#!/usr/bin/env python3
"""Exact Bernstein certificate for the normalized weighted-leverage inequality.

No numerical arithmetic or third-party packages.  Polynomials are sparse integer
power-basis dictionaries in (z,w,u,v), all in [0,1].  Each Bernstein coefficient
is scaled by the product of LCMs of the relevant binomial denominators.
"""
from itertools import product
from math import comb, lcm
from collections import defaultdict
from fractions import Fraction as F

ZERO = (0,0,0,0)

class Poly:
    def __init__(self, value=0):
        self.c = value if isinstance(value, dict) else ({ZERO: value} if value else {})
    def __add__(self, rhs):
        rhs = rhs if isinstance(rhs,Poly) else Poly(rhs)
        out = self.c.copy()
        for k,b in rhs.c.items(): out[k] = out.get(k,0)+b
        return Poly({k:b for k,b in out.items() if b})
    __radd__=__add__
    def __neg__(self): return Poly({k:-b for k,b in self.c.items()})
    def __sub__(self, rhs): return self + (-rhs if isinstance(rhs,Poly) else -rhs)
    def __rsub__(self, rhs): return -self + rhs
    def __mul__(self, rhs):
        rhs=rhs if isinstance(rhs,Poly) else Poly(rhs)
        out=defaultdict(int)
        for k,a in self.c.items():
            for j,b in rhs.c.items():
                out[tuple(i+h for i,h in zip(k,j))]+=a*b
        return Poly({k:b for k,b in out.items() if b})
    __rmul__=__mul__
    def __pow__(self,n):
        out=Poly(1)
        for _ in range(n):out=out*self
        return out

def var(i): return Poly({tuple(int(i==j) for j in range(4)):1})

def bernstein(p):
    degree=tuple(max(k[i] for k in p.c) for i in range(4))
    out=p.c.copy()
    scale=1
    for i,n in enumerate(degree):
        den=lcm(*(comb(n,j) for j in range(n+1)))
        scale*=den
        q=defaultdict(int)
        for k,a in out.items():
            for j in range(k[i],n+1):
                dst=k[:i]+(j,)+k[i+1:]
                q[dst]+=a*comb(j,k[i])*(den//comb(n,k[i]))
        out=q
    box=product(*(range(n+1) for n in degree))
    coeff=[out[k] for k in box]
    assert min(coeff)>=0
    return degree,len(p.c),len(coeff),sum(x==0 for x in coeff),min(coeff),scale

z,w,u,v=map(var,range(4))
D=(4-z-z*w)*(4-z)*(4-z*w)
X=(4-z)*((1-u)*(3-z)*(4-z*w)+4*u*(4-z-z*w))
Y=w*(4-z*w)*((1-v)*(3-z*w)*(4-z)+4*v*(4-z-z*w))
T=X+Y; H=X*Y; B=16*D**2-z**2*H; L=4*D*T-2*z*H
# P=19/18+(a+b)/5; scale 180. A branches have scale 18.
common=(190+9*z*(1+w))*(X**2+Y**2)*B**2-40*(13+z*(1+w))*H*(8*D-z*T)*D*B+40*(Y+w*X)*D*B**2
for case,A in enumerate([2+4*z*(1+w),5+z*(1+w)],1):
    p=common-160*A*D**2*L**2
    degree,terms,count,zeros,minimum,scale=bernstein(p)
    print(f'case={case} degree={degree} power_terms={terms} bernstein={count} zeros={zeros} min_scaled={minimum} scale={scale} PASS')

rho=F(16651,73260);lam=F(19147,73260)
# E <= 2q/9 + 7k/36 +1/18 - sum(1/d)/54.
# q>=101 with k>=1; q>=9 with k>=8; root correction at k=0.
for q,k,root in [(101,1,False),(9,8,False),(9,0,True)]:
    bound=F(2,9)*q+F(7,36)*k+F(1,18)-F(3,4)*root
    gap=rho*q+lam*(k-2)-bound
    print('corner',q,k,'root',root,'gap',gap)
    assert gap>0
assert rho>F(2,9) and lam>F(7,36)
assert F(25,24)*F(52,45)-1-F(2,9)==-F(1,54)
print('all scalar corner and slope checks PASS')

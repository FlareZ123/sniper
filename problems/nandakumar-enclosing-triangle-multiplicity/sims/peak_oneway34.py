#!/usr/bin/env python3
"""Exact polynomial certificate for Agent34's one-way incidence obstruction.
Only integer arithmetic, independent of geometry/numerical sampling.
For a,b,c >= 0 with a+b+c=1, certify the two cleared rational inequalities
E<1 and E+B*C<1 on a,b,c>0 by homogeneous coefficient positivity.
"""
from collections import defaultdict
from math import comb
from fractions import Fraction

class Poly:
    def __init__(self, x=0):
        if isinstance(x, Poly): self.d = x.d.copy()
        elif isinstance(x, dict): self.d = {k:v for k,v in x.items() if v}
        else: self.d = {(0,0):x} if x else {}
    def __add__(self, other):
        d=defaultdict(int,self.d)
        for k,v in Poly(other).d.items(): d[k]+=v
        return Poly(d)
    __radd__=__add__
    def __neg__(self): return Poly({k:-v for k,v in self.d.items()})
    def __sub__(self, other): return self+-Poly(other)
    def __rsub__(self, other): return Poly(other)+-self
    def __mul__(self, other):
        d=defaultdict(int)
        for (i,j),v in self.d.items():
            for (k,l),w in Poly(other).d.items(): d[i+k,j+l]+=v*w
        return Poly(d)
    __rmul__=__mul__
    def __pow__(self,n):
        assert n>=0
        z=Poly(1)
        for _ in range(n): z=z*self
        return z

def homogeneous(p):
    degree=max(i+j for i,j in p.d)
    out=defaultdict(int)
    for (i,j),v in p.d.items():
        n=degree-i-j
        for k in range(n+1):
            for l in range(n-k+1):
                out[i+k,j+l,n-k-l]+=v*comb(n,k)*comb(n-k,l)
    return degree,{k:v for k,v in out.items() if v}

a,b=Poly({(1,0):1}),Poly({(0,1):1})
H=3-a*a-2*a*b
G=9+3*b*b-3*a*a-6*a*b+a*a*b*b
J=2*(3-a*b)*b*(a+b)*(3+a*a)
Q1=G*H-J
Q2=1200*(3+a*a)*Q1-(5+a*a)*(2000*a+441*a*b*b-600*(3-a*a))*G*H
for name,p,expected in [('1-E',Q1,(6,28)),('1-E-B*C',Q2,(11,77))]:
    degree,coeff=homogeneous(p)
    assert (degree,len(coeff))==expected
    assert all(v>0 for v in coeff.values())
    assert coeff.get((0,0,degree),0)>0
    print(f'{name}: homogeneous degree={degree}, positive coefficients={len(coeff)}, min={min(coeff.values())}, max={max(coeff.values())}')
# Algebra for the endpoint of the allowed rotation v: P,Q are unscaled.
p,q=a,b
# V=(1-pq)/(p+q), D=V(1+q^2)-p(1-q^2), z=2pq/D.
# Write z=zn/zd and cot(2 atan p)=cn/cd, similarly for q.
zd=(1-p*q)*(1+q*q)-p*(p+q)*(1-q*q)
zn=2*p*q*(p+q)
cn,cd=1-p*p,2*p
sn,sd=1-q*q,2*q
an,ad=cn*zd+cd*zn,cd*zd-cn*zn
bn,bd=sn*zd-sd*zn,sd*zd+sn*zn
assert ((p*an*bd-q*bn*ad)*(1-p*p-2*p*q)-q*(p+q)*(1+p*p)*ad*bd).d=={}
print('cotangent endpoint identity: exact polynomial equality')
# Rational constants used to derive scalar bounds.
assert Fraction(5,2)**5 > (Fraction(5,2)+3)**2
assert Fraction(441,400)/3==Fraction(147,400)
print('rational constant checks: PASS')

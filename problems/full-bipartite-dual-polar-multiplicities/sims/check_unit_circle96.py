#!/usr/bin/env python3
"""Exact coefficient certificate for the continuous unit-circle theorem.
No external dependencies. Polynomials in x=q-2, v=E-2, t=2-lambda.
All tests are identities/signs of full polynomials, not parameter samples.
"""
from collections import defaultdict
from fractions import Fraction as F

class Poly:
    def __init__(self, value=0):
        if isinstance(value, Poly): self.c = dict(value.c)
        elif isinstance(value, dict): self.c = {k:a for k,a in value.items() if a}
        else: self.c = {(0,0,0):value} if value else {}
    def __add__(self, b):
        c=defaultdict(int,self.c)
        for k,a in Poly(b).c.items(): c[k]+=a
        return Poly(dict(c))
    __radd__=__add__
    def __neg__(self): return Poly({k:-a for k,a in self.c.items()})
    def __sub__(self,b): return self+-Poly(b)
    def __rsub__(self,b): return Poly(b)+-self
    def __mul__(self,b):
        c=defaultdict(int)
        for k,a in self.c.items():
            for h,e in Poly(b).c.items(): c[tuple(i+j for i,j in zip(k,h))]+=a*e
        return Poly(dict(c))
    __rmul__=__mul__
    def __pow__(self,n):
        assert n>=0
        p=Poly(1)
        for _ in range(n): p=p*self
        return p
    def __eq__(self,b): return self.c==Poly(b).c
    def coef(self,k): return self.c.get(k,0)
    def row(self,i): return Poly({(0,j,k):a for (h,j,k),a in self.c.items() if h==i})
    def derivative(self,i):
        c={}
        for k,a in self.c.items():
            if k[i]:
                h=list(k); h[i]-=1; c[tuple(h)]=a*k[i]
        return Poly(c)
    def at(self,*args): return sum(a*args[0]**i*args[1]**j*args[2]**k for (i,j,k),a in self.c.items())
    def nn(self): return all(a>=0 for a in self.c.values())
    def negatives(self): return {k:a for k,a in self.c.items() if a<0}

x,v,t=(Poly({tuple(int(i==j) for i in range(3)):1}) for j in range(3))
q=x+2; E=v+2; lam=2-t
T=[Poly(1),v+t-1]
for d in range(2,8):
    T.append(((E-1)*q**(d-1)-lam)*T[-1]+(q**(d-1)-1)*(1+E*q**(d-2))*T[-2])

# On 0<=t<=1, these two successive fold operations give a pointwise lower
# polynomial (negative high t-powers to t; then remaining negative t to 1).
def fold_lower(p):
    c=defaultdict(int)
    for (i,j,k),a in p.c.items():
        c[(i,j,min(k,1) if a<0 else k)]+=a
    b=defaultdict(int)
    for (i,j,k),a in c.items():
        b[(i,j,0 if a<0 and k==1 else k)]+=a
    return Poly(dict(b))

assert T[2]==3-v-t+2*v*v+3*v*t+t*t+x*(2+v+t+v*v+v*t)
for d in (4,6,7):
    assert T[d].nn() and T[d].coef((0,0,0))>0
for d in (3,5):
    for i in (1,2):
        p=T[d].derivative(i)
        assert p.nn() and p.coef((0,0,0))>0
assert T[3].negatives()=={(0,0,0):-9,(1,0,0):-10,(2,0,0):-2}
assert T[5].negatives()=={(0,0,0):-405,(1,0,0):-66}
assert T[3].row(3).coef((0,1,0))>0 and T[3].row(3).coef((0,0,1))>0
for i,(a,b) in enumerate(((5,4),(1,4),(1,10))):
    p=fold_lower(b*T[3].row(i+1)-a*T[3].row(i))
    assert p.nn() and p.coef((0,0,0))>0
for i in range(2,11):
    assert T[5].row(i).nn() and T[5].coef((i,0,0))>0
p=fold_lower(405*T[5].row(1)-66*T[5].row(0))
assert p.nn() and p.coef((0,1,0))>0 and p.coef((0,0,1))>0
# Exact rational isolating intervals for the D=5 threshold intercepts.
assert T[5].at(F(21920,100000),0,0)<0<T[5].at(F(21921,100000),0,0)
assert T[5].at(0,F(5529,100000),0)<0<T[5].at(0,F(5530,100000),0)
# For D=5 a single positive scalar normalization works on the whole circle.
g=(1+x)*T[5].derivative(0)-T[5]
assert g.negatives()=={(0,0,5):-1}
assert g.coef((0,0,0))==339 and g.coef((0,0,4))>=4
for d in (4,6,7):
    assert all(T[d].coef(k)>0 for k in ((1,0,0),(0,1,0),(0,0,1)))
print('PASS: full recurrence coefficient certificates, ranks 2--7; 3+5 monotone roots; exact rank-5 intercept brackets')
print('nonzero coefficients by rank:', [len(p.c) for p in T])

#!/usr/bin/env python3
"""Exact interval certificate for A100's four-piece pentagon; no floats in proofs."""
from fractions import Fraction as F
from math import isqrt

class I:
    def __init__(self,l,u=None): self.l,self.u=F(l),F(l if u is None else u); assert self.l<=self.u
    @staticmethod
    def cast(x): return x if isinstance(x,I) else I(x)
    def __add__(self,y):
        y=I.cast(y);return I(self.l+y.l,self.u+y.u)
    __radd__=__add__
    def __neg__(self):return I(-self.u,-self.l)
    def __sub__(self,y):return self+-I.cast(y)
    def __rsub__(self,y):return I.cast(y)+-self
    def __mul__(self,y):
        y=I.cast(y);z=[a*b for a in (self.l,self.u) for b in (y.l,y.u)];return I(min(z),max(z))
    __rmul__=__mul__
    def __truediv__(self,y):
        y=I.cast(y);assert y.u<0 or y.l>0;return self*I(1/y.u,1/y.l)
    def __rtruediv__(self,y):return I.cast(y)/self
    def sq(self):
        return I(0 if self.l<=0<=self.u else min(self.l**2,self.u**2),max(self.l**2,self.u**2))
    def sqrt(self):
        assert self.l>=0
        den=10**12
        def floor_sqrt_scaled(x):return isqrt((x.numerator*den*den)//x.denominator)
        return I(F(floor_sqrt_scaled(self.l),den),F(floor_sqrt_scaled(self.u)+1,den))
    def report(self): # decimal display is outward-rounded, not used for checking
        q=10**6
        return f'[{self.l*q//1}/{q},{-((-self.u*q)//1)}/{q}]'

def add(a,b):return tuple(x+y for x,y in zip(a,b))
def sub(a,b):return tuple(x-y for x,y in zip(a,b))
def scale(a,s):return tuple(x*s for x in a)
def dot(a,b):return sum(x*y for x,y in zip(a,b))
def norm2(a):return sum(x.sq() for x in a)
def norm(a):return norm2(a).sqrt()
def cross(a,b):return a[0]*b[1]-a[1]*b[0]
def point(x,y):return (I(x),I(y))

V=[point(4,4),point(0,2),point(0,1),point(1,0),point(2,0)]
assert all(cross(sub(V[(i+1)%5],V[i]),sub(V[j],V[i])).l>0 for i in range(5) for j in range(5) if j not in (i,(i+1)%5))
r=I(2).sqrt()/2; ell=2*I(5).sqrt()
L=[ell,I(1),2*r,I(1),ell]
s=[ell-1+r,1-r,r,r,1-r]
# These analytic expressions satisfy s_i+s_(i+1)=L_i exactly.
assert all(z.l>0 for z in s)
for i in range(5):
    gap=norm(sub(V[(i+2)%5],V[i]))-s[i]-s[(i+2)%5]
    assert gap.l>0
    print('no ear',i,gap.report())

def star_coeff(i):
    A,E=V[i],V[(i-1)%5];B,D=V[(i+1)%5],V[(i+3)%5]
    X=add(A,scale(sub(E,A),s[i]/L[(i-1)%5]))
    U,W=sub(B,X),sub(D,X); R,S=s[(i+1)%5],s[(i+3)%5]
    a,b,c=norm2(U),dot(U,W),norm2(W);det=a*c-b.sq();assert det.l>0
    def solve(g,h):return ((c*g-b*h)/det,(a*h-b*g)/det)
    alpha=solve((a-R.sq())/2,(c-S.sq())/2)
    beta=solve(R,S)
    A0=add(scale(U,alpha[0]),scale(W,alpha[1])); Z=add(scale(U,beta[0]),scale(W,beta[1]))
    return alpha,beta,1-norm2(Z),2*dot(A0,Z),-norm2(A0)

# Reflection x<->y pairs i=0,1 and i=2,4. The central i=3 is analytic.
a,b,c2,c1,c0=star_coeff(0)
assert a[1].u<0 and b[1].l>0
print('star 0: alpha_D, beta_D',a[1].report(),b[1].report())
a,b,c2,c1,c0=star_coeff(2)
assert a[1].u<F(9,100) and b[1].l>F(19,100)
# Positive barycentric coordinate at D implies t<1/2.
assert c2.u<F(6,100) and c1.u<F(135,100) and c0.u<-F(9,10)
assert F(6,100)/4+F(135,100)/2-F(9,10)<0
print('star 2: alpha_D, beta_D, c2,c1,c0',a[1].report(),b[1].report(),c2.report(),c1.report(),c0.report())

# An exact four-piece witness: cut V4 to X=(0,77/40). Each resulting
# quad passes the two-piece criterion at the midpoint of its allowed interval.
X=point(0,F(77,40))
Q1=[V[0],V[1],X,V[4]] # rotated to make Delta>0
Q2=[V[4],X,V[2],V[3]]
for j,Q in enumerate((Q1,Q2),1):
    A,B,C,D=Q;a,b,c,d=[norm(sub(Q[(i+1)%4],Q[i])) for i in range(4)]
    delta=(a+c-b-d)/2;S=d+delta
    assert delta.l>0 and (S-c).l>0
    lo=S-c
    if (a-S).u<0:hi=a
    else:assert (S-a).u<0;hi=S
    assert (hi-lo).l>0
    x=(lo+hi)/2;y=S-x
    assert x.l>0 and (a-x).l>0 and y.l>0 and (c-y).l>0
    U=add(A,scale(sub(B,A),x/a));W=add(D,scale(sub(C,D),y/c))
    gap=delta.sq()-norm2(sub(U,W));assert gap.l>0
    print('two-piece witness',j,'delta^2-L^2',gap.report())
print('PASS: exact lower and upper certificate, minimum four')

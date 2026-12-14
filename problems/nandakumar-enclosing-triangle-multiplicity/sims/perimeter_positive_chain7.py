#!/usr/bin/env python3
"""Exact rational interval certificate for the perimeter positive-excess kite.
No external libraries; integer square roots and Fraction only. The analytic
one-variable derivative arguments are in the accompanying manuscript.
"""
from fractions import Fraction as Q
from math import isqrt

class I:
    def __init__(self,a,b=None):
        if isinstance(a,I):
            assert b is None
            self.a,self.b=a.a,a.b
        else:
            self.a=Q(a); self.b=Q(a if b is None else b)
        assert self.a<=self.b
    def __add__(self,other):
        o=I(other); return I(self.a+o.a,self.b+o.b)
    __radd__=__add__
    def __neg__(self): return I(-self.b,-self.a)
    def __sub__(self,other): return self+-I(other)
    def __rsub__(self,other): return I(other)+-self
    def __mul__(self,other):
        o=I(other); t=[self.a*o.a,self.a*o.b,self.b*o.a,self.b*o.b]
        return I(min(t),max(t))
    __rmul__=__mul__
    def __truediv__(self,other):
        o=I(other); assert o.a*o.b>0
        return self*I(1/o.b,1/o.a)
    def __rtruediv__(self,other): return I(other)/self
    def __pow__(self,n):
        assert isinstance(n,int) and n>=0
        t=I(1)
        for _ in range(n):t=t*self
        return t
    def sqrt(self):
        assert self.a>=0
        scale=10**30
        def floor(x):return isqrt(x.numerator*scale**2//x.denominator)
        return I(Q(floor(self.a),scale),Q(floor(self.b)+1,scale))

def pos(name,x):
    x=I(x); assert x.a>0,(name,x.a,x.b)
    # Decimal output is for display ONLY, not a certificate decision.
    print(name, '>', float(x.a))

def poly(x):return 194481*x**4+741762*x**3-1760555*x**2-2154560*x+160000

def polyder(x):return 777924*x**3+2225286*x**2-3521110*x-2154560

V=I(Q(703401818369,10**13),Q(703401818371,10**13))
pos('root lower sign',poly(V.a));pos('root upper sign',-poly(V.b));pos('root derivative',-polyder(V))
k=Q(21,20); v=V.sqrt();u=(1-V)/(2*v); w=k*v
r=(1+k*k*V)/(k*k*(1+V));a=r*u
p=w*a*a/(1+a*a);q=u*V/(1+V);d=(1-u*v)/2
co=(1-u*u)/(1+u*u);si=2*u/(1+u*u)
b=p/(d*si)
O=(I(0),I(0)); A=(b*d,I(0)); B=(b*d*co,b*d*si); P=(d*(1+co)/2,d*si/2)

for name,x in [('k-1',k-1),('u-1',u-1),('a-1',a-1),('u-a',u-a),('w-v',w-v),('1-w',1-w),('1-aw',1-a*w),('1-uv',1-u*v),('a-q',a-q),('b',b),('1-b',1-b),('b-1/2',b-Q(1,2)),('D0 gap',4-(1+a*a)*(1+w*w)),('third half angle below one',1-(1-a*w)/(a+w))]:pos(name,x)
# Convexity and orientation of the four vertices.
pts=[O,A,P,B]
def sub(x,y):return (x[0]-y[0],x[1]-y[1])
def dot(x,y):return x[0]*y[0]+x[1]*y[1]
def det(x,y):return x[0]*y[1]-x[1]*y[0]
for j in range(4):pos('convex cross '+str(j),det(sub(pts[(j+1)%4],pts[j]),sub(pts[(j+2)%4],pts[(j+1)%4])))
def f(pt,x):return -2*pt[0]+pt[1]*(1/x-x)
def g(pt,x):return 2*pt[0]+pt[1]*(1/x-x)
# Strict support at the single-flush candidate; third contact at the middle.
for j,T in enumerate(pts):
    if j!=3:pos('singleton f margin '+str(j),f(B,a)-f(T,a))
    if j!=2:pos('singleton g margin '+str(j),g(P,w)-g(T,w))
    if j!=2:pos('middle g margin '+str(j),g(P,v)-g(T,v))
# At the middle left side, O and B tie exactly; the other two are strict.
for j in [1,2]:pos('middle f margin '+str(j),-f(pts[j],u))
pos('small-x first base',f(B,q)+2*A[0]-1)
pos('G(q) first base',f(B,q)+2*P[0]-1)
# Lower bound for the other polygon edge A--P. Rotate to its orthonormal frame.
E=sub(P,A);ell=dot(E,E).sqrt(); e=(E[0]/ell,E[1]/ell); n=(-e[1],e[0])
xy=lambda T:(dot(sub(T,A),e),dot(sub(T,A),n))
X,H=xy(O); Y,J=xy(B)
c=H/((X*X+H*H).sqrt()+X)
for name,x in [('H',H),('J',J),('c-J',c-J),('small-x second base',-2*X+H*(1/J-J)+2*ell-1),('G2(J)',-2*X+H*(1/J-J)+2*Y-1),('G2(c)',2*Y-1+2*(J*(c-J)).sqrt()),('minus G2prime(c)',H*(1+1/(c*c))-(J/(c-J)).sqrt()),('G2second(c)',2*H/(c**3)-J.sqrt()/(2*(c-J)*(c-J).sqrt()))]:pos(name,x)
# Implicit root derivative of E(k,V); sign is also implied by D0 gap.
S=V*k**3+3*V*k*k-3*k-1
pos('E_k sign',-S)
print('PASS: all exact interval obligations')

#!/usr/bin/env python3
"""Exact endpoint certificate; standard library only."""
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

# Endpoint certificate for the sharp positive-component angle threshold.
# All assertion decisions use exact rational bounds.  Floating-point output
# is display only.  The family proof is in positive-component-peaks-agent4.md.
def cubic(V):
    return V**3+3*V**2-13*V+1

V=I(Q("0.07837774562177823305175"),Q("0.07837774562177823305176"))
pos("root lower sign",cubic(V.a))
pos("root upper sign",-cubic(V.b))
pos("negative root derivative",13-6*V-3*V**2)
pos("root below one sixth",Q(1,6)-V)

v=V.sqrt()
u=(1-V)/(2*v)
p=v*u*u/(1+u*u)
q=u*V/(1+V)
d=(1-u*v)/2
co=(1-u*u)/(1+u*u)
si=2*u/(1+u*u)
b=(1-V)/(1+V)
O=(I(0),I(0))
A=(b*d,I(0))
B=(b*d*co,b*d*si)
P=(d*(1+co)/2,d*si/2)

def sub(x,y):
    return (x[0]-y[0],x[1]-y[1])
def dot(x,y):
    return x[0]*y[0]+x[1]*y[1]
def det(x,y):
    return x[0]*y[1]-x[1]*y[0]
def f(pt,x):
    return -2*pt[0]+pt[1]*(1/x-x)
def g(pt,x):
    return 2*pt[0]+pt[1]*(1/x-x)

for name,value in [
    ("u above one",u-1),("v below one",1-v),
    ("one minus uv",1-u*v),("u above q",u-q),
    ("b above one half",b-Q(1,2)),("b below one",1-b),
    ("minus V derivative",2*V*(1-V)/(1-2*V)),
    ("minus r derivative",2/(1+V)),
    ("minus singleton D derivative",(V*V-6*V+1)/(2*V)),
]:
    pos(name,value)

pts=[O,A,P,B]
for j in range(4):
    pos("convex cross "+str(j),
        det(sub(pts[(j+1)%4],pts[j]),sub(pts[(j+2)%4],pts[(j+1)%4])))
for j in [1,2]:
    pos("nonincident left contact margin "+str(j),-f(pts[j],u))
for j in [0,1,3]:
    pos("right contact margin "+str(j),g(P,v)-g(pts[j],v))
pos("small-x first base",f(B,q)+2*A[0]-1)
pos("G(q) first base",f(B,q)+2*P[0]-1)

E=sub(P,A)
ell=dot(E,E).sqrt()
ee=(E[0]/ell,E[1]/ell)
nn=(-ee[1],ee[0])
xy=lambda T:(dot(sub(T,A),ee),dot(sub(T,A),nn))
X,H=xy(O)
Y,J=xy(B)
c=H/((X*X+H*H).sqrt()+X)
for name,value in [
    ("H",H),("J",J),("c-J",c-J),
    ("small-x second base",-2*X+H*(1/J-J)+2*ell-1),
    ("G2(J)",-2*X+H*(1/J-J)+2*Y-1),
    ("G2(c)",2*Y-1+2*(J*(c-J)).sqrt()),
    ("minus G2prime(c)",H*(1+1/(c*c))-(J/(c-J)).sqrt()),
    ("G2second(c)",2*H/(c**3)-J.sqrt()/(2*(c-J)*(c-J).sqrt())),
]:
    pos(name,value)

# At the limit A=B near-side corner angles are acute: dot products positive.
# The unique maximum polygon angle is therefore the angle at P.
for j in [1,3]:
    pos("acute side corner "+str(j),
        dot(sub(pts[(j-1)%4],pts[j]),sub(pts[(j+1)%4],pts[j])))
print("PASS: exact limiting-kite margins and bifurcation derivative signs")


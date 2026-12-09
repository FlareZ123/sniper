#!/usr/bin/env python3
"""Integer interval certificate for the golden-root degree bound."""
from fractions import Fraction as Q
from math import factorial
from itertools import combinations
S=10**24
class I:
    def __init__(self,l,h):
        assert l<=h
        self.l=l; self.h=h
    @staticmethod
    def q(q):
        q=Q(q)*S
        return I(q.numerator//q.denominator,-((-q.numerator)//q.denominator))
    def __add__(a,b):
        if not isinstance(b,I):b=I.q(b)
        return I(a.l+b.l,a.h+b.h)
    __radd__=__add__
    def __neg__(a):return I(-a.h,-a.l)
    def __sub__(a,b):return a+-b
    def __rsub__(a,b):return -a+b
    def __mul__(a,b):
        if not isinstance(b,I):b=I.q(b)
        p=[a.l*b.l,a.l*b.h,a.h*b.l,a.h*b.h]
        return I(min(p)//S,-((-max(p))//S))
    __rmul__=__mul__
    def __truediv__(a,b):
        if not isinstance(b,I):b=I.q(b)
        assert b.l>0 or b.h<0
        p=[Q(x*S,y) for x in (a.l,a.h) for y in (b.l,b.h)]
        m=min(p);M=max(p)
        return I(m.numerator//m.denominator,-((-M.numerator)//M.denominator))
    def abs(a):return max(abs(a.l),abs(a.h))
    def add_error(a,e):return a+I(-e,e)
    def __repr__(a):return f'[{a.l/S:.9f},{a.h/S:.9f}]'

def poly(x,cs):
    v=cs[-1]
    for c in reversed(cs[:-1]):v=v*x+c
    return v
E=[I.q(Q(1,factorial(k))) for k in range(25)]
SN=[I.q(Q((-1)**((k-1)//2),factorial(k)) if k%2 else 0) for k in range(25)]
CS=[I.q(Q((-1)**(k//2),factorial(k)) if not k%2 else 0) for k in range(25)]
# |s|<=4; exp(s) remainder <= 64*4^25/25! < 5e-9.
assert Q(64*4**25,factorial(25))<Q(5,10**9)
# For sin/cos same real argument bound; derivative <=1.
assert Q(4**25,factorial(25))<Q(1,10**10)
def exp(x):
    assert x.abs()<=4*S
    return poly(x,E).add_error(S*5//10**9)
def sin(x):
    assert x.abs()<=4*S
    return poly(x,SN).add_error(S//10**10)
def cos(x):
    assert x.abs()<=4*S
    return poly(x,CS).add_error(S//10**10)
# log(s)/2 = atanh((s-1)/(s+1)). 32 terms; tail <= 0.75^65/(65*(1-.75^2)).
N=32
H=[I.q(Q(1,2*k+1)) for k in range(N)]
A=[I.q(Q((-1)**k,2*k+1)) for k in range(N)]
assert Q(3,4)**(2*N+1)/(Q(2*N+1)*(1-Q(3,4)**2))<Q(1,10**9)
assert Q(3,4)**(2*N+1)/Q(2*N+1)<Q(1,10**9)
def half_log(s):
    w=(s-1)/(s+1)
    assert w.abs()<=3*S//4
    return (w*poly(w*w,H)).add_error(S//10**9)
def atan(w):
    assert w.abs()<=3*S//4
    return (w*poly(w*w,A)).add_error(S//10**9)
# t=(sqrt(5)-1)/2; exact monotone quadratic brackets.
t0=Q(618033988749,10**12);t1=Q(618033988750,10**12)
assert t0*t0+t0<1<t1*t1+t1
T=I(I.q(t0).l,I.q(t1).h)
# All halfspaces a*u+b*v<=c/10000; counterclockwise normals.
P=[(-2,-1,1493),(-1,-1,85),(-1,-2,1637),(0,-1,1985),(1,-2,8730),(1,-1,7422),(2,-1,14960),(1,0,8134),(2,1,19240),(1,1,11706),(1,2,16950),(0,1,5912),(-1,2,10215),(-1,1,5329),(-2,1,6805),(-1,0,1789)]
def vertices(P):
    # all vertices of a bounded polygon are pairwise intersections of active lines;
    # verify consecutive normals give exactly all vertices and all are feasible.
    def cross(p,q):
        a,b,c=p;d,e,f=q;det=a*e-b*d
        if not det:return None
        return Q(c*e-b*f,10000*det),Q(a*f-c*d,10000*det)
    def feasible(p):return p is not None and all(a*p[0]+b*p[1]<=Q(c,10000) for a,b,c in P)
    v=[cross(P[i-1],P[i]) for i in range(len(P))]
    assert all(map(feasible,v))
    assert set(v)=={x for p,q in combinations(P,2) if feasible(x:=cross(p,q))}
    assert all(c>0 for _,_,c in P)
    return v
V=vertices(P)
# Bounds on P and the entire segments. For all z, |exp(-4z)| < 2.1 using e^0.716<2.1.
assert min(u for u,v in V)>=-Q(18,100)
assert max(u for u,v in V)<=Q(82,100)
assert max(abs(v) for u,v in V)<=Q(60,100)
assert exp(I.q(Q(72,100))).h < Q(21,10)*S
# W(z)=1+i*t*exp(-4z): global |W'|< 4*(.619)*2.1<5.2.
assert 4*t1*Q(21,10)<Q(52,10)
# First prove Re W>=.79 on the boundary and then inside by harmonic minimum.
# Once true, |(log W)'|<5.2/.79<7 throughout P.
assert Q(52,10)/Q(79,100)<7
# Sample at midpoint of equal segment pieces; distance in L1 <=1/5000.
D=Q(1,5000)
# Actual support error at most 7*(|a|+|b|)*D, a conservative L1 bound.
margin=10*S; minre=10*S; samples=0
for j,(u,v) in enumerate(V):
    u1,v1=V[(j+1)%len(V)];L=abs(u1-u)+abs(v1-v)
    n=max(1,(L/D).numerator//(L/D).denominator+1)
    for i in range(n):
        q=Q(2*i+1,2*n);x=I.q(u+(u1-u)*q);y=I.q(v+(v1-v)*q)
        r=T*exp(-4*x); W=1+r*sin(4*y); Z=r*cos(4*y)
        assert W.l-Q(52,10)*D*S>=Q(79,100)*S
        minre=min(minre,W.l)
        X=half_log(W*W+Z*Z);Y=atan(Z/W)
        for a,b,c in P:
            h=(a*X+b*Y).h+7*(abs(a)+abs(b))*D*S
            assert h<Q(c,10000)*S,(j,i,a,b,c,h/S,X,Y)
            margin=min(margin,Q(c,10000)*S-h)
        samples+=1
print('PASS',samples,'boundary midpoint samples; min W.real lower',minre/S,'minimum support slack',float(margin/S))
# For k<=4, sum of k values in P divided by 4 lies in P (0 in P).
# Root k<=9: vanishing needs sum z = log(t) + i*(-pi/2+2*pi*j).
# For k<=9, bounds on imaginary part force j in {0,1}; negative branch excluded by
# a+b >= -85/10000 and positive branch by -a+2b <=10215/10000.
# pi >3.14; log(t)<-.48; log(t)>-.49, enough for inequalities.
assert exp(I.q(Q(-48,100))).l> T.h
assert exp(I.q(Q(-49,100))).h< T.l
assert 9*Q(-1985,10000)>-Q(5,2)*Q(314,100)
assert 9*Q(5912,10000)< Q(7,2)*Q(314,100)
assert Q(-48,100)-Q(314,200)<-9*Q(85,10000)
assert Q(48,100)+3*Q(314,100)>9*Q(10215,10000)
print('PASS root degree <=9')

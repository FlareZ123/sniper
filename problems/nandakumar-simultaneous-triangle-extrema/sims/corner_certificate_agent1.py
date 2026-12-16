#!/usr/bin/env python3
"""Exact rational interval certificates for two and three isosceles-containing common-maximum families.
Uses Fraction and integer square roots only, no floating point."""
from fractions import Fraction as F
from itertools import combinations
from math import isqrt
S=10**12
class I:
    def __init__(self,l,h=None):
        self.lo=F(l);self.hi=F(l if h is None else h);assert self.lo<=self.hi
    @staticmethod
    def as_i(x):return x if isinstance(x,I) else I(x)
    def __add__(self,x):
        x=I.as_i(x);return I(self.lo+x.lo,self.hi+x.hi)
    __radd__=__add__
    def __neg__(self):return I(-self.hi,-self.lo)
    def __sub__(self,x):return self+(-I.as_i(x))
    def __rsub__(self,x):return I.as_i(x)+(-self)
    def __mul__(self,x):
        x=I.as_i(x);p=[a*b for a in (self.lo,self.hi) for b in (x.lo,x.hi)];return I(min(p),max(p))
    __rmul__=__mul__
    def __truediv__(self,x):
        x=I.as_i(x);assert x.lo>0;return self*I(1/x.hi,1/x.lo)
    def __rtruediv__(self,x):return I.as_i(x)/self
    def sq(self):
        l,h=self.lo,self.hi;return I(0 if l<=0<=h else min(l*l,h*h),max(l*l,h*h))
    def sqrt(self):
        assert self.lo>=0
        def f(x):return isqrt(x.numerator*S*S//x.denominator)
        return I(F(f(self.lo),S),F(f(self.hi)+1,S))
    def outward(self,d=10**6):
        l,h=self.lo*d,self.hi*d;return (l.numerator//l.denominator,-((-h.numerator)//h.denominator))
def add(a,b):return tuple(x+y for x,y in zip(a,b))
def sub(a,b):return tuple(x-y for x,y in zip(a,b))
def mul(s,a):return tuple(s*x for x in a)
def cross(a,b):return a[0]*b[1]-a[1]*b[0]
def norm(a):return (a[0].sq()+a[1].sq()).sqrt()
def rot90(a):return (-a[1],a[0])
B1=I(F(15,19));B2=I(F(45,38));r=I(19).sqrt();H1=9/r;H2=6/r;A=B1*H1
b1=2*B1;b2=2*B2;p0=(I(0),I(0));p1=(b1,I(0));p3=(B1,H1)
# Order for m=2: 0,1,3,2,4 in natural labels of the text.
def rotate(v):return (F(55,73)*v[0]-F(48,73)*v[1],F(48,73)*v[0]+F(55,73)*v[1])
P2=[p0,p1,rotate((b2,I(0))),p3,rotate((B2,H2))]
S2={(0,1,3),(0,2,4)}
# m=3: natural 0,1,2(shared),3,4(iso apices),5(scalene apex).
b3=I(F(123,76));x=(b3.sq()+b1.sq()-b2.sq())/(2*b1);y=(b3.sq()-x.sq()).sqrt();p2=(x,y)
d4=sub(p2,p1);p4=sub(mul(F(1,2),add(p1,p2)),mul(H2/b2,rot90(d4)))
d5=sub(p0,p2);e=mul(1/b3,d5);h=2*A/b3;a=(6-b3)/2;q2=a.sq()-b3.sq()/4;rad=1-h.sq()/q2
assert q2.lo>0 and rad.lo>0
p5=add(sub(mul(F(1,2),add(p2,p0)),mul(a*rad.sqrt(),e)),mul(h,rot90(e)))
P3=[p0,p1,p5,p4,p3,p2];S3={(0,1,4),(1,3,5),(0,2,5)}
def check(P,selected,maxarea,maxperim,minarea):
    print('Coordinates', [tuple(a.outward() for a in p) for p in P])
    for t in combinations(range(len(P)),3):
        i,j,k=t;ar=cross(sub(P[j],P[i]),sub(P[k],P[i]))/2;edges=[norm(sub(P[v],P[u])) for u,v in combinations(t,2)];pe=sum(edges)
        assert ar.lo>minarea
        if t in selected:
            assert ar.lo<=A.hi and A.lo<=ar.hi and pe.lo<=6<=pe.hi
        else:
            assert ar.hi<maxarea<A.lo and pe.hi<maxperim<6
        print(t,ar.outward(),pe.outward())
    print('strict gaps and convexity PASS')
check(P2,S2,F(144,100),F(581,100),F(1,100))
check(P3,S3,F(148,100),F(589,100),F(1,100))
ls=sorted([norm(sub(P3[v],P3[u])) for u,v in combinations((0,2,5),2)],key=lambda z:z.lo)
assert ls[0].hi<ls[1].lo and ls[1].hi<ls[2].lo
print('m=3 scalene side intervals:',[l.outward() for l in ls])
print('PASS')

#!/usr/bin/env python3
"""Exact small-index and high-index constants for the critical Rayleigh limit."""
from fractions import Fraction as Q
from math import factorial

class I:
    def __init__(self,a,b=None):self.a=Q(a);self.b=Q(a if b is None else b);assert self.a<=self.b
    def __add__(self,o):
        if not isinstance(o,I):o=I(o)
        return I(self.a+o.a,self.b+o.b)
    __radd__=__add__
    def __neg__(self):return I(-self.b,-self.a)
    def __sub__(self,o):return self+-o
    def __mul__(self,o):
        if not isinstance(o,I):o=I(o)
        v=[x*y for x in (self.a,self.b) for y in (o.a,o.b)]
        return I(min(v),max(v))
    __rmul__=__mul__
    def __truediv__(self,o):
        if not isinstance(o,I):o=I(o)
        assert o.a>0 or o.b<0
        return self*I(1/o.b,1/o.a)
    def __pow__(self,n):
        r=I(1)
        for _ in range(n):r=r*self
        return r

def arctan_inv(q,N=150):
    a=sum((Q((-1)**j,(2*j+1)*q**(2*j+1)) for j in range(N)),Q(0))
    b=a+Q((-1)**N,(2*N+1)*q**(2*N+1))
    return I(min(a,b),max(a,b))

def check():
    pi=16*arctan_inv(5)-4*arctan_inv(239)
    M=10**160
    pi=I(Q(pi.a*M//1,M),Q(pi.b*M//1+1,M))
    gamma=I(4)/(3*pi**3);K=I(2)/pi-2*gamma
    for name,v in [('gamma',gamma),('K',K)]:
        print(name,v.a*M//1,v.b*M//1+1)
    # Smaller grid is ample for the exact rational interval recurrence.
    M=10**70
    pi=I(Q(pi.a*M//1,M),Q(pi.b*M//1+1,M))
    gamma=I(4)/(3*pi**3);K=I(2)/pi-2*gamma
    E=[I(1),I(-1)];G=[I(1),I(0)]
    for n in range(2,101):
        E.append((-E[-1]-2*gamma*E[-2])/n)
        G.append((-G[-1]+K*G[-2]-E[-1])/(n-1))
        assert G[-1].a>0,(n,float(G[-1].a),float(G[-1].b))
    print('Exact positive indices 2..100:',len(G)-2)
    assert pi.a>Q(314,100) and pi.b<Q(22,7)
    assert Q(3,25)**50*factorial(100)>4*Q(27,10)**100*factorial(50)
    assert Q(2,5)*Q(6,5)**50>20+8*50
    b=Q(13,200);mu=Q(9,10)
    for j in range(10):
        assert mu**(2*j)*factorial(j)<=20*b**j*factorial(2*j)
        assert mu**(2*j+1)*factorial(j)<=20*b**j*factorial(2*j+1)
    assert mu**2<2*b*21
    print('moment, exponential majorant and growth seeds pass')
if __name__=='__main__':check()

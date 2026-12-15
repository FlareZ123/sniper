#!/usr/bin/env python3
"""Exact symbolic certificate for the all-order Kemeny lollipop proof.

This is polynomial arithmetic over Q in four indeterminates, NOT sampling.
Every term of the three shifted numerator polynomials is checked to have a
strictly positive coefficient. The proof explains why those substitutions
cover every feasible parameter, except the directly evaluated K_n minus edge.
No third-party packages are needed.
"""
from fractions import Fraction as Q

ZERO = (0, 0, 0, 0)

class Poly:
    def __init__(self, value=0):
        if isinstance(value, Poly):
            self.c = dict(value.c)
        elif isinstance(value, dict):
            self.c = {a: Q(v) for a, v in value.items() if v}
        else:
            self.c = {ZERO: Q(value)} if value else {}
    def __add__(self, other):
        other = Poly(other)
        c = dict(self.c)
        for a,v in other.c.items():
            c[a] = c.get(a, Q(0)) + v
        return Poly(c)
    __radd__ = __add__
    def __neg__(self):
        return Poly({a: -v for a,v in self.c.items()})
    def __sub__(self, other):
        return self + (-Poly(other))
    def __rsub__(self, other):
        return Poly(other) + (-self)
    def __mul__(self, other):
        other = Poly(other)
        c = {}
        for a,v in self.c.items():
            for b,w in other.c.items():
                k = tuple(i+j for i,j in zip(a,b))
                c[k] = c.get(k,Q(0)) + v*w
        return Poly(c)
    __rmul__ = __mul__
    def __truediv__(self, scalar):
        return self * Q(1, scalar)
    def __pow__(self, n):
        assert isinstance(n,int) and n >= 0
        out = Poly(1)
        for _ in range(n):
            out = out*self
        return out
    def __eq__(self, other):
        return self.c == Poly(other).c

def var(i):
    return Poly({tuple(int(i==j) for j in range(4)): 1})

def S(v):
    return (4*v**3-v)/3

def E(N,r):
    return S(N+r*(r-1)/2)-S(r*(r+1)/2)+r**3

def slope(N,r):
    return 4*N*N+4*N*r*r-5*r**3-10*r*r-8*r-3

def I(N,r,j):
    return E(N,r)+j*slope(N,r)

def numerator(r,l,j,d,case):
    N=r+l
    s=2*N+r*(r-1)+2*j
    rr,jj=(r,j-d+1) if case=="A" else (r-1,r-d+j)
    # Multiply the exact inequality (I - recursive upper bound - margin)
    # by its positive denominator d*r.
    return (d*r*(I(N,r,j)-I(N-1,rr,jj))
            -r*(s-d)**2-d*r*(s-3*d+1)
            -d*j*(r-j)*(4*r*(l-1)+1))

def check(name,p,terms,constant):
    assert len(p.c)==terms, (name,len(p.c),terms)
    assert all(v.denominator==1 and v>0 for v in p.c.values()), name
    assert p.c[ZERO]==constant, (name,p.c[ZERO],constant)
    print("PASS",name,"terms",len(p.c),"min coefficient",min(p.c.values()),
          "constant",p.c[ZERO],"total degree",max(map(sum,p.c)),flush=True)

def main():
    a,b,c,t=map(var,range(4))
    N,r=a,b
    assert E(N,r+1)-E(N,r)==r*slope(N,r)
    # Peeling a leaf at an endpoint lollipop:
    assert E(N,r)-E(N-1,r)==(2*N+r*(r-1)-1)**2
    n=a+4
    # In the exceptional graph K_n minus one edge, a simplicial root is
    # an endpoint of that edge and its raw energy is (n-2)(n^2+1).
    assert I(n-1,n-2,n-3)-(n-2)*(n*n+1)==n*(n-3)*(n-2)
    print("PASS endpoint slope, exact leaf recurrence, and exceptional graph identities",flush=True)
    # A: j >= d-1. Let d=2+b, j=d-1+a, r=j+1+c.
    # A1 l>=2; A2 l=1 implies j=d-1, and r>=d+1 except K_n minus edge.
    check("A1",numerator(2+b+a+c,2+t,1+b+a,2+b,"A"),126,194)
    check("A2",numerator(3+b+c,Poly(1),1+b,2+b,"A"),26,92)
    # B: j < d-1. Let j=a, d=j+2+b, r=d+c, l=1+t.
    check("B",numerator(2+a+b+c,1+t,a,2+a+b,"B"),143,104)
    print("PASS all-order interpolation certificate (three exhaustive symbolic cases)",flush=True)

if __name__=="__main__":
    main()

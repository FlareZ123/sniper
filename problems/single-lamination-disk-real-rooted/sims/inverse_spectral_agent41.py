#!/usr/bin/env python3
"""Exact rational inverse spectral realization of single-lamination disk polynomials."""
from fractions import Fraction as Q
from math import prod
from random import Random

def add(a,b):
    return [sum((a[i] if i<len(a) else 0,b[i] if i<len(b) else 0))
            for i in range(max(len(a),len(b)))]
def mul(a,b):
    c=[Q(0)]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j]+=x*y
    return c

def scale(a,c): return [c*x for x in a]

def squared_weights(P):
    """P(q) rational, degree d, simple strictly negative roots (promised).
    Return squared positive Jacobi off-diagonals for spectrum +/-sqrt(-root).
    """
    d=len(P)-1; n=2*d
    assert d>=1 and P[-1]>0 and P[0]>0
    p=[Q(P[i],P[-1])*(-1)**(d-i) for i in range(d+1)]
    s=[Q(d)]
    for k in range(1,n):
        if k<=d:
            s.append(-sum(p[d-i]*s[k-i] for i in range(1,k))-k*p[d-k])
        else:
            s.append(-sum(p[d-i]*s[k-i] for i in range(1,d+1)))
    moments=[Q(0) if k%2 else 2*s[k//2] for k in range(2*n-1)]
    def ip(a,b): return sum(x*y*moments[i+j] for i,x in enumerate(a) for j,y in enumerate(b))
    basis=[]; norms=[]
    for j in range(n):
        f=[Q(0)]*j+[Q(1)]
        for g,h in zip(basis,norms): f=add(f,scale(g,-ip(f,g)/h))
        h=ip(f,f); assert h>0 and f[-1]==1
        assert all(not x for i,x in enumerate(f) if (j-i)%2)
        basis.append(f); norms.append(h)
    return [norms[i]/norms[i-1] for i in range(1,n)]

def strip_data(P):
    w=squared_weights(P); m=len(w); d=(m+1)//2
    x=[Q(1),w[0]]
    for i in range(2,m+1): x.append(w[i-1]/x[i-2])
    r=x[m]**((-1)**d)
    x[1]=r*w[0]
    for i in range(2,m+1): x[i]=w[i-1]/x[i-2]
    assert x[m]==1
    S=prod(x[i]/x[i-1] for i in range(1,m+1,2))
    B0=Q(P[0])/S; A0=r*B0
    return A0,B0,x

def realize(P):
    """Actual fan exchange over polygon with 2d+4 marked vertices.
    Returns coefficients independently from quadrilateral split counts.
    """
    A0,B0,x=strip_data(P); d=len(P)-1; m=2*d-1
    n=2*d+4; s=0; a=list(range(2,d+2)); b=list(range(2*d+2,d+1,-1))
    assert len(b)==d+1 and n-1>b[0]
    color=lambda v: int(v>=d+2)
    def I(u,v): return abs(color(u)-color(v))
    p,t=a[0],b[0]; U,V=[A0],[B0]
    for i in range(1,m+1):
        r=b[(i+1)//2] if i%2 else a[i//2]
        pr=x[i] if color(p)!=color(r) else Q(1)
        tr=x[i] if color(t)!=color(r) else Q(1)
        e=(I(p,t)+I(s,r)-I(s,p)-I(t,r))//2
        f=(I(p,t)+I(s,r)-I(s,t)-I(p,r))//2
        assert e in (0,1) and f in (0,1)
        W=scale(add([Q(0)]*e+scale(U,tr),[Q(0)]*f+scale(V,pr)),1/x[i-1])
        if color(r)==color(p): p,U=r,W
        else: t,V=r,W
    return V

def characteristic(w):
    a,b=[Q(1)],[Q(0),Q(1)]
    for u in w: a,b=b,add([Q(0)]+b,scale(a,-u))
    return b

def main():
    rng=Random(410785); cases=[]
    for d in range(1,13):
        for _ in range(10):
            roots=rng.sample(range(1,100),d)
            P=[Q(rng.randint(1,10),rng.randint(1,10))]
            for lam in roots: P=mul(P,[Q(1),Q(1,lam)])
            cases.append(P)
    cases += [[Q(1),Q(3),Q(1)], [Q(2),Q(14),Q(12),Q(2)], [Q(1),Q(5),Q(6),Q(1)]]
    for P in cases:
        w=squared_weights(P); assert all(x>0 for x in w)
        C=characteristic(w); d=len(P)-1
        assert C==[Q(0) if i%2 else (-1)**(d-i//2)*P[i//2]/P[-1] for i in range(2*d+1)]
        assert realize(P)==P
    print(f'PASS: {len(cases)} exact rational inverse realizations (degrees 1..12), including irrational spectra')

if __name__=='__main__': main()

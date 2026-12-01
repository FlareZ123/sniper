#!/usr/bin/env python3
"""Exact rational first/second saddle corrections and seven phase shifts."""
from fractions import Fraction as F
from itertools import product

def mul(a,b):
    out=[F(0)]*5
    for i,ai in enumerate(a):
        for j,bj in enumerate(b):
            if i+j<5: out[i+j]+=ai*bj
    return out

def pow1(a,e):
    assert a[0]==1
    e=F(e); u=[0]+list(a[1:]); term=[F(1)]+[F(0)]*4
    out=term.copy(); c=F(1)
    for k in range(1,5):
        c*=(e-k+1)/k; term=mul(term,u)
        for i in range(5): out[i]+=c*term[i]
    return out

def axis(l,d,p,q=F(3,4)):
    H=[F(1)]+[F(0)]*4
    for poly,e in [([1,-1],-l+F(p,2)),([1,1],-l-F(p,2)),
                   ([1,-2*q,-q],F(l+d,2)),
                   ([1,F(2,3),F(-1,3)],F(l-d,2))]:
        H=mul(H,pow1(poly,e))
    inv=[F((-1)**i) for i in range(5)]
    inv3=[F(1,3**(i+1)) for i in range(5)]
    g=mul(H,inv)
    j=mul(H,[2*((-l-F(p,2))*inv[i]+F(l-d,2)*(inv[i]-inv3[i])) for i in range(5)])
    k1=g[2]+j[0]-F(3,4)
    k2=3*g[4]+j[2]-F(15,4)*g[2]-F(3,4)*j[0]+F(25,32)
    return k1,k2

def combined(l,d,p,q=F(3,4)):
    A,B=axis(l,d,p,q),axis(l,-d,-p,q)
    return A[0]+B[0],A[1]+B[1]-(A[0]**2+B[0]**2)/2

def first(l,d,p,q):
    return F(1,2)+(p+(q+F(1,3))*d)**2+(q-F(1,3))**2*l*l+(q-2*q*q-F(17,9))*l

def second(l,d,p):
    e=12*p+13*d
    return F(7225*d*d-950*d*e*l+2464*d*e-31*e*e*l-72*e*e
             -775*l**3+4049*l*l-15402*l,10368)

def derivative(l,d,p):
    return -F(25,384)*(d*(12*p+13*d)+5*l*l-12*l)

def correction2(l,d,p,tau):
    return second(l,d,p)+tau*derivative(l,d,p)-F(1625,4608)*l*tau*tau

# Coefficients from the binomial jets are polynomial of degree at most
# 2 (first) or 4 (second) in each count, and first has degree <=2 in q.
for l,d,p in product(range(5),repeat=3):
    K,L=combined(l,d,p)
    assert K==first(l,d,p,F(3,4))
    assert L==second(l,d,p)
for q in [F(1,2),F(2,3),F(1)]:
    for l,d,p in product(range(3),repeat=3):
        assert combined(l,d,p,q)[0]==first(l,d,p,q)

def cost(v,t):
    l,d,p=v
    return (12*p+13*d)**2+25*l*l+(75*t-326)*l

transitions={
 0:[(F(76,75),(6,0,0),(4,0,0),F(39724,3375)),
    (F(176,75),(4,0,0),(2,0,0),F(12803,1125)),
    (F(92,25),(2,0,0),(0,0,0),F(1272,125))],
 1:[(F(26,75),(7,1,-1),(5,1,-1),F(11841,1000)),
    (F(42,25),(5,1,-1),(3,1,-1),F(106729,9000)),
    (F(226,75),(3,1,-1),(1,1,-1),F(298667,27000)),
    (F(148,25),(1,1,-1),(0,0,1),F(2252,125))]
}
for parity,ts in transitions.items():
    # l>=8 dominated for tau>=0 by the boundary winner, as in proof.
    profiles=[(l,d,p) for l in range(8) for d in range(-l,l+1,2)
              for p in range(-20+parity,21,2)]
    last=F(-1)
    for tau,vbig,vsmall,expect in ts:
        assert tau>last; last=tau
        assert cost(vbig,tau)==cost(vsmall,tau)
        best=min(cost(v,tau) for v in profiles)
        assert best==cost(vbig,tau)
        assert {v[0] for v in profiles if cost(v,tau)==best}=={vbig[0],vsmall[0]}
        delta=correction2(*vbig,tau)-correction2(*vsmall,tau)
        nu=-delta/(F(25,48)*(vbig[0]-vsmall[0]))
        assert nu==expect
        print(parity,tau,nu)
print('PASS: exact polynomial jets and all seven transition shifts')

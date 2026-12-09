#!/usr/bin/env python3
"""Exact scalar certificate for the common two-point Schur pair.
Python 3 + SymPy. No optimization, no floating point."""
import sympy as S
from math import comb

s,y,t,c,m,a,x = S.symbols("s y t c m a x")
def q(m,c):
    return c*c-m*c+(m*m-m)/2
def r(m):
    return m*(2-m)
def h(k,m,c):
    if k==0:
        return q(m,c)+r(m)
    return c**k*q(m,c)+(1-c)*r(m)

def B(poly, x, t, n, d):
    p=S.Poly(poly,x,t)
    assert p.degree(x)<=n and p.degree(t)<=d
    return [sum(z*S.Rational(comb(i,u),comb(n,u))*S.Rational(comb(j,v),comb(d,v))
                for (u,v),z in p.terms() if i>=u and j>=v)
            for i in range(n+1) for j in range(d+1)]

cfg=[
 (1,S.Rational(1,3),3,3,S.Rational(1,6),1,S.Rational(7,18)),
 (2,S.Rational(3,8),4,4,S.Rational(1,48),1,S.Rational(3,8)),
 (3,S.Rational(2,5),8,5,S.Rational(13,840),1,S.Rational(11,30)),
 (4,S.Rational(51,100),40,6,S.Rational(1,3838380),1,S.Rational(99,400)),
]
N=0
for k,lam,d,z1,b1,z2,b2 in cfg:
    p=S.expand(h(k,1-s,1-y)-s*(1-s)/2-lam*s*s*(1-s))
    P1=S.cancel(p.subs(y,s*t)/s**2)
    P2=S.cancel(p.subs(s,y*t)/y**2)
    for poly,xx,deg,zeros,least in [(P1,s,d,z1,b1),(P2,y,3,z2,b2)]:
        bs=B(poly,xx,t,k,deg)
        assert all(v>=0 for v in bs)
        assert sum(v==0 for v in bs)==zeros
        assert min(v for v in bs if v>0)==least
        N+=len(bs)
    a_k=k+1-S.Rational(k*(k+3),4)*s+S.Rational(k*(k-1),4)*s*s
    assert S.expand(a_k.subs(s,1))==1
    gap=S.expand(16*lam*a_k-(k+2)**2*(1-s))
    expected=[(5+11*s)/3,2+s+3*s*s,(3-19*s+48*s*s)/5,(120-528*s+612*s*s)/25][k-1]
    assert S.expand(gap-expected)==0
    if k>=3:
        assert S.discriminant(gap,s)<0 and gap.subs(s,0)>0
    else:
        assert all(v>=0 for v in S.Poly(gap,s).all_coeffs()) and gap.subs(s,0)>0
    hp=h(k,1+s,c)
    div=1+s/2-3*s*s/2-c**(k+1)+s*c**k+(s-s*s)*sum(c**j for j in range(1,k))/2
    assert S.expand(hp-hp.subs(c,1)-(1-c)*div)==0
    assert S.expand(hp.subs(c,1)+s*(1-s)/2)==0
    pp=S.Poly(S.expand(hp.subs(c,1+x)),x)
    assert S.expand(pp.nth(1)+(k+2)*s*(1-s)/2)==0
    assert S.expand(pp.nth(2)-a_k)==0
    hm=h(k,1-s,c)
    assert S.expand(hm.subs(c,1)-s*(1+s)/2)==0
    H=sum(comb(k,j)*a**(k-j)*h(j,m,c) for j in range(k+1))
    Htarget=(a+c)**k*q(m,c)+r(m)*((a+1)**k-c*((a+1)**k-a**k))
    assert S.expand(H-Htarget)==0
    print("k=",k,"Bernstein and shift identities PASS")

# Exact matrix test of the spectral reduction, including negative D
P=S.diag(1,0)
Q=S.Matrix([[S.Rational(9,25),S.Rational(12,25)],
            [S.Rational(12,25),S.Rational(16,25)]])
I=S.eye(2);M=P+Q
def F(k,A,B,C):
    return S.trace(A**k*(A-B)*(A-C)+B**k*(B-C)*(B-A)+C**k*(C-A)*(C-B))
for D in (S.Matrix([[1,2],[2,3]]),S.Matrix([[2,1],[1,1]]),
          S.Matrix([[-2,1],[1,4]])):
    for k in range(5):
        if k==0:
            expr=D**2-M*D+(3*M-M*M)/2
        else:
            expr=D**(k+2)-M*D**(k+1)+(M*M-M)*D**k/2+(2*M-M*M)*(I-D)
        assert F(k,P,Q,D)==S.trace(expr)
        for t0 in (0,1,3):
            assert F(k,P+t0*I,Q+t0*I,D+t0*I)==sum(comb(k,j)*t0**(k-j)*F(j,P,Q,D) for j in range(k+1))
print(N,"exact Bernstein coefficients; 15 matrix identities and 45 scalar shifts PASS")

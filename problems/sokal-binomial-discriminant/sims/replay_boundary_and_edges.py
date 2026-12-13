#!/usr/bin/env python3
"""Finite exact regressions; the arbitrary-size theorems are in the manuscript."""
from fractions import Fraction
from math import comb, factorial, prod
import sympy as sp

q, t, u, v, x = sp.symbols('q t u v x')
def C(n,k):
    return comb(n,k) if 0<=k<=n else 0
def poly(e,z):
    return sp.Poly(e,z,domain=sp.ZZ)
def quotient(a,b):
    a,b=sp.Poly(a),sp.Poly(b,*sp.Poly(a).gens)
    z,rem=sp.div(a,b)
    assert rem.is_zero
    return z
def divide_one_minus(a,m):
    a=a[:]
    for _ in range(m):
        for k in range(1,len(a)): a[k]+=a[k-1]
        assert a[-1]==0
        a.pop()
    return a
def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,z in enumerate(a):
        for j,w in enumerate(b): c[i+j]+=z*w
    return c
def A(m):
    a=[0]*(m*m+1); a[0]=C(2*m,m)
    for j in range(1,m+1): a[j*j]=2*(-1)**j*C(2*m,m+j)
    return a
def touchard(m):
    a=[0]*(m*(m+1)//2+1)
    for j in range(m+1):
        a[j*(j+1)//2]=(-1)**j*(C(2*m,m-j)-C(2*m,m-j-1))
    return divide_one_minus(a,m)
def crossing_paths(m):
    rows={0:[1]}
    for _ in range(2*m):
        out={}
        for h,p in rows.items():
            for k,z in [(h+1,p)]+([(h-1,mul(p,[1]*h))] if h else []):
                b=out.setdefault(k,[])
                b.extend([0]*max(0,len(z)-len(b)))
                for i,c in enumerate(z): b[i]+=c
        rows=out
    return rows[0]

P=[divide_one_minus(A(m),m) for m in range(31)]
for m in range(31):
    assert all(c>0 for c in P[m])
    lhs=mul(P[m],[(-1)**i*c for i,c in enumerate(P[m])])
    assert not any(lhs[1::2])
    rhs=[0]*len(lhs[::2])
    for k in range(m+1):
        for i,c in enumerate(mul(P[k],P[m-k])): rhs[i]+=C(2*m,2*k)*c
    assert lhs[::2]==rhs and all(c>0 for c in rhs)
    assert touchard(m)==crossing_paths(m)
print('boundary rotation and crossing path checks: m=0..30')

Cs,Vs=[2,u],[1,u-1]
for j in range(2,7):
    Cs.append(sp.expand(u*Cs[-1]-Cs[-2]))
    Vs.append(sp.expand(u*Vs[-1]-Vs[-2]))
def B(knots,z):
    d=sum(z**a/prod(a-b for b in knots if b!=a) for a in knots)
    p,rem=sp.div(sp.Poly(d,z),sp.Poly((z-1)**(len(knots)-1),z))
    assert rem.is_zero
    a,b=knots[0],knots[-1]-len(knots)+1
    assert all(p.nth(k)>0 for k in range(a,b+1))
    assert p.degree()==b and all(p.nth(k)==0 for k in range(a))
    return p.as_expr()
def even_to_q(p):
    terms=sp.Poly(p,t).terms()
    assert all(k[0]%2==0 for k,c in terms)
    return sp.Poly.from_dict({(k[0]//2,):c for k,c in terms},q).as_expr()
def J(n):
    f=sum(C(n,k)*q**(k*(k-1)//2)*x**k for k in range(n+1))
    return quotient(poly(sp.discriminant(f,x),q),poly(q**(n*(n-1)*(n-2)//3)*(1-q)**C(n,2),q))
def low(n):
    h=[Fraction(0)]+[Fraction(i*(n-i),(i+1)*(n-i+1)) for i in range(1,n)]+[Fraction(0)]
    l1=C(n,2)-4*sum(h)
    l2=Fraction(C(n,2),2)-8*sum(a*a for a in h)+2*sum(a*b for a,b in zip(h,h[1:]))
    return l1,l2
def edge_checks(n,p):
    T,N=C(n,2),C(n,3)
    Bn=lambda k:C(T+k-1,k) if k>=0 else 0
    lim=n-2 if n<4 else 2*n-5
    for d in range(min(lim,N)+1):
        assert p.nth(N-d)==n**n*(Bn(d)-n*(n-1)*Bn(d-n+1))
    l1,l2=low(n)
    assert Fraction(p.nth(1),p.nth(0))==l1
    assert Fraction(p.nth(2),p.nth(0))==l2+l1*l1/2

for m in range(1,7):
    R=C(2*m,m)+sum(C(2*m,m+j)*t**(j*j)*Cs[j] for j in range(1,m+1))
    S=sum(C(2*m+1,m-j)*q**(j*(j+1)//2)*Vs[j] for j in range(m+1))
    for k in range(m+1):
        e=factorial(2*m)//factorial(2*k)
        expect=e*(1-t)**(m-k)*B([j*j for j in range(k,m+1)],t)
        assert sp.expand(sp.expand(R.subs(u,v-2)).coeff(v,k)-expect)==0
        e=sp.Rational(factorial(2*m+1),2**(m-k)*factorial(2*k+1))
        expect=e*(1-q)**(m-k)*B([j*(j+1)//2 for j in range(k,m+1)],q)
        assert sp.expand(sp.expand(S.subs(u,v-2)).coeff(v,k)-expect)==0
    Qe=even_to_q(quotient(poly(sp.discriminant(R,u),t),poly(t**(2*sum(j*j for j in range(m)))*(1-t*t)**(m*(m-1)),t)).as_expr())
    Qo=quotient(poly(sp.discriminant(S,u),q),poly(q**(sum(j*(j+1) for j in range(m)))*(1-q)**(m*(m-1)),q)).as_expr()
    Tm=sum(c*q**j for j,c in enumerate(touchard(m)))
    E=quotient(poly(Qe,q),poly(Tm,q))
    assert E.degree()==4*C(m,3) and poly(Qo,q).degree()==2*sum(j*j for j in range(m))
    Bm=sum(c*q**j for j,c in enumerate(mul(P[m],[(-1)**i*c for i,c in enumerate(P[m])])[::2]))
    W=sp.Poly(sp.expand(R.subs(u,(v-1-t*t)/t)),v,t)
    assert all(b%2==0 for a,b in W.monoms())
    W=sp.Poly.from_dict({(a,b//2):c for (a,b),c in W.terms()},v,q)
    W0=quotient(poly(W.as_expr().subs(v,0),q),poly((1-q)**m,q)).as_expr()
    W1=quotient(poly(sp.diff(W.as_expr(),v).subs(v,0),q),poly((1-q)**(m-1),q)).as_expr()
    assert sp.expand(W0-Tm)==0 and sp.expand(W1-m*Tm)==0
    for n,p in [(2*m,poly(Bm*Qe**2,q)),(2*m+1,poly(S.subs(u,2)*(2*m+1)**3*Tm**3*Qo**2,q))]:
        assert p.degree()==C(n,3)
        edge_checks(n,p)
        if n<=10: assert p==J(n)
    print('reciprocal, spline, additional factor and endpoint checks: m=',m,flush=True)
for n in range(3,32):
    l1,l2=low(n)
    assert l1>0
    if n>=4: assert l2+l1*l1/2>0 and l1*l1/2>l2
print('all finite checks passed')

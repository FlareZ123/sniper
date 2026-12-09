#!/usr/bin/env python3
"""Exact Laguerre polynomial replay for the affine one- and two-terminal-gap proof.
Requires SymPy. No floating point arithmetic.
"""
import sympy as sp
from math import comb, factorial as f

x,t=sp.symbols('x t')
R=[sp.expand(sp.prod(x+j for j in range(n))) for n in range(26)]
C=[sp.expand(sum(f(j-1)*R[n-j] for j in range(1,n+1))) for n in range(len(R))]
L1=[sp.expand(n*R[n]+(1-x)*sp.diff(R[n],x)-C[n]) for n in range(len(R))]
U=[R[i]/f(i) for i in range(len(R))]
def W(n,k,m):return f(n+k-m)//f(n-m)
def A(n):
    return sum(U[m]*U[j]*sp.Rational(comb(n-1-m+j,j),comb(n-1,j)*(m+1))
               for m in range(n) for j in range(m+1))
def B(n):
    return sum(U[m]*U[j]*sp.Rational(comb(n-1-m+j,j),comb(n,j)*(m+1))
               for m in range(n) for j in range(m+2))
def Q(n,k):
    return sum(W(n,k,l)*sp.Rational(comb(n-m+l-1,l),comb(n,l)*(m+1))*U[l]*U[m]
               for l in range(k+1,n) for m in range(l,n))
def Qp(n,k):
    return sp.sympify(sum((n+1)*W(n,k,l-1)*sp.Rational(comb(n-m+l-1,l),comb(n+1,l)*(m+1))*U[l]*U[m]
                          for l in range(k+1,n+1) for m in range(l-1,n)))
def D(n,k):return sum(W(n,k,m)*U[m]*U[m+1] for m in range(n+1))
def nn(p):return all(v>=0 for v in sp.Poly(p,x).all_coeffs())
def functional(p,seq,s):return sp.expand(sum(v*seq[j[0]+s] for j,v in p.terms()))
def p(n,s):return sp.Poly((-1)**n*f(n)*sp.assoc_laguerre(n,x+s-1,t),t)
def eq(a,b):assert sp.expand(a-b)==0

for n in range(1,9):
    u,v=p(n,0),p(n+1,0)
    a,b=A(n),B(n)
    N=f(n)*f(n-1)
    eq(functional(u*u,C,0),N*(1-x)*a)
    eq(functional(u*v,C,0),f(n)**2*(1+(x-1)*b))
    h=f(n)*R[n]
    T=(n+1)**2*h-f(n)**2*(1+(x-1)*b)
    eq(T,functional(u*v,L1,0))
    beta=(n+1)*(x+n)
    assert nn(beta*a-n*b)
    assert nn(beta*functional(u*u,L1,0)/2+T)
    print("unshifted",n,"PASS")

for n in range(1,8):
    eq(x*x*B(n).subs(x,x+1)-(n+1)*D(n,0),-x+(x-1)*Qp(n,0))
    for s in range(1,9):
        k=s-1; beta=(n+1)*(x+n+s)
        if k:
            eq(x*x*Qp(n,k-1).subs(x,x+1)-(n+1)*D(n,k),
               -(n+1)*sum(W(n,k,m)*U[m]*U[m+1] for m in range(min(k-1,n)+1))
               +(x-1)*Qp(n,k))
        u,v=p(n,s),p(n+1,s)
        prefix=sum(R[h]*sum(W(n,k-h,m)*sp.sympify(U[m]).subs(x,x+h)*sp.sympify(U[m+1]).subs(x,x+h)
                             for m in range(min(k-h-1,n)+1)) for h in range(s-1))
        C_off=f(n)**2*(-(n+1)*prefix+(x-1)*Qp(n,k))
        eq(C_off,functional(u*v,C,s))
        h=f(n)*R[n+s]
        T=(n+1)*(n+s+1)*h-C_off
        eq(T,functional(u*v,L1,s))
        Z=(n-k)*W(n,k,k)*U[k]*U[k+1]/(k+1) if k<n else 0
        assert nn(beta*Q(n,k)/2-Qp(n,k)+Z)
        if k<n: assert nn(sp.Rational(n*n,(k+1)**2)*h-f(n)**2*x*Z)
        assert nn(beta*functional(u*u,L1,s)/2+T)
    print("shifted",n,"all shifts 1..8 PASS")
print("64 order/shift pairs PASS")

#!/usr/bin/env python3
"""Symbolic replay for the zero-z coupled Newton obstruction."""
import sympy as sp

t,a,b,d,e,f,c=sp.symbols('t a b d e f c')
nodes=[1,b,d,e,f]
n=len(nodes)
P=[sp.Poly(1,t)]
for r in nodes[:-1]: P.append(P[-1]*sp.Poly(t-r,t))
T=sp.zeros(n)
for i,p in enumerate(P):
    g=sp.Poly(sum((j+c)*p.nth(j)*t**(j-1) for j in range(1,i+1)),t)
    for j in range(i-1,-1,-1):
        u=g.nth(j); T[i,j]=sp.expand(u); g-=u*P[j]
    assert g.is_zero
U=sp.diag(*nodes)
for i in range(n-1): U[i,i+1]=1
Q=U.copy()
for i in range(1,n):
    for j in range(n): Q[i,j]=sp.expand(U[i,j]+a*sum(T[i,k]*Q[k,j] for k in range(i)))

def same(x,y): assert sp.cancel(x-y)==0,(x,y)
def minor(I,J): return sp.expand(Q.extract(I,J).det(method='domain-ge'))

same(T[2,0],1-(c+1)*b)
same(minor([1,2],[0,1]),a*b*((c+1)*b-1))
same(minor([1,2],[0,2]).coeff(a,1),(c+1)*(b+d)-1)
same(T[3,0].subs(b,0),1-d)
same(T[3,0].subs({b:1/(c+1),d:0}),c/(c+1))
same(T[3,1].subs({b:0,d:1}),-(c+1))
same(T[4,1].subs({b:0,d:1}),(c+1)*e)
same(T[4,2].subs({b:0,d:1}),2-(c+3)*e)
same(T[4,0].subs({b:0,d:1}),0)
D=minor([3,4],[0,2]).subs(b,0).expand()
same(D.coeff(a,0),0)
same(D.coeff(a,1),0)
same(D.coeff(a,2),-d*(d-1)**2)
same(D.subs(d,1),-2*a**3*c*(c+1))
beta,delta,eps=sp.symbols('beta delta eps')
Ddep=sp.series(D.subs({d:1+delta*a,e:eps+beta*a}),a,0,4).removeO()
same(Ddep,-2*a**3*c*(c+1))
print('14 symbolic identities PASS')

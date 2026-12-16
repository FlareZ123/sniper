#!/usr/bin/env python3
"""Exact all-rank Schubert Z interlacing certificate for <=3 rook rows.
Requires SymPy. All arithmetic is in QQ[n0,c0,e0,d][X]."""
import sympy as s
from math import comb
from itertools import product
n0,c0,e0,d,X=s.symbols('n0 c0 e0 d X');n=n0+4
P=lambda f:s.Poly(f,n0,c0,e0,d,domain='QQ')

def check_poly(V,g,deg):
    """Certify V(X)>0 on 0<=X<=g by X=g*z/(1+z)."""
    v=s.Poly(V,X)
    W=[P(v.nth(i))*g**i for i in range(deg+1)]
    sizes=[]
    for j in range(deg+1):
        q=sum((W[i]*comb(deg-i,j-i) for i in range(j+1)),P(0))
        assert all(co>=0 for co in q.coeffs())
        assert q.coeff_monomial((0,0,0,0))>0
        sizes.append(len(q.terms()))
    return sizes

for ccase,ecase in product((0,1,2),(0,1)):
    c=c0+2 if ccase==2 else s.Integer(ccase)
    e=e0+1 if ecase==1 else s.Integer(0)
    b=c+e;a=b+d
    r12=b*(b-1)/2+d*b
    r13=c*(c-1)/2+(e+d)*c
    r23=c*(c-1)/2+e*c
    r123=c*(c-1)*(c-2)/6+(e+d)*c*(c-1)/2+c*(e*(e-1)/2+e*d)
    C=1+a+b+c+r12+r13+r23+r123
    A=a+r12+r13+r123;B=b+r23
    E=b+r12+r23+r123;F=c;G=3*c+2*r13+2*r23+r123
    def DK(m):
        H=(E-B*X)*(m-2)*(X+4)+(G-F*X)*(2*m-1)*X
        D=C*(m-1)*(m-2)*(X+4)**2-(m+2)*H
        K=A*(m-1)*(m-2)*(X+4)**2-(2*m+1)*H+(G-F*X)*(m+1)*(m-1)*(X+4)
        return s.Poly(D,X,n0,c0,e0,d,domain='QQ'),s.Poly(K,X,n0,c0,e0,d,domain='QQ')
    D,K=DK(n);Dp,Kp=DK(n+1)
    nn=s.Poly(n,X,n0,c0,e0,d,domain='QQ');xx=s.Poly(X,X,n0,c0,e0,d,domain='QQ')
    V=4*nn*D*Dp-xx*(((2*nn+3)*Dp-(nn+3)*Kp)*K-nn*D*Dp)
    gamma1=P(n*(n-1)/2+a*(n-1)+2*b*(n-2)+3*c*(n-3)+r12*(n-2)+r13*(n-3)+2*r23*(n-3)+r123*(n-3))
    ds=check_poly(D.as_expr(),P(1),2)
    Q=s.Poly(D.as_expr().subs(X,X+1),X,n0,c0,e0,d,domain="QQ")
    assert all(v>=0 for v in Q.coeffs()) and Q.coeff_monomial((0,0,0,0,0))>0
    ds.append(len(Q.terms()))
    vs=check_poly(V.as_expr(),gamma1,5)
    print('c regime',ccase,'e regime',ecase,'D',ds,'V',vs,flush=True)
print('PASS: all six regimes, both endpoints included')

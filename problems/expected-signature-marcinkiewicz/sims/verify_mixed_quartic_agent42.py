#!/usr/bin/env python3
"""Exact symbolic check of the mixed (3,1) spectral witness."""
import sympy as s
I=s.eye(2)
a,b,c=s.symbols('a b c', real=True)
l=s.Symbol('l')
N=s.diag(1,-1)
def comm(X,Y): return X*Y-Y*X
def D(X): return s.kronecker_product(I,X)+s.kronecker_product(X,I)
def mats(M):
    Z=comm(M,N); U=comm(M,Z); W=comm(M,U)
    X,Y,V,L=D(M),D(Z),D(U),D(W)
    return (M*M*Z+M*Z*M+Z*M*M,M*U+U*M,W),(X*X*Y+X*Y*X+Y*X*X,X*V+V*X,L)
Bs,Cs=mats(s.Matrix([[1,-3],[1,1]]))
B=sum((p*T for p,T in zip((a,b,c),Bs)),s.zeros(2))
C=sum((p*T for p,T in zip((a,b,c),Cs)),s.zeros(4))
H=576*b*b+1728*c*c
assert s.expand(B.charpoly(l).as_expr()-(l*l-H))==0
assert s.expand(C.charpoly(l).as_expr()-l*l*(l*l+20736*a*a-4*H))==0
Bs,Cs=mats(s.Matrix([[1,-1],[1,1]]))
assert s.expand(Bs[0].charpoly(l).as_expr()-(l*l-16))==0
assert s.expand(Cs[0].charpoly(l).as_expr()-l*l*(l*l+1280))==0
print("PASS: both parameterized and pure characteristic-polynomial identities")

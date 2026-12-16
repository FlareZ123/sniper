import sympy as sp
import numpy as np
from scipy.optimize import root
from math import sqrt
from random import Random
from itertools import product
z,q=sp.symbols('z q')
I=sp.I

def K(w):
    a,b,c=w
    return sp.Matrix([[0,c,-b],[-c,0,a],[b,-a,0]])

def fg(S,W):
    v=sp.Matrix([1-z*z,I*(1+z*z),2*z])
    E=sp.Matrix([-z-q,I*(z-q),1-z*q])
    d=1+z*q
    # Direct Krylov determinant in complex frame, not formula (4).
    # d*Abar = d*S-i*K(W*E), b = W*v/d.
    b=W*v
    T=d*S-I*K(W*E)
    det=sp.Poly(sp.expand(sp.det(sp.Matrix.hstack(b,T*b,T*T*b))),z,q)
    F,rem=sp.div(det,sp.Poly(d*d,z,q))
    assert rem.is_zero
    f,g=sp.expand(F.as_expr().subs(q,0)),sp.expand(F.as_expr().coeff(q))
    assert sp.expand(F.as_expr()-f-q*g)==0
    return f,g

def modular(poly):
    return [int(sp.expand(poly).coeff(z,k).as_real_imag()[0]+10*sp.expand(poly).coeff(z,k).as_real_imag()[1])%101 for k in range(8)]

if __name__=='__main__':
    S=sp.diag(-1,2,4);W=sp.Matrix([[1,2,0],[0,1,1],[1,0,2]])
    for X in (W,-W):
        f,g=fg(S,X)
        print('Direct Krylov coefficients',modular(f),modular(g))
        print('deg gcd',sp.degree(f,z),sp.degree(g,z),sp.gcd(f,g))
    S=sp.diag(0,-5,-4); W=sp.diag(6,3,3)
    f,g=fg(S,W)
    print('Witness f,g:',sp.factor(f),sp.factor(g))
    for e in range(3):
        j,k=(e+1)%3,(e+2)%3
        t=[sp.Rational(45,32),sp.Rational(11,8),sp.Rational(43,26)][e]
        r=sp.sqrt(23)/[32,8,26][e]
        for sign in (1,-1):
            X=sign*W
            A=S+I*K(X[:,e]);B=K(X[:,j])+I*K(X[:,k]);D=A-(t+I*r)*sp.eye(3)
            Xc=D.row_join(B).col_join((-B.conjugate()).row_join(D.conjugate()))
            det=sp.simplify(Xc.det(method='berkowitz'))
            print('Direct 6x6 det',e,sign,det)

#!/usr/bin/env python3
"""Independent exact graph-to-ghost-matrix congruence regression (SymPy).

For 140 pairs (word,t), q=2..8, two exact integral t values 1,4:
(1) the actual q+1 shifted compressed eccentricity matrix has
    determinant t * det(2A+I-J);
(2) its first-core-zero Schur complement has the same determinant;
(3) the characteristic polynomial of diag(1,K+I) matches the full
    alternate-column recurrence for C(z), all coefficients exactly.
"""
import random
import sympy as sp

x,z=sp.symbols('x z')
def Cpoly(word,t):
    s=word.index(1)
    A=sp.Poly(x**s,x)
    B=sp.Poly(-x**s+2*(s-1)*x**(s-1),x)
    for bit in word[s:]:
        a,b=A,B
        if bit:
            A=sp.Poly((x+2)*a.as_expr()-2*b.as_expr(),x)
            B=sp.Poly((x+2)*b.as_expr(),x)
        else:
            A=sp.Poly(x*a.as_expr(),x)
            B=sp.Poly(x*b.as_expr()+2*a.as_expr(),x)
    return sp.Poly(sp.expand(((x+1-sp.Rational(t,2))*A.as_expr()-
        sp.Rational(t,2)*B.as_expr()).subs(x,z-1)),z)

def matrices(word,t):
    q=len(word)
    sqrt_t=sp.sqrt(t)
    A=sp.zeros(q)
    for i in range(q):
        for j in range(i+1,q):
            A[i,j]=A[j,i]=2*word[j]
    T=A+sp.eye(q)-sp.ones(q,q)
    E=sp.zeros(q+1)
    for i in range(q):
        for j in range(q):
            E[i,j]=A[i,j]+int(i==j)
        E[i,q]=E[q,i]=sqrt_t
    E[q,q]=t
    core=A[1:,1:]
    w=A[0,1:].T
    F=core+sp.eye(q-1)-w*w.T
    K=sp.zeros(q)
    for i in range(q-1):
        for j in range(q-1):
            K[i,j]=F[i,j]
        K[i,q-1]=K[q-1,i]=sqrt_t*(1-w[i])
    return E,T,K

def main():
    rng=random.Random(140)
    total=0
    for q in range(2,9):
        for _ in range(10):
            word=(0,)+tuple(rng.randrange(2) for j in range(q-2))+(1,)
            for t in (1,4):
                E,T,K=matrices(word,t)
                assert E.det()==t*T.det()
                assert E.det()==K.det()
                assert sp.expand((z-1)*K.charpoly(z).as_expr()-
                                 Cpoly(word,t).as_expr())==0
                total+=1
    print('EXACT_GHOST_MATRIX_BRIDGE_PASS',total,'word/t cases')

if __name__=='__main__':
    main()

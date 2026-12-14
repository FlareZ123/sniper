#!/usr/bin/env python3
"""Exact rational regression for det(Q)+t*tr(C adj Q), Q=x^2 A-xB-D.
The all-order proof is analytic; this script checks small literal matrices.
Only SymPy and the standard library are required. No floating point.
"""
from random import Random
import sympy as sp

x = sp.Symbol('x')
rng = Random(106_20261214)

def mat(n):
    return sp.Matrix(n, n, [rng.randrange(-2,3) for _ in range(n*n)])

def pd(n):
    M = mat(n)
    return M.T*M+sp.eye(n)

def poly_det(M):
    return sp.Poly(M.det(method='domain-ge'),x,domain=sp.QQ)

def counts(P):
    # Count with multiplicity using square-free factors; P must be nonzero.
    neg=pos=zero=0
    for f,k in P.sqf_list()[1]:
        if f.eval(0)==0:
            zero+=k
            f=f.exquo(sp.Poly(x,x,domain=sp.QQ))
        if f.degree()>0:
            neg+=k*f.count_roots(-sp.oo,0)
            pos+=k*f.count_roots(0,sp.oo)
    return neg,zero,pos

def run(A,B,C,D):
    n=A.rows
    Q=x*x*A-x*B-D
    P=poly_det(Q)
    # Independently use multilinearity in columns to get first derivative.
    R=sp.Poly(0,x,domain=sp.QQ)
    for i in range(n):
        M=Q.copy(); M[:,i]=C[:,i]
        R+=poly_det(M)
    Di=D.inv()
    s=sp.trace(Di*C)
    a=sp.trace(Di*B*Di*C)
    b=sp.trace(Di*A*Di*C+Di*B*Di*B*Di*C)
    assert s>0 and b>0
    assert P.eval(0)==(-1)**n*D.det()
    assert R.eval(0)==-s*P.eval(0)
    for t in [-2/s,-1/(3*s),sp.S.Zero,1/(3*s),sp.Rational(999,1000)/s]:
        T=P+t*R
        assert T.degree()==2*n and counts(T)==(n,0,n), (n,t,T,counts(T))
    T=P+R/s
    expected=(n-1,1,n) if a>0 else (n,1,n-1) if a<0 else (n-1,2,n-1)
    assert counts(T)==expected,(n,a,counts(T),expected)
    assert T.diff().eval(0)==P.eval(0)*a/s
    if a==0:
        assert T.diff((x,2)).eval(0)==-2*P.eval(0)*b/s
    # Sharpness of the sector threshold via sign of constant coefficient.
    U=P+2*R/s
    assert U.eval(0)*P.eval(0)<0
    return 6

def main():
    tests=0; cases=0; bc={-1:0,0:0,1:0}
    for n in range(1,5):
        for _ in range(6):
            A,D,C=pd(n),pd(n),pd(n)
            M=mat(n)
            for B in (M+M.T, sp.zeros(n), pd(n), -pd(n)):
                a=sp.trace(D.inv()*B*D.inv()*C)
                bc[int(sp.sign(a))]+=1
                tests+=run(A,B,C,D); cases+=1
        # Repeated baseline roots and rank-one C: weak interlacing cases.
        v=sp.Matrix([i+1 for i in range(n)])
        tests+=run(sp.eye(n),sp.zeros(n),v*v.T,sp.eye(n)); cases+=1;bc[0]+=1
        s=sp.trace(v*v.T)
        z=sp.Poly((x*x-1)**(n-1)*((x*x-1)+2),x)
        assert counts(z)==(n-1,0,n-1) and z.degree()==2*n
    print(f'PASS: {cases} exact matrix cases, {tests} full multiplicity Sturm counts; boundary derivative signs {bc}; 4 exact sharp nonreal examples')
if __name__=='__main__':
    main()

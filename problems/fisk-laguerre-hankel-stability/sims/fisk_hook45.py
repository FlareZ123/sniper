#!/usr/bin/env python3
"""Independent exact hook reduction and obstruction to naive accretivity."""
from fractions import Fraction as Q
from math import factorial, comb, prod
import sympy as s
from fisk_finite_growth45 import wronskian

def rising(a,k): return prod(range(a,a+k))
def D(j,M,x): return sum(comb(j,k)*rising(M,k)*x**(j-k) for k in range(j+1))
def E(j,M,x): return sum(comb(j,k)*factorial(M-1)//factorial(M-1-k)*x**(j-k) for k in range(j+1))
def Kmat(m,n,x):
    k=min(m,n); M=m+n-1
    l=[m-i-1 for i in range(k)]; a=[n-i-1 for i in range(k)]
    ds=[s.cancel(D(i+1,M,x)/D(i,M,x)) for i in l]
    es=[s.cancel(x*j*E(j-1,M,x)/E(j,M,x)) if j else 0 for j in a]
    C=s.Matrix([[s.Rational(1,i+j+1) for j in a] for i in l]); K=s.Matrix([[(ds[i]+es[j])*C[i,j] for j in range(k)] for i in range(k)])
    return K,C,prod(D(i,M,x) for i in l)*prod(E(j,M,x) for j in a)

def check(m,n):
    a=wronskian(m,n); d=m*n
    # Evaluate at d+1 exact positive integers to certify the polynomial equality;
    # hook Schur identity implies RHS polynomial a priori.
    for x in range(1,d+2):
        K,C,fac=Kmat(m,n,s.Integer(x)); z=fac*K.det()/C.det()
        assert z==sum(s.Rational(t.numerator,t.denominator)*x**i for i,t in enumerate(a))/s.Rational(a[-1].numerator,a[-1].denominator),(m,n,x,z)
    print('hook reduction PASS',m,n,flush=True)

def witness(m,n,y):
    K,C,_=Kmat(m,n,s.I*y); H=(K+K.conjugate().T)/2
    # Exact leading-principal-minor LDL pivots, returning witness by congruence.
    k=K.rows; L=s.eye(k); W=H.copy()
    for i in range(k):
        d=s.simplify(W[i,i]); assert d.is_real
        if d<0:
            h=L.conjugate().T.inv()[:,i]; val=s.simplify((h.conjugate().T*H*h)[0]); assert val<0
            return i,d,h,val
        if d==0: return None
        for j in range(i+1,k): L[j,i]=s.simplify(W[j,i]/d)
        for j in range(i+1,k):
            for k1 in range(i+1,k): W[j,k1]=s.simplify(W[j,k1]-L[j,i]*d*s.conjugate(L[k1,i]))
    return None
if __name__=='__main__':
    for m in range(1,6):
        for n in range(1,6): check(m,n)
    for k in range(2,7):
        for y in [1,3,10,30,100,300]:
            w=witness(k,k,y)
            if w:
                print('exact nonaccretivity',k,k,y,w,flush=True); quit()
    print('no witness')

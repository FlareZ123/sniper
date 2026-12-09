#!/usr/bin/env python3
"""Exact rational all-order certificate for numerical q-SGS, 1<q<4.
Companion to mixed-positive-law-agent23.md. No floating-point proof steps.
"""
from fractions import Fraction as F
from math import ceil
import argparse
import sympy as sp
from sympy.polys.matrices import DomainMatrix

def tail_bound(q, x, a, b):
    p = 1/q
    A = a/b
    C = x*(q-1)/b + A - 1
    beta = min(F(1), 1+C*p)
    z = (q-1)/(q+1)
    tlo = 2*sum(z**(2*k+1)/F(2*k+1) for k in range(8))
    g0 = F(1,2**ceil(F(15,4)/tlo))
    T = (1+p)/(1-p)
    N = 1
    while True:
        E = p**N/beta*(2*A*(F(N-1)/(1-p)+p/(1-p)**2)+abs(C)/(1-p)**2)
        if A*p**N <= beta/2 and E <= F(1,4) and 4*E*T <= g0/2:
            return N, g0/2
        N += 1

def moments(q,x,a,b,nmax):
    powers = [q**i for i in range(nmax+1)]
    br = [(z-1)/(q-1) for z in powers]
    out = [F(1)]
    for n in range(1,nmax+1):
        y = x
        for i in range(1,n):
            y *= powers[i]*x+br[i]*a+powers[i]*br[n-i]*b
        out.append(y)
    return out

def rational_pd(M):
    M = [list(row) for row in M]
    for k in range(len(M)):
        d = M[k][k]
        if d <= 0:
            return False
        for i in range(k+1,len(M)):
            for j in range(i,len(M)):
                M[j][i] -= M[i][k]*M[j][k]/d
                M[i][j] = M[j][i]
    return True

def solve(D,C):
    Dm = DomainMatrix.from_Matrix(sp.Matrix(D))
    Cm = DomainMatrix.from_Matrix(sp.Matrix(C))
    Dm,Cm = Dm.unify(Cm)
    X,den = Dm.solve_den(Cm)
    den = F(den.numerator,den.denominator)
    return [[F(v)/den for v in row] for row in X.to_Matrix().tolist()]

def certify(q,x,a,b,L_extra=8):
    assert 1<q<4 and x>0 and a>=0 and b>0 and L_extra>0
    N,gamma=tail_bound(q,x,a,b)
    p=1/q
    M=1+2/(1-p)
    def B(d):
        assert d>=1
        return p**(d*d//2)/(1-p)
    outcomes=[]
    for s in (0,1):
        m=max(1,(N-s+1)//2)
        L=m+L_extra
        P=moments(q,x,a,b,2*L+s)
        A0=[[P[s+i+j] for j in range(m)] for i in range(m)]
        D=[[P[s+i+j] for j in range(m,L)] for i in range(m,L)]
        C=[[P[s+i+j] for j in range(m)] for i in range(m,L)]
        X=solve(D,C)
        assert all(sum(D[i][k]*X[k][j] for k in range(L-m))==C[i][j]
                   for i in range(L-m) for j in range(m))
        S=[[A0[i][j]-sum(C[k][i]*X[k][j] for k in range(L-m))
            for j in range(m)] for i in range(m)]
        err=M*(sum(B(L-j) for j in range(m))+
               sum(B(L-k)*sum(P[s+2*k]/P[s+2*j]*X[k-m][j]**2
                              for j in range(m)) for k in range(m,L)))
        E=err/gamma
        Slo=[[S[i][j]-(E*P[s+2*i] if i==j else 0)
              for j in range(m)] for i in range(m)]
        ok=rational_pd(Slo)
        outcomes.append(ok)
        print(f'q={q} x={x} a={a} b={b} s={s} N={N} m={m} L={L} gamma={gamma} error_bound={float(E):.5g} exact_PD={ok}',flush=True)
    return all(outcomes)

if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('q',type=F);parser.add_argument('x',type=F)
    parser.add_argument('a',type=F);parser.add_argument('b',type=F)
    parser.add_argument('--extra',type=int,default=8)
    args=parser.parse_args()
    raise SystemExit(0 if certify(args.q,args.x,args.a,args.b,args.extra) else 1)

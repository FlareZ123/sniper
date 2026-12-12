#!/usr/bin/env python3
"""Exact polynomial bracketing for normalized quadratic t=3n+4, n>=2.
The finite scan is optional; the printed cutoff is rigorous for every n.
No numerical roots or floating arithmetic.
"""
from fractions import Fraction as F
from math import lcm
import sympy as sp
import argparse
A=sp.symbols('A')
def certificate(n):
    assert n>=2
    b=[F(1)]
    for j in range(1,n+1):b.append(b[-1]*F(3*j-1,3*j))
    b[-1]+=F(1,3)
    D=lcm(*(c.denominator for c in b));assert D%3==0
    N=sum(int(D*c)*A**(n-j) for j,c in enumerate(b))
    assert all(D*c==int(D*c) for c in b)
    # All coefficients except the constant divisible by 3, and constant a unit.
    P=sp.Poly(N,A,domain=sp.ZZ);cs=list(map(int,P.all_coeffs()))
    assert all(c%3==0 for c in cs[:-1]) and cs[-1]%3!=0
    R=sum(A**j for j in range(3*n+3))
    hs=[]
    for s in (-1,1):
        K=N+s
        H=sp.Poly(K*(A*K-D)*(D+(A-1)*(K-D))-D**3*R,A,domain=sp.ZZ)
        c=list(map(int,H.all_coeffs()));d=H.degree()
        assert d==2*n+2 and c[0]==s*3*D**2
        def good(x):return abs(c[0])*x**d>sum(abs(v)*x**(d-i) for i,v in enumerate(c[1:],1))
        l=2;h=2
        while not good(h):h*=2
        while l<h:
            m=(l+h)//2
            if good(m):h=m
            else:l=m+1
        assert good(l);hs.append(l)
    X=max(hs)
    # Guarantee both brackets lie outside [-2,2] and with sign a^n.
    p=cs
    def goodp(x):return D*x**n>sum(abs(v)*x**(n-i) for i,v in enumerate(p[1:],1))+1+2*D
    while not goodp(X):X*=2
    # Small k not a root for x>=X: |R| >= (x-1)*x^(3n+1),
    # |k(ak-1)L| <= 2(2x+1)(1+3(x+1)).  Crude monotone domination.
    assert (X-1)*X**(3*n+1)>2*(2*X+1)*(1+3*(X+1))
    return D,X,cs

def finite(n,X):
    hits=[]
    for x in range(2,X):
        for a in (x,-x):
            q=a-1;R=sum(a**j for j in range(3*n+3));s=1 if R>0 else -1
            def f(k):return k*(a*k-1)*(1+q*(k-1))
            for k in (-1,1):
                if f(k)==R:hits.append((a,k))
            def v(y):return s*f(s*y)
            lo=2;hi=2
            while v(hi)<abs(R):hi*=2
            while lo<hi:
                m=(lo+hi)//2
                if v(m)<abs(R):lo=m+1
                else:hi=m
            if v(lo)==abs(R):hits.append((a,s*lo))
    return hits

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('n',type=int,nargs='+');p.add_argument('--finite',action='store_true');p.add_argument('--cap',type=int,default=10**6);args=p.parse_args()
    for n in args.n:
        D,X,c=certificate(n);print('n',n,'t',3*n+4,'D',D,'cutoff',X,flush=True)
        if args.finite and X<=args.cap:print('finite hits',finite(n,X),flush=True)

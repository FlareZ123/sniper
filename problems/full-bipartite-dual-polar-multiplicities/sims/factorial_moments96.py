#!/usr/bin/env python3
"""Exact rank-factorial moments, polynomial coefficients, interpolation tests."""
from fractions import Fraction as F
from math import comb, prod
from moment_lattice96 import rank_polys, moment_poly, evaluate


def u(q,k):
    return F(q)**k+F(q)**(-k)-2


def fac(q,n,k):
    return prod(u(q,k)-u(q,i) for i in range(n))


def finfty(q,E,n):
    if n==0:
        return F(1)
    Q=F(1,q);a=F(1,E)
    return 2*a**n*q**(n*(n+1)//2)*prod(1-Q**(n+i) for i in range(n))/prod(1+a*Q**i for i in range(n))


def coeffs(q,n):
    out=[F(1)]
    for i in range(n):
        c=[F(0)]*(len(out)+1)
        for j,x in enumerate(out):
            c[j]+=u(q,j)*x;c[j+1]+=x
        out=c
    return out


def test_factorial():
    count=poly_checks=0
    for q in (2,3,4,5,7,9):
        Q=F(1,q)
        for E in (2,3,4,7,9):
            a=F(1,E)
            pol=[moment_poly(Q,a,m) for m in range(9)]
            moments=[[sum((-1)**(n-k)*comb(2*n,n-k)*(pol[abs(k)][i] if i<=abs(k) else 0)
                      for k in range(-n,n+1)) for i in range(n+1)] for n in range(9)]
            for n,p in enumerate(moments):
                assert all((-1)**i*x>0 for i,x in enumerate(p))
                cs=coeffs(q,n)
                for w in (F(0),F(-1,4),F(-2),F(2,7)):
                    assert evaluate(p,w)==sum(cs[j]*finfty(q,E,j)*prod(1-w*q**r for r in range(j)) for j in range(n+1))
                    poly_checks+=1
            for D,P in enumerate(rank_polys(q,E,13)):
                V=sum(P)
                for n in range(9):
                    direct=sum(F(c,V)*fac(q,n,i-D) for i,c in enumerate(P))
                    exact=finfty(q,E,n)*prod(1-Q**(D-r) for r in range(n))
                    assert direct==exact
                    count+=1
            for n in range(1,9):
                assert all(evaluate(moments[n],Q**D)>evaluate(moments[n],Q**(D-1)) for D in range(1,14))
    return count,poly_checks


def test_linearization():
    checks=0
    for q in (2,3,4,7):
        Q=F(1,q);G=[F(1)]
        for n in range(1,30):G.append(G[-1]*(1-Q**n))
        for j in range(10):
            c=[F(1)]
            for i in range(10):
                for r,x in enumerate(c):
                    if r>min(i,j):
                        assert x==0
                    else:
                        y=q**(r*(i+j-r))*G[i]*G[j]/(G[r]*G[i-r]*G[j-r])*prod(1-Q**(i+j-r+k) for k in range(r))
                        assert x==y
                    checks+=1
                cc=[F(0)]*(len(c)+1)
                for r,x in enumerate(c):
                    cc[r]+=x;cc[r+1]+=(u(q,i+j-r)-u(q,i))*x
                c=cc
    return checks


def test_thresholds():
    checks=0
    for q in (2,3,4,9):
        for D in range(6):
            Y=[u(q,k) for k in range(D+1)]
            T=[(Y[i]+Y[i+1])/2 for i in range(D)]+[Y[-1]+1]
            nodes=sorted(Y+T)
            c=[1/prod(x-y for y in nodes if y!=x) for x in nodes]
            assert all((v<0)==(x in Y) for x,v in zip(nodes,c))
            for m in range(2*D+1):
                assert sum(v*x**m for v,x in zip(c,nodes))==0
                checks+=1
            nodes=Y+[u(q,D+1)]
            c=[1/prod(x-y for y in nodes if y!=x) for x in nodes]
            assert c[-1]>0
            for m in range(D+1):
                assert sum(v*x**m for v,x in zip(c,nodes))==0
                checks+=1
    return checks


if __name__=='__main__':
    print('factorial comparisons, coefficient identities:',test_factorial())
    print('linearization checks:',test_linearization())
    print('finite threshold witnesses:',test_thresholds())
    print('PASS')

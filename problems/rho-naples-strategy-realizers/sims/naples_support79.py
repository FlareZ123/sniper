#!/usr/bin/env python3
"""Exact tests of the positive auxiliary marker for aggregate minimal Naples pairs.
No numerical root fitting or floating-point positivity is used in the assertions.
"""
from collections import Counter
from math import comb
from fractions import Fraction
from naples_aggregate79 import scalar_counts

def addto(a,b,k=1,shift=(0,0)):
    x,y=shift
    for (i,j),v in b.items():
        a[i+x,j+y]+=k*v

def multiply(a,b):
    c=Counter()
    for (i,j),v in a.items():
        for (u,w),z in b.items():
            c[i+u,j+w]+=v*z
    return c

def marker_counts(N):
    C=[1]+[(m+1)**(m-1) for m in range(1,N+1)]
    E=[Counter()]
    P=[Counter({(0,0):1})]
    for m in range(1,N+1):
        e=Counter({(1,0):(m-1)*C[m-1]})
        for j in range(1,m):
            l=m-1-j
            factor=Counter({(0,1):C[l]})
            remainder=P[l].copy()
            remainder[0,0]-=C[l]
            assert min(remainder.values(),default=0)>=0
            addto(factor,+remainder,shift=(1,0))
            addto(e,multiply(E[j],factor),comb(m-1,j)*j)
        E.append(+e)
        p=Counter({(0,0):C[m]})
        for j in range(1,m+1):
            addto(p,multiply(E[j],P[m-j]),comb(m,j))
        P.append(+p)
    return C,E,P

def substitute(poly):
    ans=Counter()
    for (i,j),v in poly.items():
        for k in range(j+1):
            ans[i+k]+=v*comb(j,k)
    return +ans

def check(N=25):
    C,E,P=marker_counts(N)
    monomials=0
    for n,p in enumerate(P):
        s=substitute(p)
        assert s[0]==C[n]
        if n:
            from math import factorial
            assert max(s)==n-1 and s[n-1]==factorial(n-1)
            assert all(i+j<=n-1 and a>0 for (i,j),a in p.items())
        for q in (0,1,2,3,7):
            assert sum(a*q**i for i,a in s.items())==scalar_counts(n,q)[2][n]
        # At q=1: exact law of total variance with Bernoulli(1/2) latent bits.
        den=sum(s.values())
        mean=Fraction(sum(i*a for i,a in s.items()),den)
        var=Fraction(sum(i*i*a for i,a in s.items()),den)-mean**2
        ej=Fraction(sum(j*a*2**j for (i,j),a in p.items()),den)
        ei=Fraction(sum(i*a*2**j for (i,j),a in p.items()),den)
        conditional_var=Fraction(sum((2*i+j)**2*a*2**j for (i,j),a in p.items()),4*den)-mean**2
        assert mean==ei+ej/2
        assert var==conditional_var+ej/4 and conditional_var>=0
        if n>=2:
            assert ej<=2*mean<=2*(n-1)-ej
        if n in (5,10,20,N):
            print(n,"support mean/n",float(mean/n),"variance/n",float(var/n),
                  "latent mean/n",float(ej/n))
        monomials+=len(p)
    print("PASS",N+1,"polynomials",monomials,"positive marker monomials")
if __name__=="__main__":
    import argparse
    parser=argparse.ArgumentParser()
    parser.add_argument("--n",type=int,default=25)
    check(parser.parse_args().n)

#!/usr/bin/env python3
"""Exact rational third-order Bonferroni bound for odd k."""
from fractions import Fraction as F
from math import comb
import argparse

def bounded_sequences(N, colors, h):
    a = [1] + [0]*N
    for _ in range(colors):
        a = [sum(comb(i,r)*a[i-r] for r in range(min(i,h)+1))
             for i in range(N+1)]
    return a[N]

def bound(k,q):
    assert k>=5 and k%2==1 and q>=2
    h=(k-1)//2
    N=k+2
    n=k*(h+2)-1
    g=(q*q-1)*(q*q-q)
    p=F(1,q**(2*n))
    R=1+(q+1)*(q**k-1)
    A,rem=divmod(R**N-1-(q+1)*(q**(k*N)-1),g)
    assert rem==0
    S=bounded_sequences(N,q+1,h)
    if not S:
        return F(-1)
    B,rem=divmod(S*(q**k-1)**N,g)
    assert rem==0
    delta=F(S,(q+1)**N)
    alpha=A*p
    lam=B*p
    L=(q**(N+(k-1)*h-1)-1)//(q-1)
    P3=q*q+q+1
    P4=q**3+q*q+q+1
    mu=lam*(q+1)*L/q**n
    E1=mu*(lam+F(P3*L,q**n)+P3)/2
    E2=lam*lam*P4*F(L,q**n)/6
    z=F(q-1,q**k-1)
    E3=lam*lam*g*(z+(1-z)/(q+1))**N/(6*delta)
    return 1-alpha+(lam*lam-lam*p)/2-lam**3/6-E1-E2-E3

if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--k',type=int,default=5)
    parser.add_argument('--q',type=int,nargs='+',default=[19,23,25,27])
    args=parser.parse_args()
    for q in args.q:
        ans=bound(args.k,q)
        assert ans>0,(args.k,q,ans)
        print(f'k={args.k} q={q}: exact positive lower bound {float(ans):.9f}')

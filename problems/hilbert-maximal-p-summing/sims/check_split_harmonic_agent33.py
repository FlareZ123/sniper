#!/usr/bin/env python3
"""Exact diagnostics for the analytic split-tensor harmonic-gap proof.
No external dependencies. These finite checks are not the all-order proof.
"""
from fractions import Fraction as F
from functools import lru_cache
from math import comb, factorial, prod

def falling(x,k): return prod(x-j for j in range(k))
def binom(x,k): return F(falling(x,k),factorial(k))
@lru_cache(None)
def D(d,s): return prod(d+2*j for j in range(s))
@lru_cache(None)
def ev(d,r,h):
    if r<h or (r-h)%2: return F(0)
    k=(r-h)//2
    return F(factorial(r),2**k*factorial(k)*D(d,(r+h)//2))

def overlap(d,m,k):
    alpha=F(d,2)
    A=sum(F(comb(k,r)*comb(m-k,k-r),comb(m,k))*F(factorial(2*k-r)*D(d,2*k),factorial(2*k)*D(d,2*k-r)) for r in range(max(0,2*k-m),k+1))
    T=F(prod(alpha+m+j for j in range(k)),falling(m,k))
    N=m+alpha+k-1; M=alpha+2*k-1
    qs=[F(comb(m-k,k-r))*binom(M,r)/binom(N,k) for r in range(k+1)]
    bs=[F(2**r*falling(k,r),falling(2*k,r)) for r in range(k+1)]
    assert sum(qs)==1
    assert sum(q*r*(r-1) for r,q in enumerate(qs))==k*(k-1)*M*(M-1)/(N*(N-1))
    assert A/T==sum(q*b for q,b in zip(qs,bs))
    assert ev(d,2*m,0)/ev(d,2*m,2*k)==T
    if k==1: assert A==T
    else:
        delta=(alpha+2)/((2*m+alpha-1)*(2*m+alpha-2))
        assert 1-A/T>=M*(M-1)/((2*k-1)*N*(N-1))>=delta>0
    return A,T

@lru_cache(None)
def zonal(d,j):
    p={j:F(1)}
    for k in range(1,j//2+1):
        p[j-2*k]=-p[j-2*k+2]*F((j-2*k+2)*(j-2*k+1),2*k*(2*j-2*k+d-2))
    return p

def harmonic_kernel(d,m):
    rem={m:F(1)}; K={}; l={}
    for j in range(m,-1,-2):
        K[j]={r:a*rem[j] for r,a in zonal(d,j).items()}; l[j]=ev(d,m,j)
        for r,a in K[j].items(): rem[r]=rem.get(r,0)-a
    assert all(v==0 for v in rem.values())
    W={}
    for i in K:
        for j in K:
            if i>j: continue
            for a,ca in K[i].items():
                for b,cb in K[j].items():
                    W[a+b]=W.get(a+b,0)+(2 if i==j else 4)*ca*cb/(l[i]+l[j])
    return W

if __name__=='__main__':
    n=0
    for d in (2,3,4,5,7,10,25,100,1000):
        for m in range(2,31):
            for k in range(1,m+1): overlap(d,m,k); n+=1
    print('PASS overlap, Vandermonde and factorial-moment inequalities:', n)
    n=0
    for d in (2,3,5,10,50,1000):
        for m in range(2,17):
            W=harmonic_kernel(d,m);c=ev(d,2*m,0)
            for k in range(1,m+1):
                w=sum(a*ev(d,r,2*k) for r,a in W.items());v=ev(d,2*m,2*k)
                A,T=overlap(d,m,k)
                assert w*A>=1 and c*w/v>=T/A
                if k==1: assert c*w/v==1
                n+=1
    print('PASS independent exact Lyapunov-kernel comparisons:', n)

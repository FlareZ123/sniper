#!/usr/bin/env python3
"""Exact finite-variable Bell transform certificate for full/near-full marks."""
from collections import Counter, defaultdict
from functools import lru_cache
from itertools import combinations_with_replacement
from math import comb, factorial, prod
import argparse, time

@lru_cache(None)
def stirling(n,k):
    if n==0: return int(k==0)
    if k<=0 or k>n: return 0
    return k*stirling(n-1,k)+stirling(n-1,k-1)

def binomial_convolution(a,b,N):
    c=[0]*(N+1)
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b[:N-i+1]):
                if y: c[i+j]+=comb(i+j,i)*x*y
    return c

def certify(w,N):
    @lru_cache(None)
    def orbit(mu):
        return factorial(w)//prod(factorial(v) for v in Counter(mu).values())
    @lru_cache(None)
    def multiply_monomial(mu,k):
        groups=tuple(Counter(mu).items()); out=defaultdict(int)
        def visit(j,left,vals,weight):
            if j==len(groups):
                if not left:
                    nu=tuple(sorted(vals,reverse=True));out[nu]+=weight
                return
            a,b=groups[j]
            for q in range(min(b,left)+1):
                visit(j+1,left-q,vals+(a+1,)*q+(a,)*(b-q),weight*comb(b,q))
        visit(0,k,(),1)
        res={}
        for nu,c in out.items():
            v=c*orbit(mu); d=orbit(nu)
            assert v%d==0
            res[nu]=v//d
        return res
    @lru_cache(None)
    def elem(mu):
        if not mu[0]:return {mu:1}
        k=sum(x>0 for x in mu); prior=tuple(max(0,x-1) for x in mu)
        out=defaultdict(int)
        for nu,c in elem(prior).items():
            for eta,d in multiply_monomial(nu,k).items():out[eta]+=c*d
        assert out[mu]==1 and all(nu<=mu for nu in out)
        return dict(out)
    A=[[stirling(N-l,k) for l in range(N+1)] for k in range(N+1)]
    @lru_cache(None)
    def coeff(mu):
        if not mu:return [1]+[0]*N
        return binomial_convolution(coeff(mu[:-1]),A[mu[-1]],N)
    mus=sorted((tuple(reversed(p)) for p in combinations_with_replacement(range(N+1),w)),reverse=True)
    values={mu:coeff(mu).copy() for mu in mus}; tested=0; neg=[]; maxbasis=0
    for mu in mus:
        v=values[mu]; tested+=N+1
        if min(v)<0:
            neg.append((mu,[(i,x) for i,x in enumerate(v) if x<0]))
        if any(v):
            E=elem(mu);maxbasis=max(maxbasis,len(E))
            for nu,c in E.items():
                if nu!=mu:
                    dst=values[nu]
                    for i,x in enumerate(v):dst[i]-=c*x
    return len(mus),tested,len(neg),neg[:3],maxbasis

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('w',type=int);p.add_argument('N0',type=int);p.add_argument('N1',type=int);a=p.parse_args()
    for N in range(a.N0,a.N1+1):
        start=time.monotonic();z=certify(a.w,N);print(a.w,N,*z,round(time.monotonic()-start,3),flush=True)
        assert z[2]==0, z

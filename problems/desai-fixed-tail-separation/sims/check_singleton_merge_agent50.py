#!/usr/bin/env python3
"""Exact diagnostic for the singleton tail-order theorem (not the general census)."""
from math import comb, lcm
from functools import lru_cache
from argparse import ArgumentParser

@lru_cache(None)
def factor(l, sig):
    return tuple(2*comb(l,j) if j%2==(sig==-1) else 0 for j in range(l+1))
def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b):
                if y: c[i+j]+=x*y
    return tuple(c)
def partitions(n,lo=2):
    if n==0: yield ()
    for a in range(lo,n+1):
        for b in partitions(n-a,a): yield (a,)+b
@lru_cache(None)
def polynomial(a):
    if not a: return (1,)
    return mul(factor(a[0],1 if a[0]%2 else -1),polynomial(a[1:]))
@lru_cache(None)
def weight(n,d,p,q):
    K=n+d+1; L=lcm(*range(1,K+1))
    return tuple((q**(j+d+1)-p**(j+d+1))*q**(K-j-d-1)*(L//(j+d+1)) for j in range(n+1))
def run(nmax):
    profiles=tests=equal=same=0
    for n in range(4,nmax+1):
        for a in partitions(n):
            if len(a)<2:continue
            profiles+=1; L=a[0];sig=1 if L%2 else -1
            P=polynomial(a)
            # Equal-sign residual comparison is the original problem; the stronger
            # statement includes the extremal singleton sign even when it differs.
            for s in {sig, 1 if n%2 else -1}:
                Q=factor(n,s);diff=tuple(sig*(x-y) for x,y in zip(P,Q))
                expected=(sig==1 and s==1 and a.count(L)==1 and all(x==L+1 for x in a[1:]))
                for d,p,q in [(0,0,1),(1,0,1),(2,0,1),(3,0,1),(0,1,4),(0,1,2),(0,3,4)]:
                    v=sum(x*y for x,y in zip(diff,weight(n,d,p,q)))
                    assert v>=0,(a,s,d,p,q,v)
                    assert (v==0)==(expected and d==0 and p==0),(a,s,d,p,q,v)
                    tests+=1
                    if v==0: equal+=1
                    if v==0 and (len(a)-1)%2==0 and s==(1 if n%2 else -1):same+=1
    print(f'PASS n<= {nmax}: {profiles} residual populations, {tests} exact tail/monomial integrals, {equal} unweighted ties, {same} equal-sign ties')
if __name__=='__main__':
    p=ArgumentParser();p.add_argument('--nmax',type=int,default=40);run(p.parse_args().nmax)

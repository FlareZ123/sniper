#!/usr/bin/env python3
"""Diagnostics for the analytic digit/valuation theorems; no external packages."""
from math import comb, factorial
from functools import lru_cache
from collections import defaultdict
from itertools import product
import random
from near_dense93 import Z

@lru_cache(None)
def stir(n,k):
    if n==0:return int(k==0)
    if k<=0 or k>n:return 0
    return stir(n-1,k-1)+k*stir(n-1,k)

@lru_cache(None)
def cp(a,b,p):
    # Periodic extension of c(a,b) for positive a,b.
    a=(a-1)%(p-1)+1; b=(b-1)%(p-1)+1
    return sum((-1)**(u-1)*factorial(u-1)*stir(a,u)*pow(-u,b,p) for u in range(1,a+1))%p

def digits(m,p):
    ds=[]
    while m:ds.append(m%p);m//=p
    return ds

def binom_mod(a,b,p):
    t=1
    while a or b:
        x,y=a%p,b%p
        if y>x:return 0
        t=t*comb(x,y)%p;a//=p;b//=p
    return t

def vp(a,p):
    assert a!=0
    k=0
    while a%p==0:k+=1;a//=p
    return k

def brute(m,p,k):
    J=p**k;res=0
    for a in range(1,m):
        u=binom_mod(m,a,p)
        if u==0:continue
        for b in range(a-J,0,-J):
            v=binom_mod(m,b,p)
            if v==0 or (a-b)%(p*J)==0:continue
            res+=u*v*cp(a,b,p)*cp(m-a,m-b,p)
    return res%p

def compressed(m,p,k):
    assert p>2
    d=digits(m,p)+[0]*(k+1); t=d[k]; H=sum(d[k+1:]); r=m%p**k
    M=m%(p-1); q=p-1
    def mul(A,B):
        C=defaultdict(int)
        for (a,b),v in A.items():
            for (c,e),w in B.items():
                C[((a+c)%q,(b+e)%q)]=(C[((a+c)%q,(b+e)%q)]+v*w)%p
        return {i:v for i,v in C.items() if v}
    def poly(terms):
        A=defaultdict(int)
        for a,b,v in terms:A[(a%q,b%q)]=(A[(a%q,b%q)]+v)%p
        return {i:v for i,v in A.items() if v}
    def L(A):
        return sum(v*cp(a,b,p)*cp(M-a,M-b,p) for (a,b),v in A.items())%p
    A={(0,0):1}
    for z in d[:k]:A=mul(A,poly((u,u,comb(z,u)**2) for u in range(z+1)))
    A=mul(A,poly((u,v,comb(t,u)*comb(t,v)) for u in range(t+1) for v in range(t+1) if u!=v))
    H=(H-1)%q+1 if H else 0
    A=mul(A,poly((u,v,comb(H,u)*comb(H,v)) for u in range(H+1) for v in range(H+1)))
    E=mul(poly((0,v,comb(t,v)) for v in range(1,t+1)),poly((0,v,comb(H,v)) for v in range(H+1)))
    intersection=L({(0,M):1}) if r==0 and t else 0
    return (L(A)-4*L(E)+2*intersection)*pow(2,-1,p)%p

def criterion3(m,k):
    j=3**k; r=m%j; t=m//j%3; hi=m//(3*j)
    if t==0:return False
    ds=digits(r,3); l1=ds.count(1); l2=ds.count(2)
    if hi:
        if t==1:return True
        return m%2==1 and l2==0
    if t==1:
        return r>=2 and (l2>0 or l1%2==0)
    return r%2==1 or l1>0

def criterion2(m,k):
    j=2**k
    return m>=3*j and m%(2*j)==j

def A(m,g,mod):
    return (-1)**(m-g)*sum(comb(m,x)*comb(m,m-g-x)*Z(x,g,mod)*Z(m-g-x,g,mod) for x in range(1,m-g))%mod

def main():
    n=0
    for p,kmax,lim in [(2,5,220),(3,4,300)]:
        for k in range(1,kmax+1):
            for m in range(1,lim):
                b=brute(m,p,k)
                q=criterion2(m,k) if p==2 else criterion3(m,k)
                assert bool(b)==q,(p,k,m,b,q)
                if p==3:assert b==compressed(m,p,k)
                n+=1
    rng=random.Random(93)
    for p in (5,7,11,13,17,19):
        for _ in range(40):
            k=rng.randrange(1,3);m=rng.randrange(1,600)
            assert brute(m,p,k)==compressed(m,p,k),(p,k,m)
            n+=1
    for p in (2,3,5,7,11,13,17,19):
        for k in (1,2):
            for t in (0,1,2):
                m=p**k*(1+p+p*(p-1)*t)
                if p>2:assert compressed(m,p,k)==1
                else:assert criterion2(m,k)
                n+=1
    v=0
    for k in range(1,6):
        j=2**k
        for r in range(2,j+2):
            a=A(j+r,j,256)
            want=4 if r==j else 2 if r==j+1 or r&(r-1)==0 else 1
            assert vp(a,2)==want,(j,r,a,want)
            v+=1
        if k>=2:
            for r in range(1,j):
                assert vp(A(2*j+r,j,256),2)==2,(j,r)
                v+=1
    for k in range(1,5):
        j=3**k
        for s in range(1,k+1):
            assert vp(A(j+3**s,j,81),3)==2
            v+=1
        for x in range(1,32):
            assert (-1)**(x+j)*Z(x,j,9)%9==(3*x-2)%9
            v+=1
        for r in range(2,j):
            m=j+r
            assert A(m,j,9)==(4+3*r)*(comb(2*m,r)-2*comb(m,r))%9
            v+=1
    print('PASS',n,'digit criterion/automaton tests,',v,'valuation and mod-9 tests')

if __name__=='__main__':main()

#!/usr/bin/env python3
"""Exact long-top attachment quotient and coefficient-majorant diagnostics."""
from fractions import Fraction as F
from itertools import product
from math import comb, factorial, prod
from RectCore16 import rising, mul, ev, quot, bern, unscaled, direct_carry, constant_carry, verify_words

def add(p,q,c=1):
    p=p+[0]*max(0,len(q)-len(p))
    for i,a in enumerate(q):p[i]+=c*a
    return p

def linprod(S):
    p=[1]
    for i in S:p=mul(p,[i,1])
    return p

def longquot(r,b,s):
    """Integer numerator for R_h=Omega_two_chains/Omega_chain_r."""
    h=b+s-1;D=factorial(h)*rising(r+1,h);p=[rising(r+1,h)*a for a in linprod(range(h))]
    for l in range(1,h+1):
        neg=linprod(-i for i in range(1,l+1))
        for m in range(max(0,b-l),min(b-1,h-l)+1):
            n=h-l-m
            c=(-1)**(l+b-1-m)*comb(l-1,b-1-m)*comb(l+m-1,m)*rising(r+1+l,h-l)*(factorial(h)//factorial(n))
            p=add(p,mul(neg,linprod(range(n))),c)
    return p,D

def divlin(p,k):
    q=[0]*(len(p)-1);q[-1]=p[-1]
    for i in range(len(q)-2,-1,-1):q[i]=p[i+1]-k*q[i+1]
    assert p[0]==k*q[0];return q

def literal_two_chain(r,b,s,t):
    h=b+s-1
    # A minimum q; B can have at most b-1 entries smaller than q.
    v=0
    for q in range(1,t+1):
        A=comb(t-q+r-1,r-1);z=q-1
        for k in range(b):
            prefix=1 if k==0 else comb(z+k-1,k) if z else 0
            v+=A*prefix*comb(t-z+h-k-1,h-k)
    return v

def check_formula():
    n=0;divs=0
    for b,s,r in product(range(2,10),range(1,10),range(1,20)):
        h=b+s-1;p,D=longquot(r,b,s);q,E=quot(r,b,s)
        for t in (1,2,3,7):
            a=literal_two_chain(r,b,s,t)
            assert a*D==comb(t+r-1,r)*ev(p,t),(r,b,s,t)
            assert a*E==comb(t+h-1,h)*ev(q,t),(r,b,s,t)
            n+=1
        if r>=h:
            for k in range(h,r):q=divlin(q,k)
            assert len(q)==h+1
            assert all(x*D*factorial(r)==y*E*factorial(h) for x,y in zip(q,p)),(r,b,s)
            divs+=1
    print('independent two-chain evaluations',n,'monic divisions',divs,flush=True)

def abs_transform_term(l,n,m,K):
    p=[1]
    for i in range(1,l+1):p=mul(p,[i,K+i])
    for i in range(n):p=mul(p,[i,K-i])
    for _ in range(m):p=mul(p,[1,1])
    return [F(a,factorial(n)) for a in p]

def check_majorants():
    ncheck=0;coeffs=0
    for h in range(2,31):
        K=16*h*h;c=F(K+h,K-h)
        V=[F(a,factorial(h)) for a in bern(linprod(range(h)),K)]
        for l in range(1,h+1):
            for n in range(0,h-l+1):
                m=h-l-n;P=abs_transform_term(l,n,m,K)
                bound=(c*h)**l*(3 if n==0 else 1)
                assert all(P[j]<=bound*V[j] for j in range(1,h+1)),(h,l,n)
                ncheck+=1;coeffs+=h
    print('term majorant cases',ncheck,'positive-degree comparisons',coeffs,flush=True)

def check_tail():
    n=0;coords=0
    for h in range(2,31):
        for K in (16*h*h,16*h*h+1,32*h*h):
            r=K+1
            for b in sorted({2,max(2,h//3),max(2,h//2),max(2,h-1),h}):
                s=h-b+1;p,D=longquot(r,b,s);v=bern(p,K);V=bern(linprod(range(h)),K)
                assert v[0]>0
                assert all(2*factorial(h)*v[j]>=D*V[j] for j in range(1,h+1)),(r,b,s)
                if s==1:
                    assert p[1]>=h*p[0]
                    assert all(v[j]>=D*((h-1)*K+1) for j in range(2,h+1))
                else:
                    assert all(r*v[j]>=2*D*h*(K-1) for j in range(1,h+1))
                n+=1;coords+=h
    print('long-top threshold cases',n,'endpoint margins',coords,flush=True)

def exact_words():
    N=0;wordcount=0
    for h in range(2,9):
        K=16*h*h;r=K+1
        for b in range(2,h+1):
            s=h-b+1;p,D=longquot(r,b,s)
            # Original quotient after factoring the full rectangle and the extra long chain.
            from RectCore16 import macden
            scale=F(factorial(r+b*s)*factorial(h),macden(b,s)*factorial(r)*D)
            p=[scale*a for a in p];assert all(a.denominator==1 for a in p)
            p=list(map(int,p))
            W=constant_carry(p,K) if s==1 else direct_carry(p,K)
            assert W is not None
            N+=1;wordcount+=len(W)
    print('unscaled long-top certificates',N,'compressed words',wordcount,flush=True)

if __name__=='__main__':
    check_formula();check_majorants();check_tail();exact_words()

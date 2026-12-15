#!/usr/bin/env python3
"""Exact pointwise product-budget constructions and odd closed-box certificate."""
from itertools import combinations_with_replacement
from math import isqrt, prod

def three_products(t):
    if not t:return []
    q=isqrt(t);p,r=divmod(t,q);out=[(p,q)]
    if r:
        q=isqrt(r);p,r=divmod(r,q);out.append((p,q))
        if r:out.append((r,1))
    return out

def nearest(t):
    n=isqrt(t);s=t-n*n
    j=(2*s+n)//(2*n)
    return n,j,s-j*n

def pointwise(t):
    if not t:return []
    n,j,e=nearest(t)
    if e>=0:return [(n,n+j)]+three_products(e)
    d=-e;i=isqrt(d)
    while i*(i+j)<d:i+=1
    while i and (i-1)*(i-1+j)>=d:i-=1
    p,q=n-i,n+j+i
    r=i*(i+j)-d
    return [(p,q)]+([(r,1)] if r else [])

def budget(w):
    return max(sum(p for p,q in w),sum(q for p,q in w))

def odd_closed_box():
    total=0
    for A in range(3,13):
        L=A-1
        if A>3:assert 2*(A-2)>L and (2*(A-2))**5>L**6
        for k in range(5):
            for w in combinations_with_replacement(range(2,A-1),k):
                P,Q=prod(w),prod(A-a for a in w)
                for e in range(k+2):
                    f=k+1-e
                    if P>L**e or Q>L**f:continue
                    t=P*(-1)**(e+1)%A
                    if t:
                        assert P*L>=t*L**e and Q*L>=(A-t)*L**f,(A,k,w,e)
                        total+=1
    return total

def exact_budget_table(K):
    B=[[1]*(K+1) for _ in range(K+1)]
    minima=[None]*(K*K+1);minima[0]=0
    for a in range(1,K+1):
        for b in range(1,a+1):
            bits=B[a-1][b]|B[a][b-1]
            for p in range(1,a+1):
                for q in range(1,b+1):
                    bits |= B[a-p][b-q] << (p*q)
            B[a][b]=B[b][a]=bits
        new=B[a][a] & ~B[a-1][a-1]
        while new:
            bit=new & -new;t=bit.bit_length()-1
            minima[t]=a;new-=bit
    return minima

def check(K=60, max_t=1_000_000):
    print('odd closed-box residue dominance:',odd_closed_box())
    for t in range(1,max_t+1):
        n,j,e=nearest(t);d=abs(e);w=pointwise(t);k=budget(w)
        assert 0<=j<=2 and 2*d<=n
        assert all(p>0 and q>0 for p,q in w) and sum(p*q for p,q in w)==t
        if e<0:assert k<=n+isqrt(d)+4
        else:assert k<=n+isqrt(d)+2*isqrt(isqrt(d))+6
    M=exact_budget_table(K);tested=0
    for t,k in enumerate(M):
        if t==0 or k is None:continue
        n,j,e=nearest(t);d=abs(e);r=k-n
        assert d<=(r+13)**2 and k<=budget(pointwise(t)),(t,k)
        tested+=1
    print('pointwise constructors:',max_t,'exact independent minima:',tested)
    print('PASS product-budget pointwise estimates')
if __name__=='__main__':check()

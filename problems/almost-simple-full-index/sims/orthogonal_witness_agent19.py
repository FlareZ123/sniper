#!/usr/bin/env python3
"""Arithmetic diagnostics for nontriality type-D witness numbers.
No finite-group conjugacy enumeration. The test compares the signed-partition
criterion to independent dynamic programming and verifies bounded partitions.
"""
from math import gcd,isqrt
from itertools import product
import random


def prime_factors(n):
    p=2;out=[]
    while p*p<=n:
        if n%p==0:
            out.append(p)
            while n%p==0:n//=p
        p+=1 if p==2 else 2
    if n>1:out.append(n)
    return out

def order_mod(x,p):
    assert x%p
    t=p-1
    for z in prime_factors(t):
        while t%z==0 and pow(x,t//z,p)==1:t//=z
    return t

def orders(x,m):return {order_mod(x,p) for p in prime_factors(m) if x%p}

def indices(K,N):return [j for j in range(N.bit_length()) if 1<<(j+1) not in K]

def F(K,N,sign):
    J=indices(K,N)
    if 1 not in K:return sign==1 or bool(J)
    if not J:return False
    k=J[0];b=1<<k
    return N%b==0 and ((N//b%2==0)==(sign==1) or len(J)>1)

def U(K,N):
    J=indices(K,N)
    return 1 not in K or bool(J) and N%(1<<J[0])==0

def allowed(K,a,s):
    return all(a%h!=0 if s==1 else not (h%2==0 and a%h==h//2) for h in K)

def dp(K,N):
    # Independent exhaustive dynamic programming over all signed part lengths.
    can=[[False,False] for _ in range(N+1)];can[0][0]=True
    for a in range(1,N+1):
        for s in [1,-1]:
            if not allowed(K,a,s):continue
            j=int(s==-1)
            for i in range(a,N+1):
                for e in [0,1]:can[i][e]|=can[i-a][e^j]
    return can

def bounded(K,N,sign=None):
    if sign is None:
        if not U(K,N):return None
        sign=1 if F(K,N,1) else -1
    if not F(K,N,sign):return None
    J=indices(K,N);Z=1
    for p in set(p for h in K for p in prime_factors(h) if p!=2):Z*=p
    reserved=[]
    if 1 not in K:
        a0=1;s0=1
        if sign==-1:reserved=[(1<<J[0],-1)]
    else:
        a0=1<<J[0];s0=-1
        if ((N//a0%2==0)!=(sign==1)):reserved=[(1<<J[1],-1)]
    R=N-sum(a for a,s in reserved)
    parts=list(reserved)
    if R:
        assert R%a0==0
        b=1+2*Z*((R//a0-1)//(2*Z));t=R//a0-b
        assert 0<=t<2*Z
        parts += [(a0*b,s0)]+[(a0,s0)]*t
    assert sum(a for a,s in parts)==N
    assert (-1)**sum(s==-1 for a,s in parts)==sign
    assert len(parts)<=2*Z+1
    assert all(allowed(K,a,s) for a,s in parts)
    return parts

def exhaustive():
    # All order sets through 12, including impossible prime combinations: the
    # arithmetic lemma makes no realizability assumption on K.
    ncases=constructions=0
    for mask in range(1<<12):
        K={j+1 for j in range(12) if mask>>j&1};N=80;can=dp(K,N)
        for n in range(1,N+1):
            for s,e in [(1,0),(-1,1)]:
                assert F(K,n,s)==can[n][e],(K,n,s,can[n])
                p=bounded(K,n,s)
                assert (p is not None)==can[n][e]
                constructions+=int(p is not None)
            assert U(K,n)==any(can[n])
            ncases+=1
    return ncases,constructions

def realized():
    rng=random.Random(20261204);ps=[p for p in range(3,300,2) if prime_factors(p)==[p]]
    count=0;constructions=0
    for _ in range(10000):
        Q=rng.choice([3,5,7,9,11,13,17,19,23,41,97,125]);m=1
        for p in rng.sample(ps,rng.randint(1,6)):m*=p**rng.randint(1,2)
        P=prime_factors(m);K={order_mod(pow(Q,m,p),p) for p in P if Q%p};N=rng.randint(1,300)
        for s in [1,-1,None]:
            parts=bounded(K,N,s)
            if parts is not None:
                for a,z in parts:
                    assert all((pow(Q,m*a,p)-z)%p for p in P)
                constructions+=1
        count+=1
    return count,constructions

def phi(n):
    t=n
    for p in prime_factors(n):t=t//p*(p-1)
    return t

def small_totients():
    rows=[(3,27,12,6),(3,125,30,36),(3,343,108,42),(3,729,72,288),(5,243,110,60),(5,3125,700,1040),(7,2187,1092,546),(11,177147,84700,43560)]
    for m,x,a,b in rows:
        assert phi((x-1)//gcd(4,x-1))==a
        assert phi((x+1)//gcd(4,x+1))==b
    return len(rows)

def examples():
    Q=13
    for m,K0 in [(21,{1,2}),(105,{1,2,4}),(35,{2,4})]:
        P=prime_factors(m)
        K={order_mod(pow(Q,m,p),p) for p in P}
        Kq={order_mod(pow(Q,2*m,p),p) for p in P}
        assert K==K0
        if m==21:
            assert not F(K,5,1) and U(K,4) and F(Kq,5,1)
        if m==105:
            assert not F(K,5,1) and not F(Kq,5,1) and not F(K,5,-1)
        if m==35:
            assert F(K,5,1) and not F(Kq,5,1)
    assert not F({1,2,4},4,1) and F({1,2,4},4,-1)
    return 4

if __name__=='__main__':
    print('exhaustive signed rank/order-set DP:',exhaustive())
    print('realized prime products, bounded partitions:',realized())
    print('small totient rows:',small_totients(),'examples:',examples())
    print('PASS: arithmetic diagnostics only, no group enumeration')

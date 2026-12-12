#!/usr/bin/env python3
"""Exact sufficient inequalities for all orders n >= 295.
No external libraries. Every reported successful test is integer/rational exact.
"""
from fractions import Fraction as F
from math import comb
from functools import lru_cache

def failure(d,p): return 2*(1-p)**d-(1-2*p)**d
def dense_coeff(L,p): return 2*p+(1-2*p)*failure(L+1,p)
def affine(b,n0,c,m):
    assert b*m < 3 and b*(c+m*n0)<=3*(n0-1), (b,n0,c,m)

def small_bounds():
    affine(5,66,2,dense_coeff(8,F(37,200)))
    affine(5,66,F(8+4,2),F(1,2))
    affine(6,161,2,dense_coeff(11,F(32,200)))
    D=16;p=F(1,12);f=2*p+(1-2*p)/4
    assert (1-p)**D<=F(1,4) and p<=F(1,2)
    affine(6,161,F(2,3)*(2*D-1)+5,F(1,3))
    affine(6,161,(1-f)*(11+D-2)+4,f)
    for b,n0,L,i,D,k in [(7,103,15,29,26,36),(8,166,18,28,41,58),(9,145,23,22,24,32),(10,191,26,21,30,40)]:
        q=(b-3)//2;p=F(1,k);eps=F(1,2**q);f=2*p+(1-2*p)*eps
        assert (1-p)**(D+1-q)<=F(1,2)
        affine(b,n0,2,dense_coeff(L,F(i,200)))
        affine(b,n0,L+D-q+4,0)
        affine(b,n0,(1-f)*L+3,f)
    print('small b thresholds verified: 5:66, 6:161, 7:103, 8:166, 9:145, 10:191',flush=True)

@lru_cache(maxsize=200000)
def choose(n,k):return comb(n,k) if 0<=k<=n else 0

@lru_cache(None)
def steps(N,t):
    if t<1:return N
    dp=[0]*(N+1)
    if N>=1:dp[1]=1
    for x in range(2,N+1):
        u=min(t,x//2);X=choose(x,u);lo,hi=u,x
        while lo<hi:
            mid=(lo+hi)//2
            if 2*N*choose(mid,u)>=X:hi=mid
            else:lo=mid+1
        dp[x]=max(dp[x-1],1+dp[x-lo])
    return dp[N]

def cap(N):
    for b in range(3,3*(N.bit_length()+1)+5):
        R=steps(N,(b-1)//2);B=steps(N,(b-R-1)//2)
        if R+B<b:return b-1
    raise AssertionError(N)

def expected_ge(N,x,t,d,g):
    C=choose(x,t);D=choose(x,2*t)
    u=2*choose(d,t)*D-choose(d,2*t)*C;den=C*D
    if x==2*t:return (N-x)*u>=g*den
    C1=choose(x-1,t);D1=choose(x-1,2*t);d1=min(d,x-1)
    u1=2*choose(d1,t)*D1-choose(d1,2*t)*C1;den1=C1*D1
    return (N-x)*u*den1+(x-2*t)*u1*den>=g*den*den1

@lru_cache(None)
def steps2(N,b,other):
    if b-other<=2:return N
    dp=[0]*(N+1)
    if N>=1:dp[1]=1
    for x in range(2,N+1):
        dmax=1
        for t in range(1,min(x//2,(b-other-1)//2)+1):
            g=b-other-2*t;lo,hi=max(t,dmax),x
            while lo<hi:
                d=(lo+hi)//2
                if expected_ge(N,x,t,d,g):hi=d
                else:lo=d+1
            dmax=max(dmax,lo)
        dp[x]=max(dp[x-1],1+dp[x-dmax])
    return dp[N]

@lru_cache(maxsize=200000)
def fail(M,q,k):
    r=k//2;s=k-r
    return choose(M-r,q)+choose(M-s,q)-choose(M-k,q),choose(M,q)

def good(n,b,M,q,k,exc):
    f,g=fail(M,q,k);A=3*(n-1)//b
    return (k+exc)*g+(n-k)*f < (A+1)*g

def dense(n,b,d):
    A=3*(n-1)//b
    return any(good(n,b,n-1,d,k,2) for k in range(2,min(n-1,A-2)+1))

def low(n,b,d,q):
    A=3*(n-1)//b
    return any(good(n,b,d,q,k,3) for k in range(2,min(d,A-3)+1))

def paircase(n,b):
    q=(b-3)//2;lo,hi=q,n-1
    if not dense(n,b,hi):return False
    while lo<hi:
        m=(lo+hi)//2
        if dense(n,b,m):hi=m
        else:lo=m+1
    return all(low(n,b,d,q) for d in range(q,lo))

def finite(first=295,last=622):
    for N in range((first+15)//16*16,(last+15)//16*16+1,16):
        B=cap(N);checks=0
        for b in range(11,B+1):
            R=steps2(N,b,0);S=steps2(N,b,R)
            for n in range(max(first,N-15),min(last,N)+1):
                if 2*b>n+2:continue
                if R+S<b or R+S<=3*(n-1)//b:continue
                assert paircase(n,b),(n,b)
                checks+=1
        print('finite block',N,'cap',B,'pair checks',checks,flush=True)

def medium():
    rows=[(11,200,30,100,21),(12,264,34,100,19),(13,231,38,100,18),(14,281,42,100,16),(15,289,47,99,15),(16,337,51,99,14),(17,351,55,89,14),(18,401,59,91,13),(19,420,64,84,12),(20,473,68,84,12),(21,488,72,77,11),(22,547,77,78,11),(23,566,81,74,10),(24,623,86,73,10),(25,641,91,69,10),(26,700,95,69,9),(27,712,99,65,9),(28,778,104,66,9),(29,797,109,62,8),(30,858,113,63,8),(31,877,118,59,8),(32,954,124,60,8)]
    thresholds={}
    for b,n0,D,i,j in rows:
        p=F(i,200);f=failure((b-3)//2,p)
        affine(b,n0,2*p*D*(1-f)+3,f)
        affine(b,n0,2,dense_coeff(D,F(j,200)))
        thresholds[b]=n0
    for lower,upper,claimed in [(623,800,24),(801,1024,25),(1025,2048,27),(2049,4096,30),(4097,8192,32)]:
        assert cap(upper)<=claimed and all(thresholds[b]<=lower for b in range(11,claimed+1))
        print('medium block',lower,upper,'cap',claimed,flush=True)
    # b=11..14 all affine bounds hold for n>=8192; b>=15 analytic.
    print('all affine inequalities and medium blocks verified',flush=True)

if __name__=='__main__':
    small_bounds();medium();finite()
    print('PASS: all n>=295 covered, with analytic large-n estimate in manuscript',flush=True)

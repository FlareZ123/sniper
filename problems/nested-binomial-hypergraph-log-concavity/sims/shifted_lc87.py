#!/usr/bin/env python3
"""Exact finite residual for shifted normalized log-concavity. No floats."""
from fractions import Fraction as Q
from math import comb, factorial, prod
from functools import lru_cache

def cutoff(t):
    if t == 4:
        return 1024
    k = t
    while t*k**(t-4)*t*t < 384*(t+1)**2*factorial(t):
        k += 1
    return k

def direct(t,d,k):
    E=t*(d-1); W=t*d+1
    if (k+1+t)**d < W*(k+1)**d:
        return False
    x=(k+t)**d; y=W*k**d; a=k*(k+t+1)
    return (a+t)**d*(x-y)**2*k*(E-k)>=a**d*x*x*(k+1)*(E-k+1)

@lru_cache(None)
def s_for(t,c):
    lo,hi=0,c
    while lo<hi:
        m=(lo+hi)//2
        if comb(t+m,t)>=c: hi=m
        else: lo=m+1
    return lo

def corr(t,c,E,k,s,parity):
    lo=max(0,k-(E-t-s)); hi=min(t,k-s)
    lo+=(parity-lo)%2; hi-=(hi-parity)%2
    if lo>hi: return Q(0)
    p=min(prod(range(k+1,k+t-j+1))*prod(range(E-k+1,E-k+j+1))
          for j in range(lo,hi+1,2))
    return Q(c*factorial(t),p)

def delta(t,k):
    return max(Q(t,2*(k+t)*(k+1))*max(Q(4*(t+1),(t+2)**2),Q(1,k+1)),
               Q(2*t,(k+t)*(k+2)**2))

def central(t,d,k):
    c=d-1; E=t*c; s=s_for(t,c)
    r=corr(t,c,E,k,s,0)
    if r>=1: return False
    u=corr(t,c,E,k-1,s,1); v=corr(t,c,E,k+1,s,1)
    return (1-r)**2 >= (1-delta(t,k))*(1+u)*(1+v)

def direct_cut(t,k,lo,hi):
    a,b=lo,min(hi,lo+1)
    while b<hi and not direct(t,b,k):
        a=b+1
        b=min(hi,max(b+1,2*b))
    if not direct(t,b,k): return hi+1
    while a<b:
        m=(a+b)//2
        if direct(t,m,k): b=m
        else: a=m+1
    return a

def residual(t):
    failures=[]; count=0; coarse=0
    K=cutoff(t)
    for k in range(2,K):
        lo=max(3,(2*k+t-1)//t+1)
        hi=comb(t+k-1,t)
        if lo>hi: continue
        cap=min(hi,max(lo,4,(32*(k+1)**2+t-1)//t,(4*(k+t+1)+t-1)//t))
        D=direct_cut(t,k,lo,cap)
        assert lo<=D<=hi+1 and (D<=cap or cap==hi)
        assert D==hi+1 or direct(t,D,k)
        B=Q(prod(range(k,k+t//2))**2,factorial(t))
        C=(delta(t,k)*B)//4
        start=min(D,max(lo,C+2))
        coarse+=start-lo
        for d in range(start,D):
            count+=1
            if not central(t,d,k): failures.append((d,k))
    return K,coarse,count,failures

def check_actual(t,failures):
    if not failures: return 0
    targets={}
    for d,k in failures: targets.setdefault(d,[]).append(k)
    h=[1]; tested=0
    for d in range(2,max(targets)+1):
        c=d-1; E=t*c
        nxt=[0]*(E+1)
        b=[comb(t,j)*(-1 if j%2 else 1) for j in range(t+1)]
        for i,v in enumerate(h):
            if not v: continue
            for j in range(t+1):
                K=comb(i+t,t-j)*comb(E-i,j)-c*b[j]
                assert K>=0
                nxt[i+j]+=v*K
        h=[]
        for x in nxt:
            q,r=divmod(x,d)
            assert r==0
            h.append(q)
        for k in targets.get(d,[]):
            assert h[k]**2*k*(E-k)>=h[k-1]*h[k+1]*(k+1)*(E-k+1),(t,d,k)
            tested+=1
    return tested

if __name__=='__main__':
    import sys,time
    assert 18**17>=384*19**2*factorial(18)
    assert 18*comb(23,5)>=128*8**2*7**2
    assert comb(23,5)>=28*8**2
    assert comb(21,3)>=8*6**2
    assert comb(18,9)>=32*20**2
    assert 35*1024**9>=8*37**12*factorial(12)
    for d,ks in [(3,range(2,4)),(4,range(2,6))]:
        for k in ks: assert direct(18,d,k)
    for t in (map(int,sys.argv[1:]) if len(sys.argv)>1 else range(4,18,2)):
        start=time.monotonic()
        K,coarse,n,failures=residual(t)
        print(t,'K=',K,'coarse=',coarse,'exact central tests=',n,
              'actual=',len(failures),'last=',max(failures,default=None),
              'elapsed=',round(time.monotonic()-start,2),flush=True)
        print('actual checked:',check_actual(t,failures),
              'elapsed=',round(time.monotonic()-start,2),flush=True)

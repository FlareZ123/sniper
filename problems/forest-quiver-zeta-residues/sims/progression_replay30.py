#!/usr/bin/env python3
"""Exact replay of progression30.cpp norm hits; Python standard library only."""
from functools import lru_cache
from math import gcd
from pathlib import Path
import sys
M=1089
@lru_cache(None)
def divisors(n):
    return tuple(d for d in range(1,n+1) if n%d==0)
@lru_cache(None)
def cyclo2(n):
    x=(1<<n)-1
    for d in divisors(n)[:-1]:
        x,r=divmod(x,cyclo2(d)); assert r==0
    return x
@lru_cache(None)
def cyclopoly(n):
    a=[-1]+[0]*(n-1)+[1]
    for d in divisors(n)[:-1]:
        b=cyclopoly(d); q=[0]*(len(a)-len(b)+1)
        for i in range(len(q)-1,-1,-1):
            q[i]=a[i+len(b)-1]
            for j,c in enumerate(b): a[i+j]-=q[i]*c
        assert not any(a); a=q
    return tuple(a)
@lru_cache(None)
def data(A):
    K=3630+A; h=gcd(M,K); t=K//h; v=M//h; hc=h; hs=1
    for p in (3,11):
        if t%p==0:
            while hc%p==0: hc//=p; hs*=p
    N=cyclo2(t)
    while (g:=gcd(N,K))>1: N//=g
    a=pow(2,pow(v,-1,t),N); c=pow(a,pow(hc,-1,t),N)
    assert pow(a,v,N)==2 and pow(c,hc,N)==a and pow(a,t,N)==1
    return K,h,t,hs,hc,N,a,c,cyclopoly(hc)

def residue(A,w,S):
    K,h,t,hs,hc,N,a,c,poly=data(A)
    def monomial(e):
        q,r=divmod(e%K,h); return pow(a,q,N),r
    def shift(v,e):
        z,r=monomial(e); result=[0]*h
        for i,x in enumerate(v):
            j=i+r; result[j%h]=(z*x*(a if j>=h else 1))%N
        return result
    def binom(v,e): return [(x-y)%N for x,y in zip(v,shift(v,e))]
    p=[1]+[0]*(h-1); q=p[:]
    p=binom(p,-A-M-w)
    q=shift(binom(q,-A),-M-w)
    for s in S:
        p=binom(p,-s-w); q=binom(q,M-s)
    # X^(hs*k+r)=c^k X^r Z^k.  Reduce each class mod Phi_hc(Z).
    v=[(x-y)%N for x,y in zip(p,q)]
    for r in range(hs):
        b=[v[hs*k+r]*pow(c,k,N)%N for k in range(hc)]
        for i in range(hc-1,len(poly)-2,-1):
            z=b[i]
            for j,d in enumerate(poly): b[i-len(poly)+1+j]=(b[i-len(poly)+1+j]-z*d)%N
        if any(b): return False
    return True

def expected(A):
    raw=admissible=0
    for d in range(1,(A-2)//4+1):
        if A>363 and 242%d: continue
        for a in range(1,d+1):
            if A>242 and (121-a)%d: continue
            L=(A-1-a)//d+1
            for j in range(5,L+1):
                raw+=j-4
                i_max=j-5
                for p in ((121,) if 242<A<363 else (121,363) if A>363 else ()):
                    assert (p-a)%d==0
                    idx=(p-a)//d+1
                    if j<idx: i_max=-1; break
                    i_max=min(i_max,idx-1)
                admissible+=max(0,i_max+1)
    w=120 if A<=241 else 119
    return w*raw,w*admissible

def main(files):
    done={}; hits={}; residual=[]
    for f in files:
        for line in Path(f).read_text().splitlines():
            typ,*vals=line.split(); vals=list(map(int,vals))
            if typ=='D':
                A,n,k=vals; assert A not in done; done[A]=n,k
            elif typ=='H':
                A,w,a,b,d=vals; key=tuple(vals); assert key not in hits; hits[key]=True
            else: raise ValueError(line)
    allowed=set(range(43,485))-{99,121,363}
    assert set(done)<=allowed
    assert all(A in done for A,*_ in hits)
    nraw=nactual=0
    from collections import Counter
    hc=Counter(A for A,*_ in hits)
    for A,(n,k) in done.items():
        raw,actual=expected(A); assert raw==n and k==hc[A],(A,n,k,raw,hc[A])
        nraw+=raw; nactual+=actual
    for A,w,a,b,d in hits:
        S=range(a,b+1,d)
        assert len(S)>=5 and 1<=a<=b<A and (A<=242 or 121 in S) and (A<=363 or 363 in S)
        assert 1<=w<=119 or (w==121 and A<=241)
        if residue(A,w,S): residual.append((A,w,a,b,d))
    print('masses',len(done),'of',len(allowed),'missing',sorted(allowed-set(done)))
    print('raw',nraw,'admissible',nactual,'norm hits',len(hits),'ring hits',len(residual))
    for x in residual: print('RING',*x)
    assert set(done)==allowed and not residual
if __name__=='__main__': main(sys.argv[1:])

#!/usr/bin/env python3
"""Exact stable-symmetric-function certificate for coordinatewise Stirling transform.
Run python3 stirling_e_certificate_agent65.py 1 21 (standard library).
"""
from functools import lru_cache
from collections import Counter
from math import comb
import sys,time

@lru_cache(None)
def parts(n,m=None):
    if n==0:return ((),)
    return tuple((k,)+p for k in range(min(n,n if m is None else m),0,-1)
                 for p in parts(n-k,k))

@lru_cache(None)
def conj(a):
    return tuple(sum(x>=i for x in a) for i in range(1,a[0]+1)) if a else ()

@lru_cache(None)
def stir(n,k):
    return int(n==k==0) if n==0 or k==0 else stir(n-1,k-1)+k*stir(n-1,k)

@lru_cache(None)
def c(a,b):
    # Number of binary matrices with fixed ordered row/column sums.
    if not b:return int(not a)
    if not a or b[0]>len(a) or a[0]>len(b):return 0
    if len(a)>len(b) or (len(a)==len(b) and a>b):return c(b,a)
    if len(b)==1:return int(a==(1,)*b[0])
    bc=conj(b); s=t=0
    for i,x in enumerate(a):
        s+=x;t+=bc[i] if i<len(bc) else 0
        if s>t:return 0
    ar=tuple(Counter(a).items());out=0
    def go(i,k,res,w):
        nonlocal out
        if i==len(ar):
            if k==0:out+=w*c(tuple(sorted(res,reverse=True)),b[1:])
            return
        v,m=ar[i]
        for j in range(max(0,k-sum(z for _,z in ar[i+1:])),min(m,k)+1):
            go(i+1,k-j,res+[v]*(m-j)+([v-1]*j if v>1 else []),w*comb(m,j))
    go(0,b[0],[],1)
    return out

@lru_cache(None)
def tc(mu,nu):
    # Fixed monomial coefficient in T(m_mu), summing distinct permutations.
    if not nu:return int(not mu)
    if len(mu)!=len(nu) or mu[0]<nu[0] or mu[-1]<nu[-1]:return 0
    s=0; last=-1
    for i,m in enumerate(mu):
        if m<nu[0]:break
        if m==last:continue
        last=m;s+=stir(m,nu[0])*tc(mu[:i]+mu[i+1:],nu[1:])
    return s

@lru_cache(None)
def basis(n):
    ps=parts(n); aa=[]
    for mu in ps:
        b=conj(mu)
        col=[(j,c(nu,b)) for j,nu in enumerate(ps) if j>=len(aa) and c(nu,b)]
        assert col and col[0]==(len(aa),1)
        aa.append(col)
    return ps,tuple(aa)

def verify(n):
    t=time.time();ps=parts(n);_,A=basis(n);m=len(ps)
    groups={}
    for i,mu in enumerate(ps):groups.setdefault(len(mu),[]).append((i,mu))
    count=0
    At=[[] for _ in ps]
    for j,col in enumerate(A):
        for i,x in col:At[i].append((j,x))
    for d in range(1,n):
        qs,B=basis(d);S=[]
        for nu in qs:
            S.append([(i,tc(mu,nu)) for i,mu in groups.get(len(nu),[]) if tc(mu,nu)])
        C=[[0]*m for _ in qs]
        for k,row in enumerate(S):
            dest=C[k]
            for i,v in row:
                for j,x in At[i]:dest[j]+=v*x
        for k,col in enumerate(B):
            ck=C[k]
            if min(ck)<0:
                j=next(j for j,x in enumerate(ck) if x<0)
                raise AssertionError(('NEG',n,d,conj(ps[j]),conj(qs[k]),ck[j]))
            for j,x in col:
                if j==k:continue
                cj=C[j]
                for i,v in enumerate(ck):
                    if v:cj[i]-=x*v
            count+=len(ck)
        if d%5==0:print('  d',d,'count',count,'t',round(time.time()-t,1),flush=True)
    assert count==m*sum(len(parts(d)) for d in range(1,n))
    print('PASS n',n,'p',m,'entries',count,'seconds',round(time.time()-t,2),flush=True)
    return count

if __name__=='__main__':
    lo=int(sys.argv[1]) if len(sys.argv)>1 else 1
    hi=int(sys.argv[2]) if len(sys.argv)>2 else lo
    assert 1<=lo<=hi
    total=sum(verify(n) for n in range(lo,hi+1))
    print('PASS total exact lower-degree elementary coefficients',total)

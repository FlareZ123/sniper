#!/usr/bin/env python3
"""Exact low-degree run-cluster formula, using independent path recurrences."""
from functools import lru_cache
from math import comb
from random import Random
from shifted_reflection_agent9 import total


def shape(ds):
    p=0
    s=0
    for i,d in enumerate(ds):
        if i%2==0:
            s|=((1<<d)-1)<<p
        p+=d
    return s>>1


@lru_cache(None)
def ordinary(lam,k,h,w):
    if k==0:
        return 1
    ans=0
    if len(lam)<h and w:
        ans+=ordinary(lam+(1,),k-1,h,w)
    for i,x in enumerate(lam):
        if x<w and (i==0 or lam[i-1]>x):
            ans+=ordinary(lam[:i]+(x+1,)+lam[i+1:],k-1,h,w)
    return ans


def log_egf(a):
    # F'=F (log F)'; use integral exponential coefficients.
    assert a[0]==1
    b=[0]
    for n in range(1,len(a)):
        b.append(a[n]-sum(comb(n-1,j-1)*b[j]*a[n-j] for j in range(1,n)))
    return tuple(b)


@lru_cache(None)
def logI(h,w,K):
    return log_egf([ordinary((),n,h,w) for n in range(K+1)])


def formula(ds,K):
    s=(len(ds)-1)//2
    I=logI(K,K,K)
    single=[logI(min(d,K),K,K) for d in ds]
    boundary=log_egf([total((1<<(ds[0]-1))-1,n) for n in range(K+1)])
    pairs=[logI(min(a,K),min(b,K),K) for a,b in zip(ds,ds[1:])]
    return tuple((s+1)*I[n]+sum(x[n]-I[n] for x in single)
                 +boundary[n]-single[0][n]
                 +sum(p[n]+I[n]-single[i][n]-single[i+1][n]
                      for i,p in enumerate(pairs))
                 for n in range(K+1))


def main():
    rng=Random(9122026)
    tests=0
    coefs=0
    for M in range(1,5):
        K=3*M-1
        profiles=[]
        for s in range(0,5):
            profiles.append((M,)*(2*s+1))
            for _ in range(8):
                profiles.append(tuple(rng.randrange(M,M+4) for _ in range(2*s+1)))
        for ds in profiles:
            actual=log_egf([total(shape(ds),n) for n in range(K+1)])
            pred=formula(ds,K)
            assert actual==pred,(ds,K,actual,pred)
            tests+=1
            coefs+=K
            total.cache_clear()
        print('M',M,'through',K,'PASS',len(profiles),flush=True)
    print('run cluster formula PASS',tests,'profiles',coefs,'nonconstant coefficients')

if __name__=='__main__':
    main()

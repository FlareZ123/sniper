#!/usr/bin/env python3
"""Exact diagnostics for the all-order run-cluster and boundary expansion."""
from functools import lru_cache
from math import comb
from random import Random
from shifted_run_clusters_agent9 import log_egf


@lru_cache(None)
def paths(s,k,L,birth=False):
    if k==0:
        return 1
    a=paths(s|1,k-1,L,birth) if birth and not s&1 else 0
    q=s & ~(s>>1) & ((1<<(L-1))-1)
    while q:
        x=q&-q
        q^=x
        a+=paths(s^x^(x<<1),k-1,L,birth)
    return a


def aug_word(ds,first):
    p=0
    s=0
    for i,d in enumerate(ds):
        if first^(i%2):
            s|=((1<<d)-1)<<p
        p+=d
    return s,p


@lru_cache(None)
def bulk(ds,first,K):
    # ds are the internal finite runs; pad both constant infinite tails.
    s,L=aug_word((K+1,)+ds+(K+1,),first)
    out=log_egf([paths(s,n,L) for n in range(K+1)])
    paths.cache_clear()
    return out


def add(*vectors):
    return tuple(map(sum,zip(*vectors)))


def neg(v):
    return tuple(-x for x in v)


@lru_cache(None)
def cluster(ds,first,K):
    assert ds
    ans=add(bulk(ds,first,K),neg(bulk(ds[1:],1-first,K)),neg(bulk(ds[:-1],first,K)))
    if len(ds)>1:
        ans=add(ans,bulk(ds[1:-1],1-first,K))
    return ans


def descent_count(bits):
    # At insertion of the last entry of rank r, an ascent requires
    # previous last rank <r; a descent requires old rank >=r.
    dp=[1]
    for b in bits:
        dp=[sum(dp[r:]) if b else sum(dp[:r]) for r in range(len(dp)+1)]
    return sum(dp)


def prefix_egfs(ds,K):
    s,L=aug_word(ds+(K+1,),1)
    f=log_egf([paths(s>>1,n,L-1,True) for n in range(K+1)])
    b=log_egf([paths(s,n,L) for n in range(K+1)])
    paths.cache_clear()
    return f,b


def cluster_checks():
    rng=Random(932012)
    cnt=0
    for m in range(1,6):
        for _ in range(24):
            ds=tuple(rng.randrange(1,5) for i in range(m))
            n=sum(ds)+1
            K=n+2
            c=cluster(ds,1,K)
            assert c==cluster(ds,0,K)==cluster(ds[::-1],1,K),(ds,c)
            bits=tuple(b for i,d in enumerate(ds) for b in [i%2]*d)
            assert not any(c[:n]) and c[n]==(-1)**m*descent_count(bits),(ds,c[n])
            cnt+=1
    print('all-order cluster orientation, reversal, and exact leading coefficient PASS',cnt,flush=True)


def boundary_checks():
    rng=Random(931012)
    cnt=0
    for s in range(4):
        for _ in range(8):
            ds=tuple(rng.randrange(1,5) for i in range(2*s+1))
            K=min(sum(ds)+2*ds[0]+1,12)
            F,B=prefix_egfs(ds,K)
            ex=add(F,neg(B))
            last=(0,)*(K+1)
            for j in range(len(ds)):
                x,y=prefix_egfs(ds[:j+1],K)
                now=add(x,neg(y))
                delta=add(now,neg(last))
                v=2*ds[0]+sum(ds[1:j+1])+(j==0)
                assert not any(delta[:min(v,K+1)]),(ds,j,delta,v)
                if v<=K:
                    assert (-1)**j*delta[v]>0,(ds,j,delta,v)
                    if j==0:
                        h=ds[0]
                        assert delta[v]==comb(2*h,h)//(h+1)
                last=now
                cnt+=1
            assert last==ex
            # all-order bulk formula for at-most-one-birth EGF
            I=bulk((),1,K)
            bcalc=tuple((s+1)*v for v in I)
            for i in range(len(ds)):
                for j in range(i+1,len(ds)+1):
                    if sum(ds[i:j])+1<=K:
                        bcalc=add(bcalc,cluster(ds[i:j],1,K))
            assert B==bcalc,(ds,K,B,bcalc)
    print('all-order boundary and finite-particle decomposition PASS',cnt,'prefixes',flush=True)


def event_formula(A,B):
    assert len(set(A))==len(A) and len(set(B))==len(B)
    if len(A)!=len(B):
        return 1,(len(A)-len(B))//2
    ea={tuple(sorted(e)) for e in zip(A,A[1:])}
    eb={tuple(sorted(e)) for e in zip(B,B[1:])}
    vals={}
    for d in set(A)^set(B):
        vals[d+1]=vals.get(d+1,0)-(int(d in A)-int(d in B))
    for a,b in ea^eb:
        n=a+b+1
        vals[n]=vals.get(n,0)+comb(n-1,a)*(int((a,b) in ea)-int((a,b) in eb))
    if A[0]!=B[0]:
        for h,sign in [(A[0],1),(B[0],-1)]:
            n=2*h+1
            vals[n]=vals.get(n,0)+sign*(comb(2*h,h)//(h+1))
    n=min(vals)
    return n,vals[n]


def first_event_checks():
    rng=Random(96112)
    cnt=0
    zero=0
    for _ in range(160):
        A=tuple(rng.sample(range(2,10),rng.choice((3,5))))
        B=tuple(rng.sample(range(2,10),len(A)))
        if A==B:
            continue
        n,c=event_formula(A,B)
        x,_=prefix_egfs(A,n)
        y,_=prefix_egfs(B,n)
        assert x[:n]==y[:n] and x[n]-y[n]==c,(A,B,n,c,x,y)
        cnt+=1
        zero+=c==0
    print('distinct-label first-event formula PASS',cnt,'resonant cancellations',zero,flush=True)

if __name__=='__main__':
    cluster_checks()
    boundary_checks()
    first_event_checks()

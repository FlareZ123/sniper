#!/usr/bin/env python3
"""Exact corroboration of the hook-cancellation and ratio-stability lemmas.

This is not a finite replacement for either analytic proof.
"""
from fractions import Fraction as Q
from itertools import permutations
from math import factorial, prod
from functools import lru_cache
import random

@lru_cache(None)
def partitions(n, cap=None, length=None):
    if n == 0:
        return ((),)
    if length == 0:
        return ()
    cap = min(n, n if cap is None else cap)
    return tuple((j,)+p for j in range(1, cap+1)
                 for p in partitions(n-j,j,None if length is None else length-1))

@lru_cache(None)
def hook(p):
    return prod(p[i]-j+sum(x>j for x in p[i+1:]) for i in range(len(p)) for j in range(p[i]))

@lru_cache(None)
def sytn(p):
    return factorial(sum(p))//hook(p)

@lru_cache(None)
def transition(a,m,p,q):
    p=p+(0,)*(m-len(p));q=q+(0,)*(m-len(q))
    ans=Q(0)
    for pi in permutations(range(m)):
        ns=[a+p[i]-q[j]-i+j for i,j in enumerate(pi)]
        if min(ns)<0:
            continue
        s=(-1)**sum(pi[i]>pi[j] for i in range(m) for j in range(i+1,m))
        ans+=Q(s,prod(factorial(n) for n in ns))
    base=Q(prod(factorial(j) for j in range(1,m)),prod(factorial(a+j) for j in range(m)))
    return ans/base

def check_transition():
    ct=0
    for a in range(3):
        for m in range(1,5):
            ps=[p for d in range(6) for p in partitions(d,length=m)]
            for p in ps:
                for q in ps:
                    v=transition(a,m,p,q)
                    d=a*m+sum(p)
                    rhs=Q(d**sum(q),hook(p)*sytn(q))
                    assert 0<=v<=rhs,(a,m,p,q,v,rhs)
                    ct+=1
    print('hook-tableau transition checks:',ct,flush=True)

def check_clusters():
    rng=random.Random(131201)
    ct=0
    nonzero=0
    for _ in range(2000):
        m=rng.randint(1,4);h=rng.randint(1,5)
        q=[()]+[rng.choice(partitions(rng.randint(1,5),length=m)) for _ in range(h)]+[()]
        a=[rng.randint(0,2) for _ in range(h+1)]
        v=prod(transition(x,m,p,n) for x,p,n in zip(a,q,q[1:]))
        rhs=prod(Q((x*m+sum(p))**sum(n),factorial(sum(n))) for x,p,n in zip(a,q,q[1:]))
        assert 0<=v<=rhs
        nonzero+=v>0
        ct+=1
    print('hook cancellation cluster checks:',ct,'positive:',nonzero,flush=True)

def check_ratios():
    rng=random.Random(1337)
    ct=0
    for K in range(2,31):
        for _ in range(20):
            B=Q(rng.randint(1,7),rng.randint(1,7))
            W=100*K*B*rng.randint(1,3)
            c=[Q(0),W]+[W*B**(s-1)*Q(rng.randint(-6,6),6) for s in range(2,K+1)]
            R=[Q(1)]
            for j in range(1,K+1):
                R.append(sum(s*c[s]*R[j-s] for s in range(1,j+1))/j)
            p=[Q(0)]+[j*R[j]/R[j-1] for j in range(1,K+1)]
            assert all(v>=W/2 for v in p[1:])
            for j in range(1,K):
                assert abs(p[j+1]-p[j])<8*B
                assert R[j]**2>R[j-1]*R[j+1]
                ct+=1
    print('signed logarithm coefficient LC centers:',ct,flush=True)

if __name__=='__main__':
    check_transition()
    check_clusters()
    check_ratios()

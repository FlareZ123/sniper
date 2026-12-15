#!/usr/bin/env python3
"""Exact small-order completion for the three-leaf expected-bonsai theorem.
Uses max-label deletion, not the antichain-integral proof for large orders.
"""
from functools import lru_cache
from math import factorial
from collections import defaultdict
import argparse

# A rooted tree is the sorted tuple of its rooted child trees. None is empty.
@lru_cache(None)
def path(n):
    assert n>=1
    return () if n==1 else (path(n-1),)

def stem(s, children):
    assert s>=1
    t=tuple(sorted(children))
    for _ in range(s-1): t=(t,)
    return t

@lru_cache(None)
def size(t):
    return 0 if t is None else 1+sum(size(c) for c in t)

@lru_cache(None)
def leaves(t):
    return 0 if t is None else (sum(leaves(c) for c in t) if t else 1)

@lru_cache(None)
def prunes(t):
    if t is None: return ()
    out=[(size(t),None)]
    for i,c in enumerate(t):
        for k,r in prunes(c):
            cc=list(t)
            if r is None: cc.pop(i)
            else: cc[i]=r
            out.append((k,tuple(sorted(cc))))
    assert len(out)==size(t)
    return tuple(out)

@lru_cache(None)
def expected_counts(t):
    """Integer vector n! E_m for m=0,...,n."""
    if t is None: return (0,)
    n=size(t); f=factorial(n-1); a=[0]*(n+1)
    for k,r in prunes(t):
        a[k]+=f
        scale=f//factorial(n-k)
        for m,v in enumerate(expected_counts(r)):
            a[m]+=scale*v
    assert sum(m*v for m,v in enumerate(a))==n*factorial(n)
    return tuple(a)

def trees3(n):
    # Exactly three leaves. All trees are a spider or a double fork.
    for s in range(1,n-2):
        for a in range(1,n-s-1):
            for b in range(a,n-s-a):
                c=n-s-a-b
                if c>=b:
                    yield stem(s,[path(a),path(b),path(c)])
    for s in range(1,n-3):
        for a in range(1,n-s-2):
            for q in range(1,n-s-a-1):
                k=n-s-a-q
                for b in range(1,k//2+1):
                    c=k-b
                    yield stem(s,[path(a),stem(q,[path(b),path(c)])])

# Independent exact antichain recurrence used to check the symbolic
# discrepancy formula and beta-integral expression on small orders.
@lru_cache(None)
def antichain(t):
    if t is None: return {(0,0):1}
    a={(0,0):1}
    for c in t:
        q=defaultdict(int)
        for (i,k),v in a.items():
            for (j,h),w in antichain(c).items(): q[i+j,k+h]+=v*w
        a=dict(q)
    a[1,size(t)]=a.get((1,size(t)),0)+1
    return a

def expected_beta(t):
    n=size(t); f=factorial(n); a=[0]*(n+1)
    def visit(v,d):
        N=size(v)
        for (b,k),c in antichain(v).items():
            if k==N: continue
            m=N-k
            a[m]+=c*factorial(b)*factorial(d+m-2)*(f//factorial(d+m+b-1))
        for c in v: visit(c,d+1)
    visit(t,1)
    return tuple(a)

def main():
    ap=argparse.ArgumentParser(); ap.add_argument('--max-order',type=int,default=20); ap.add_argument('--beta-order',type=int,default=13)
    args=ap.parse_args(); total=0; beta=0
    for n in range(4,args.max_order+1):
        ts=list(trees3(n)); assert len(ts)==len(set(ts)), ('duplicate tree',n)
        seen={}
        for t in ts:
            assert size(t)==n and leaves(t)==3
            a=expected_counts(t)
            assert a[n]==factorial(n-1)
            assert n*(n-1)*a[n-1]//factorial(n)==3+(n-1)*(len(t)==1)
            if a in seen: raise AssertionError(('collision',n,t,seen[a],a))
            seen[a]=t
            if n<=args.beta_order:
                assert expected_beta(t)==a, ('beta mismatch',n,t)
                beta+=1
        total+=len(ts)
        print('order',n,'three-leaf trees',len(ts),'cumulative',total,flush=True)
    print('CERTIFIED no three-leaf expected-count collisions through order',args.max_order,'trees',total,'beta checks',beta,flush=True)
if __name__=='__main__': main()

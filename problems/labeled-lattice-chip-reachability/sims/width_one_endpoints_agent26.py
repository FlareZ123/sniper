#!/usr/bin/env python3
"""Exact finite-population endpoints on either width-one strip."""
from collections import defaultdict

def capacity_suffix(n,b):
    p=[0]*(b+1)
    for t in range(b-1,-1,-1):
        p[t]=(n>>(t+1))+p[t+1]
    return p

def weighted(n,m,b):
    p=capacity_suffix(n,b)
    return min(m,p[0])+sum((1<<(t-1))*min(m>>t,p[t]) for t in range(1,b))

def least_true(pred,hi):
    assert pred(hi)
    lo=0
    while hi-lo>1:
        m=(lo+hi)//2
        if pred(m):hi=m
        else:lo=m
    return hi

def minimum(n,b):
    if weighted(n,n,b)<1<<b:return None
    return least_true(lambda m:weighted(n,m,b)>=1<<b,n)

def eventual_weight(m):
    return m+sum((m>>t)<<(t-1) for t in range(1,m.bit_length()))

def mu(b):
    return least_true(lambda m:eventual_weight(m)>=1<<b,1<<b)

def exact_saturation(b):
    m=mu(b)
    return 1<<m.bit_length()

def exhaustive_weight(n,m,b):
    f={m:0}
    for t in range(b):
        A=n>>t;q,r=divmod(A,2);g={}
        for l,v in f.items():
            for y in range(q+1):
                for z in range(r+1):
                    x=l-y-z
                    if 0<=y<=x<=q:
                        g[y]=max(g.get(y,-1),v+(x<<t))
        f=g
    return max(f.values())

def verify_weight(limit,max_b):
    count=0
    for n in range(1,limit+1):
        for m in range(n+1):
            for b in range(1,max_b+1):
                assert weighted(n,m,b)==exhaustive_weight(n,m,b),(n,m,b)
                count+=1
    return count

def verify_endpoints(limit):
    from finite_interval_agent26 import rank_edges
    count=0
    for n in range(1,limit+1):
        found=defaultdict(list)
        for r in range(1,n+1):
            sites,_=rank_edges(n,r)
            for d,a in sites:
                if a==1 and d>=2:found[d-1].append(r)
        for b in range(1,n):
            m=minimum(n,b)
            assert found.get(b,[])==([] if m is None else list(range(m,n))),(n,b,m)
            count+=1
    return count

def verify_saturation(limit):
    for b in range(1,limit+1):
        m=mu(b);n=exact_saturation(b)
        assert weighted(n,m,b)>=1<<b,(b,m,n)
        assert weighted(n-1,m,b)<1<<b,(b,m,n)
    return limit

if __name__=='__main__':
    print('weighted exhaustive checks',verify_weight(64,10),flush=True)
    print('marked-chip endpoint checks',verify_endpoints(32),flush=True)
    print('saturation threshold checks',verify_saturation(256),flush=True)
    print('PASS')

#!/usr/bin/env python3
"""Exact diagnostics for prefix-majorization, consecutive-A clusters and no-import trees.
The literal recursion keeps every high-bin height, not the product formula or urn tags.
"""
from collections import defaultdict
from functools import lru_cache
from itertools import product
from math import comb, factorial, isqrt, prod
from fractions import Fraction as Q


def R(a, k): return prod(a + 2*i for i in range(k))
def P(a, k): return prod(a + i for i in range(k))
def c(k): return R(1,k)
def comps(total, z):
    if z == 1:
        yield (total,); return
    for a in range(total+1):
        for b in comps(total-a,z-1): yield (a,)+b

def first(h): return next((i for i,a in enumerate(h) if a),len(h))
def dominates(h,g):
    return sum(h)==sum(g) and all(sum(h[:i])>=sum(g[:i]) for i in range(1,len(h)+1))
def step(h,kind):
    i=first(h)
    if i==len(h): return
    if kind=='D':
        v=list(h); v[i]-=1; yield tuple(v); return
    for j in range(i,len(h)):
        weight=h[j]+(kind=='E' or j!=i)
        v=list(h)
        if kind=='B': v[i]-=1
        v[j]+=2
        for _ in range(weight): yield tuple(v)

@lru_cache(None)
def partial(h,u,d):
    # Number of prescribed-total paths, possibly ending at first exhaustion.
    if u<0 or d<0: return 0
    if u==d==0: return 1
    if not any(h): return 0
    return ((sum(partial(g,u-1,d) for g in step(h,'B')) if u else 0)
            +(sum(partial(g,u,d-1) for g in step(h,'D')) if d else 0))

def N(h,u): return partial(h,u,sum(h)+u)
def vector_formula(h,w):
    M=0; ans=Q(1)
    for a,v in zip(h,w):
        ans*=Q(R(a+1,v),factorial(v))*P(M+Q(a,2),v)
        M+=a+v
    return ans

def nmax(H,z,u):
    return Q(P(H,u),factorial(u))*sum(comb(u,v)*Q(P(H+v,v),2**v)*R(z-1,u-v) for v in range(u+1))

def p(u,L):
    if not 1<=L<=u+1: return Q(0)
    d=u+1-L
    return Q(factorial(u+d),2**d*factorial(d)*c(u))

def maxbound(H,z,u): return 2**(H-1)*comb(H+u-1,u)*R(z,u)

def cluster_vectors(m,r):
    for Z in range(r,m+r):
        for extra in comps(Z-r,r):
            yield tuple(x for t in extra for x in (1,)+(0,)*t)

def cluster_bound(m,r,u):
    return Q(2**(r-1)*comb(m+r-2,r-1)*comb(H:=u+r-1,u)*R(m+r-1,u+1),(u+1)*R(m,u+r))

def literal_cluster(m,r,s):
    # r consecutive nonboundary As from a mountain, then s Bs; record
    # (internal births, external deaths, final prefix mass) at time s.
    ans=defaultdict(int)
    for h in cluster_vectors(m,r):
        dp={(h,0,0):1}
        for _ in range(s):
            nx=defaultdict(int)
            for (g,u,d),w in dp.items():
                if not any(g): continue # first return only
                for v in step(g,'B'): nx[v,u+1,d]+=w
                for v in step(g,'D'): nx[v,u,d+1]+=w*(m+1+2*d)
            dp=nx
        for (h,u,d),w in dp.items(): ans[u,d,sum(h)]+=w
    return ans

def tail_conv(us,D):
    U=sum(us)+len(us)-1
    return sum(prod(p(u,u+1-d) for u,d in zip(us,ds)) for ds in comps(D,len(us))) <= p(U,U+1-D)*Q(prod(factorial(u) for u in us)*c(U),factorial(U)*prod(c(u) for u in us))

def main():
    rank_checks=0; max_checks=0; tail_checks=0; cluster_checks=0; conv_checks=0
    for z in range(1,5):
        for H in range(1,5):
            hs=list(comps(H,z)); top=(H,)+(0,)*(z-1)
            for h in hs:
                for g in hs:
                    if not dominates(h,g): continue
                    for kind in ('B','D','E'):
                        a=list(step(h,kind)); b=list(step(g,kind))
                        assert len(a)>=len(b)
                        assert all(dominates(x,y) for x,y in zip(a,b)),(h,g,kind,a,b)
                        rank_checks+=len(b)
                for u in range(5):
                    assert N(h,u)==sum(vector_formula(h,w) for w in comps(u,z))
                    assert N(h,u)<=N(top,u)
                    if u and h!=top: assert N(h,u)<N(top,u)
                    assert N(top,u)==nmax(H,z,u)<=maxbound(H,z,u)
                    max_checks+=1
                    for d in range(H+u):
                        L=H+u-d; U=u+H-1
                        assert partial(h,u,d)<=partial(top,u,d)
                        assert partial(top,u,d)*p(H-1,H)<=N(top,u)*p(U,L),(h,u,d)
                        tail_checks+=1
    for m in range(1,6):
        for r in range(1,5):
            for s in range(9):
                for (u,d,H),count in literal_cluster(m,r,s).items():
                    a=Q(count,P(m,r+s)); b=cluster_bound(m,r,u)
                    if H==0: assert a<=b
                    else: assert a*p(r-1,r)<=2*b,(m,r,s,u,d,H,a,b)
                    cluster_checks+=1
    for h in range(1,5):
        for us in product(range(5),repeat=h):
            for D in range(sum(us)+1):
                assert tail_conv(us,D),(us,D)
                conv_checks+=1
    print('PASS rank-coupling indexed edges',rank_checks)
    print('PASS literal vector/max counts',max_checks)
    print('PASS literal terminal-run comparisons',tail_checks)
    print('PASS literal consecutive-cluster normalized cases',cluster_checks)
    print('PASS exact multi-frame matching-tail convolution',conv_checks)

if __name__=='__main__': main()

#!/usr/bin/env python3
"""Exact arithmetic checks for the virtual Jack strip bound and rational example.

The theorem is analytic; these finite checks are not a proof of the all-degree bound.
No external dependencies.
"""
from fractions import Fraction as Q
from itertools import product

def partitions(max_weight, max_len):
    def rec(total, limit, rest):
        if not rest:
            yield ()
        else:
            for n in range(min(total, limit), -1, -1):
                for tail in rec(total-n, n, rest-1):
                    yield (n,) + tail
    yield from rec(max_weight, max_weight, max_len)

def cells(p):
    return [(i,j) for i,n in enumerate(p) for j in range(n)]

def b(p, i, j, alpha):
    if i>=len(p) or j>=p[i]:
        return Q(1)
    w=alpha*(p[i]-1-j)+sum(n>j for n in p[i+1:])
    return (w+1)/(w+alpha)

def check_strips(alpha, max_weight=11, max_len=5):
    C=max(alpha,1/alpha)
    B=max(Q(1),1/alpha)
    count=0
    for la in partitions(max_weight,max_len):
        for h in product((0,1), repeat=max_len):
            mu=tuple(a-n for a,n in zip(la,h))
            if min(mu)<0 or any(a<b for a,b in zip(mu,mu[1:])):
                continue
            q=Q(1)
            for i,j in cells(la):
                if h[i]:
                    q*=b(mu,i,j,alpha)/b(la,i,j,alpha)
            assert q<=C**sum(h),(alpha,la,mu,q)
            count+=1
    return count

def example(theta,d):
    B=max(Q(1),theta)
    C=max(theta,1/theta)
    u=[Q(1,1000)]*int((2 if theta==2 else 1)*2/theta)
    v=[Q(1,500)]*2+([Q(1,1000)]*2 if theta==2 else [])
    G=Q(1)
    for i in range(1,d+1):
        for r in u:
            assert 1-i*B*r>0
            G/=1-i*B*r
        for r in v:
            G*=1+i*C*r
    assert G<2 and 2>theta*(d-1)
    return G

if __name__=="__main__":
    for alpha in (Q(1,2),Q(1),Q(2),Q(3,5),Q(5,3)):
        print("vertical strips",alpha,check_strips(alpha))
    for theta,d in ((Q(1,2),4),(Q(1),2),(Q(2),1)):
        print("example",theta,d,example(theta,d))

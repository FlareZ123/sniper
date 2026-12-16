#!/usr/bin/env python3
"""Exact finite diagnostic for prime-subset-sum interior coefficient inequalities.
The uniform asymptotic theorem is analytic; this does not certify its cutoff.
"""
from math import isqrt
def first_primes(n):
    ps=[]
    a=2
    while len(ps)<n:
        if all(a%p for p in ps if p<=isqrt(a)):
            ps.append(a)
        a+=1
    return ps
def check(ps):
    a=[1]
    total=0
    for k,p in enumerate(ps,1):
        a.extend([0]*p)
        for i in range(total,-1,-1):
            a[i+p]+=a[i]
        total+=p
        if k not in {20,40,60,80,100,150,200}:
            continue
        bad=[m for m in range(1,total//2+1)
             if a[m]*a[m]<=a[m-1]*a[m+1]]
        noninc=[m for m in range(total//2) if a[m]>=a[m+1]]
        assert a==a[::-1]
        print(k,total,max(bad,default=0),max(noninc,default=-1),len(bad))
if __name__=="__main__":
    ps=first_primes(201)
    print("all: k T last-nonLC last-nonincrease count-nonLC")
    check(ps[:200])
    print("odd: k T last-nonLC last-nonincrease count-nonLC")
    check(ps[1:])

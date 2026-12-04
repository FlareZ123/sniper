#!/usr/bin/env python3
"""Exact SC>=3q+11 certificate for K_{5,q}, 5<=q<=19, all sizes >=2.
Singleton reductions are analytic in five-row-strictness-agent12.md.
"""
from functools import lru_cache

@lru_cache(None)
def partitions(n,d,lo=0):
    if n==0:
        return ((),) if d==0 else ()
    if n*lo>d:
        return ()
    if d==0:
        return ((0,)*n,)
    return tuple((i,)+t for i in range(lo,d//n+1)
                 for t in partitions(n-1,d-i,i))

@lru_cache(None)
def qstar4(a,b,c,d):
    best=a*b  # two disjoint first-side lists
    for u0 in range(d+1):
        for u1 in range(u0,d+1):
            for v0 in range(d+1):
                for v1 in range(v0,d+1):
                    cost=u0*u1+v0*v1
                    if cost>=best:
                        continue
                    sums=sorted((u0+v0,u0+v1,u1+v0,u1+v1))
                    if all(x>=y for x,y in zip(sums,(a,b,c,d))):
                        best=cost
    return best

def lower(q):
    from math import isqrt
    return 3*q+min(max(10,(5*(isqrt(12*b+8)+1)+2)//3)-b
                   for b in range(q+1))

def main():
    expected=(74,138,245,422,704,1147,1825,2851,4373,6607,
              9838,14466,21016,30209,42983)
    for q,want in zip(range(5,20),expected):
        count=0
        for d in range(q+1):
            for a in range(d+1):
                for A0 in partitions(5,a):
                    A=tuple(x+2 for x in A0)
                    for B0 in partitions(q,d-a):
                        B=tuple(x+2 for x in B0)
                        assert (B.count(2)>=qstar4(*A[:4]) or
                                A.count(2)>=qstar4(*B[:4])),(A,B)
                        count+=1
        assert count==want
        print("q",q,"vectors",count,"PASS")
    assert lower(20)==67 and lower(21)==70
    print("L(20)=67, L(21)=70 PASS")

if __name__=="__main__":
    main()

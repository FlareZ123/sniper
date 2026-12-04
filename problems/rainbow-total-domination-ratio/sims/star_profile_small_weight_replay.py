#!/usr/bin/env python3
"""Exhaustive integer support-profile enumeration for W<=18 and W=21."""
from functools import lru_cache

@lru_cache(None)
def partitions(n,lo=2):
    if n==0:return ((),)
    return tuple((i,)+p for i in range(lo,n+1) for p in partitions(n-i,i))

def profiles(n,iso):
    return [(p,i) for i in range(n+1 if iso else 1)
            for p in partitions(n-i) if p or i]

def exceptions(W):
    target=(4*W)//7
    ans=[]
    for M in range(W+1):
        S=W-M
        if M==1 or S<4:continue
        h=M//2
        P=[p for n in range(1,S-2) for p in profiles(n,h>0)]
        P.sort(key=lambda t:(sum(t[0])+t[1],t[0],t[1]))
        sizes=[sum(p)+i for p,i in P]
        def go(start,remaining,chosen):
            if len(chosen)==4:
                if remaining:return
                vals=[P[i] for i in chosen]
                c=sum(len(p) for p,i in vals)
                costs=[sum(p)+i-len(p) for p,i in vals]
                if h+c+min(costs)>target:
                    ans.append((M,h,vals,h+c+min(costs)))
                return
            for j in range(start,len(P)):
                if sizes[j]*(4-len(chosen))>remaining:break
                go(j,remaining-sizes[j],chosen+[j])
        go(0,S,[])
    return ans

if __name__=="__main__":
    expected={8:1,10:2,12:4,15:1,16:1,17:4,18:2}
    for W in list(range(1,19))+[21]:
        a=exceptions(W)
        assert len(a)==expected.get(W,0)
        print(W,(4*W)//7,len(a))
        for p in a:print(" ",p)
    print("PASS: complete profile exception counts")

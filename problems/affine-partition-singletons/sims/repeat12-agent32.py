#!/usr/bin/env python3
"""Exact finite integer bounds for the twelve-line dense class theorem."""
from math import comb

def ceil(a,b): return (a+b-1)//b
def collisions(K,C):
    q,r=divmod(K,C)
    return (C-r)*comb(q,2)+r*comb(q+1,2)

# Two distinct dense parallel classes. No numerical optimization.
for c1,c2 in [(12,10),(11,11)]:
    S1,S2=17*c1-13,17*c2-13
    n=0
    for m in range(max(0,S1+S2-276),126):
        for A in range(1,17):
            for B in range(1,18-A):
                x,y=ceil(S1-m,A),ceil(S2-m,B)
                if x<=17 and y<=17 and (17-x)*(17-y)>=m:
                    n+=1
    print("dense-pair",c1,c2,"survivors",n)
    assert n==0

# All high directions equal: exact relaxation over 17 slices.
expected={6:list(range(12)),7:[0]}
for K in range(6,14):
    good=[]
    for e in range(14):
        T,D,H=85-e,13-e,4+e
        dp={(0,0):0}
        for t in range(17):
            nxt={}
            for (d,h),r in dp.items():
                for C in range(5,K+1):
                    d0=max(0,min(C,ceil(T,C))-5)
                    if d+d0>D: continue
                    key=(d+d0,min(H,h+int(C==5)))
                    nxt[key]=min(nxt.get(key,10000),r+collisions(K,C))
            dp=nxt
        best=min((r for (d,h),r in dp.items() if h>=H),default=10000)
        if best<=comb(K,2): good.append(e)
    print("same-high K",K,"residual e",good)
    assert good==expected.get(K,[])
print("PASS: dense-pair uniqueness and same-high integer relaxation")

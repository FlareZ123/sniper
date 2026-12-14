#!/usr/bin/env python3
"""Exact scalar and finite degree-vector diagnostics for MPFAllBias98."""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations
from math import comb

def margins():
    assert F(2,128)+F(1,2*65536)<F(1,4)
    assert F(2,128*64)+F(1,8192)+F(1,65536)+F(1,256)<F(1,128)
    assert F(1,4096)+F(1,65536)+F(1,512)<F(1,256)
    assert (F(1,4096)+F(1,65536))/2+F(1,32)<F(49,1024)
    assert F(1,512*17)<F(1,8192)
    assert F(5,2**19*17)<F(1,65536)
    assert F(1,2**19*17**2)<F(1,2**20)
    g=F(1,16)
    assert F(1,4)+F(7,2)*g-F(17,4)*g*g==F(463,1024)

def enumerate_balancing(n):
    edges=list(combinations(range(n),2))
    counts=Counter()
    for mask in range(1<<len(edges)):
        d=[0]*n
        for k,(u,v) in enumerate(edges):
            if (mask>>k)&1:
                d[u]+=1;d[v]+=1
        counts[tuple(d)]+=1
    tests=0
    for d, cnt in counts.items():
        for u,v in ((u,v) for u in range(n) for v in range(n) if d[u]>=d[v]+2):
            new=list(d);new[u]-=1;new[v]+=1
            assert counts[tuple(new)]>=cnt
            tests+=1
        if sum(d)%n==0:
            reg=(sum(d)//n,)*n
            assert counts[reg]>=cnt
    for degree in range(n):
        if n*degree%2==0:
            m=n*degree//2
            assert counts[(degree,)*n]*n**n>=comb(len(edges),m)
    return len(counts), tests

if __name__=="__main__":
    margins()
    total=0
    for n in range(1,7):
        a,b=enumerate_balancing(n);total+=b
        print(f"n={n}: {a} degree vectors, {b} transfer checks")
    print(f"PASS: {total} degree-balancing transfers and all exact margins")

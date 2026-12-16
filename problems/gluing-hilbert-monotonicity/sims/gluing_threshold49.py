#!/usr/bin/env python3
"""Independent exact ideal-threshold certificates (not value/order recurrence)."""
from heapq import heappush,heappop
from math import gcd
from functools import reduce

def apery(g):
    m=min(g)
    assert reduce(gcd,g)==1
    w=[None]*m; pred=[None]*m; w[0]=0; heap=[(0,0)]
    while heap:
        x,r=heappop(heap)
        if w[r]!=x: continue
        for a in g:
            y=x+a; s=y%m
            if w[s] is None or y<w[s]:
                w[s]=y; pred[s]=(r,a); heappush(heap,(y,s))
    assert all(v is not None and v%m==r for r,v in enumerate(w))
    # Independent shortest-path certificates: feasible Bellman potentials and
    # strictly decreasing predecessor words for every residue.
    assert all(w[(r+a)%m]<=x+a for r,x in enumerate(w) for a in g)
    for r in range(1,m):
        s,a=pred[r]; assert a in g and w[r]==w[s]+a>w[s]
    return w,pred

def threshold(g):
    m=min(g); w,pred=apery(g); rows=[w]; h=[]
    # Normalized distances are nonnegative.  If a step is not stationary,
    # their sum drops by at least one, proving termination.
    bound=sum(x//m for x in w)+1
    for j in range(bound):
        v=[min(a+w[(r-a)%m] for a in g) for r in range(m)]
        assert all(y-x in (0,m) for x,y in zip(w,v))
        h.append(sum(y-x==m for x,y in zip(w,v)))
        rows.append(v)
        if h[-1]==m: break
        w=v
    else: raise AssertionError('termination bound')
    return h,rows,pred

A=[40,41,64,67,72,75]
T=sorted([113]+[3*a for a in A])
V=sorted([271]+[7*a for a in A])
U=sorted([542,813]+[14*a for a in A])
if __name__=='__main__':
    for g,expect in [(A,[1,6,18,30,36,38]+[39]*17+[40]),(T,[1,7,24,50,76,94,101,104,103,106,109,112,113]),(V,[1,7,25,55,91,129,167,201,231,249,256,257,257,256,259,262,265,267,269,270,271]),(U,[1,8,32,80,146,220,296,368,432,480,505,513,514,513,515,521,527,532,536,539,541,542])]:
        h,rows,pred=threshold(g)
        assert h==expect, (g,h)
        print(g, 'H =',h, 'then constant', min(g))
    print('PASS: all four infinite Hilbert functions via min-plus ideal thresholds')

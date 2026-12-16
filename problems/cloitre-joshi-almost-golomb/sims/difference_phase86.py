#!/usr/bin/env python3
"""Exact finite crossing-zone phase diagnostic (not a proof of asymptotics)."""
from periodic_golomb86 import GreedyRuns, golomb
from math import gcd
import sys


def test(r):
    G=golomb(r)
    M=G[r-1]
    a=GreedyRuns(r)
    a.through_value(r)
    groups={}
    for v in range(3,r):
        groups.setdefault(G[v],[]).append(v)
    cases=[]
    for g in range((7*M+7)//8,15*M//16):
        m,s=divmod(r,g)
        if not (g<=3*s<=2*g and g in groups and g+1 in groups):
            continue
        T=a.starts[groups[g+1][0]]
        if min(g*len(groups[g]),(g+1)*len(groups[g+1]))<r:
            continue
        for j in range((m+2)//3,2*m//3+1):
            n=T-1+(g+1)*j
            if not (j>=4 and m-j>=4 and s>=m and n-2*g+1-T>=0 and n+4*g+4-T<r):
                continue
            cases.append((g,m,s,j,n))
    if not cases:
        return M,0,0,0,0,0,0,0,0
    a.through_index(max(r*(n+g+1) for g,m,s,j,n in cases)+r)
    centers=patterns=compared=chosen=distinct=unresonant=0
    for g,m,s,j,n0 in cases:
        # Find actual low-phase intervals from independently generated endpoint labels.
        intervals=[]
        old=None
        for n in range(n0,n0+g+1):
            q0,q1=a.a(r*n),a.a(r*(n+1))
            v0,v1=a.a(q0+1-r),a.a(q1+1-r)
            for v in (v0,v1):
                assert abs(2*m*(v-n)+m*g)<=32*(g+m), (r,g,j,n,v)
            centers+=1
            j0,alpha0=divmod(v0-n0+(g+1)*j,g+1)
            j1,alpha1=divmod(v1-n0+(g+1)*j,g+1)
            tag=j0 if j0==j1 and alpha0>=s-j0 else None
            if tag is not None:
                assert j0 in (j-1,j)
                if old==tag:
                    intervals[-1][1]=n
                else:
                    intervals.append([n,n,tag])
            old=tag
        if not intervals:
            continue
        # Keep the longest actual low interval. The asymptotic proof gives its size.
        lo,hi,jj=max(intervals,key=lambda t:t[1]-t[0])
        delta=m-jj-1
        P=r-s+jj+1
        assert 0<delta<m and 0<P<r-1
        q0,q1=a.a(r*lo),a.a(r*(hi+1))
        pattern=[g]*delta+[g+1]*(m-delta)
        for w in range(q0,q1+1):
            p=w+1-r
            v=a.a(p)
            offset=p-a.starts[v]
            assert a.L(v)==m
            assert a.L(w)==pattern[offset]
            assert a.starts[v+g+1]-a.starts[v]-r==delta
            patterns+=1
        assert sum(pattern)==P
        signatures=set()
        for n in range(lo,hi+1):
            x=r*n
            v0,v1=a.a(x),a.a(x+r-1)
            sig=tuple(a.starts[v]-1-x for v in range(v0+1,v1+1))
            assert all(0<=i<r-1 for i in sig)
            signatures.add(sig)
            compared+=1
        expect=min(hi-lo+1,P//gcd(r,P))
        assert len(signatures)==expect,(r,g,j,P,len(signatures),expect)
        chosen+=1
        distinct+=len(signatures)
        if gcd(r,P)<=m:
            unresonant+=1
    return M,len({g for g,*_ in cases}),len(cases),centers,patterns,chosen,compared,distinct,unresonant


if __name__=='__main__':
    for r in map(int,sys.argv[1:] or [997,1601,2048]):
        print(r,*test(r),flush=True)

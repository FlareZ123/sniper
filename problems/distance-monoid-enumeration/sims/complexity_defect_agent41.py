#!/usr/bin/env python3
"""Exact finite diagnostics for the complexity-defect and fixed-fiber bounds.
Usage: python complexity_defect_agent41.py n1.txt n2.txt ... n9.txt
Files are triangular tables printed by formal_integrality_fast_agent36.cpp.
"""
from bisect import bisect_left
from collections import Counter
import sys
from cubezero_fraction_agent41 import unpack, encode


def arch(a):
    n=len(a)-1
    if not n:return 0
    best=0
    for t in range(1,n+1):
        dp=[-1]*(n+1);dp[0]=0
        for s in range(n+1):
            if dp[s]<0:continue
            for x in range(t,n+1):
                z=a[s][x]
                if a[z][t]>z:
                    assert z>s
                    dp[z]=max(dp[z],dp[s]+1)
        best=max(best,max(dp))
    return best+1


def fixed(a):
    n=len(a)-1;e=1
    while a[e][1]!=e:e=a[e][1]
    F=[r for r in range(1,n+1) if a[e][r]==r]
    return F,[[bisect_left(F,a[x][y]) for y in F] for x in F]


def main():
    alln=0
    for n,path in enumerate(sys.argv[1:],1):
        hist=Counter(); d1=Counter(); minslack=1000
        for line in open(path):
            a=unpack(line,n);k=arch(a)
            _,st=encode(a,exhaustive=False)
            f,b,p,q,d,v,bad,D,cube,h=st
            assert k<=D+3-d,(n,line,k,st)
            F,af=fixed(a); kf=arch(af)
            assert k<=n-f+kf+1,(n,line,k,kf,st)
            if len(F)>1:assert k<=n-f+kf,(n,line,k,kf,st)
            hist[k,D]+=1
            if D==1 and not cube:d1[f,q,d,v,k]+=1
            minslack=min(minslack,D+3-d-k)
        print(n,sum(hist.values()),'complexities',
              [(k,sum(c for (kk,_),c in hist.items() if kk==k))
               for k in sorted({k for k,_ in hist})],
              'D1',sorted(d1.items()),'min slack',minslack,flush=True)
        alln+=sum(hist.values())
    print('PASS',alln)
if __name__=='__main__':main()

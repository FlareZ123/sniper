#!/usr/bin/env python3
"""Exact marked EGF replay for ascending and mixed separated pairs."""
from collections import Counter
from itertools import permutations
from math import comb
from separated_cycles import avoid, decompose, asc
from rectangular_cycles import ordered

def component_counts(N, S):
    T=ordered(N);out=[Counter() for _ in range(N+1)]
    if N:out[1][0]=1
    for n in range(2,N+1):
        for i in range(n):
            j=n-1-i
            for k in range(min(i,j)+1):
                out[n][i+1 if S=='-' else k+1]+=T[i][k]*(T[j][k]+T[j][k+1])
    return out

def set_counts(N,S):
    c=component_counts(N,S);out=[Counter() for _ in range(N+1)];out[0][0,0,0]=1
    for n in range(1,N+1):
        for j in range(1,n+1):
            for a,x in c[j].items():
                if x:
                    for (aa,k,s),y in out[n-j].items():
                        out[n][a+aa,k+1,s+(j==1)]+=comb(n-1,j-1)*x*y
    return out

def check(N=8):
    expected={S:set_counts(N,S) for S in ('+','-')}
    for n in range(N+1):
        got={S:Counter() for S in ('+','-')}
        for p in permutations(range(1,n+1)):
            for S in ('+','-'):
                if avoid(p,S,'+'):
                    cs=decompose(p,'+');got[S][asc(p),len(cs),sum(len(c)==1 for c in cs)]+=1
        for S in ('+','-'):
            assert got[S]==expected[S][n]
        assert all(got['-'][a,k,s]==got['-'][n-s-a,k,s] for a,k,s in got['-'])
        print(n,sum(got['+'].values()),len(got['+']),len(got['-']),flush=True)
if __name__=='__main__':check()

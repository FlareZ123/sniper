#!/usr/bin/env python3
"""Exact necessary filter of the archived C122 occupancy rows.
See im-results/mixed-transversal-agent18.md for the mathematical proof.
Usage: python transversal-filter18.py bsubset-tight-surv.txt > mixed-transversal-surv.txt
No solver or third-party dependency is used. Input columns are
b c s d b0 b1 c0 c1 s0 s1 fB fC m fU.
"""
from functools import lru_cache
from collections import Counter
import sys
P = 61

def CD(a, b):
    return min(P, a+b-1) if min(a,b)>0 else 0

def sym(n,e):
    return n + (n%2 != 1-e) if n else 0

@lru_cache(None)
def counts(B,D,d,m):
    b,c = sum(B),sum(D)
    k1,k2 = b+d-m,b+2*d-c-m
    N = [[0]*(P+1) for _ in range(2)]
    def add(e,t,n):
        if t<=0 or n<=0: return
        N[e][t] = max(N[e][t],sym(n,e))
    N[0][P] = 1
    for e in range(2):
        add(e,k1,D[e])
        add(e,k2,max(CD(D[i],D[i^e]) for i in range(2)))
        add(e,c,max(CD(B[i],B[i^e]) for i in range(2)))
        add(e,d,max(CD(D[i],B[i^e]) for i in range(2)))
    while True:
        if max(N[0])>P or max(N[1])>P: return None
        old = [x[:] for x in N]
        for e in range(2):
            for t in range(P-1,0,-1): N[e][t]=max(N[e][t],N[e][t+1])
        points = [[(t,N[e][t]) for t in range(1,P+1)
                   if N[e][t] and (t==P or N[e][t]>N[e][t+1])] for e in range(2)]
        for e in range(2):
            for f in range(e,2):
                for t,n in points[e]:
                    for u,k in points[f]: add(e^f,t+u-P,CD(n,k))
        if N==old: break
    if any(N[0][t]+N[1][P-t+1]>P for t in range(1,P+1)): return None
    return tuple(tuple(x) for x in N)

@lru_cache(None)
def feasible(a,N):
    if a==0 or a==P: return not max(N[1])
    a=min(a,P-a)
    L,H=[1]*30,[a]*30
    for t in range(1,P+1):
        n0=N[0][t]//2
        n1=(N[1][t]+1)//2
        if n0>30 or n1>30: return False
        for j in range(n0): H[j]=min(H[j],(P-t)//2)
        for j in range(30-n1,30): L[j]=max(L[j],(t+1)//2)
    if any(l>h for l,h in zip(L,H)): return False
    M=a*(P-a)//2
    if not sum(L)<=M<=sum(H): return False
    k=L[:]
    for _ in range(M-sum(k)):
        i=min((i for i in range(30) if k[i]<H[i]),key=lambda i:(k[i],i))
        k[i]+=1
    return all(min(a,t)+2*sum(min(a-x,t) for x in k)>=t*min(P,2*a-t)
               for t in range(1,a+1))

def check(R):
    b,c,s,d,b0,b1,c0,c1,s0,s1,fB,fC,m,fU=R
    if not m or fB or fC or fU: return None
    if 2*d-c<=P-b-c+m: return None
    if max(CD(b0,c0),CD(b1,c1))+max(CD(b0,c1),CD(b1,c0))>P:
        return 'mixed_support'
    B,C,U=(b0,b1),(c0,c1),(P-s0,P-s1)
    q=s-P-b
    if q<0: return 'full_labels'
    for j in range(2):
        if not min(B[j],C[1-j]): continue
        BB,DD=(B[j],B[1-j]),(C[1-j],C[j])
        N=counts(BB,DD,d,m)
        if N is None: continue
        for a in range(BB[0]+U[0],BB[0]+U[0]+q+1):
            if 0<=a<=P and feasible(a,N): return None
    return 'transversal'

def main():
    ct=Counter(); groups=set(); mixed=0; total=0
    for line in open(sys.argv[1]):
        R=tuple(map(int,line.split())); assert len(R)==14
        total+=1
        why=check(R)
        if why: ct[why]+=1; continue
        print(*R); groups.add(R[:4]); mixed+=R[-2]>0
    print('input',total,'excluded',dict(ct),'remaining',total-sum(ct.values()),
          'mixed_remaining',mixed,'groups',len(groups),file=sys.stderr)
if __name__=='__main__': main()

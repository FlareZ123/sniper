#!/usr/bin/env python3
"""Exhaustive radius-two rooted tree polynomials, by branch-size multiset."""
from math import comb
import argparse
import time

def mul(p,q):
    z=[0]*(len(p)+len(q)-1)
    for i,x in enumerate(p):
        for j,y in enumerate(q):
            z[i+j]+=x*y
    return z

def pow_x2(n):
    return [comb(n,j)*2**(n-j) for j in range(n+1)]

def check(p,n,params):
    # Degree of A is n; B can have degree n+1.
    k=(2*n+4)//5
    assert all(p[j]**2>p[j-1]*p[j+1] for j in range(1,min(k,len(p)-2)+1)), ('prefix',params,p)
    assert all(p[j]>=p[j+1] for j in range(k,len(p)-1)), ('tail',params,p)
    # Independent direct unimodality check, allowing plateaus.
    d=False
    for a,b in zip(p,p[1:]):
        if a>b:d=True
        if b>a:assert not d, ('unimodality',params,p)

def run(limit):
    powers=[pow_x2(n) for n in range(limit+1)]
    factors=[]
    for a in range(1,limit+1):
        f=powers[a].copy(); f[0]+=1; f[1]+=1
        factors.append(f)
    B=[mul(p,[1,1]) for p in powers]
    counts=[0]*(limit+1)
    def walk(parts, L, A, least):
        # Each partition is encountered exactly once. Add l direct leaves.
        P=A
        for l in range(limit-L+1):
            n=l+L
            p=P+[0]*max(0,len(B[L])-len(P))
            for i,b in enumerate(B[L]):p[i]+=b
            check(p,n,(l,parts))
            counts[n]+=1
            if l<limit-L:P=mul(P,[2,1])
        for a in range(least,limit-L+1):
            walk(parts+(a,),L+a,mul(A,factors[a-1]),a)
    walk((),0,[1],1)
    # Independent Euler partition recurrence via unbounded knapsack.
    partitions=[1]+[0]*limit
    for a in range(1,limit+1):
        for n in range(a,limit+1):partitions[n]+=partitions[n-a]
    expected=[sum(partitions[:n+1]) for n in range(limit+1)]
    assert counts==expected,(counts,expected)
    print(f'PASS: exact strict prefix log-concavity, decreasing tail, unimodality; N=0..{limit}; {sum(counts)} cases')
    print('counts:',counts)
if __name__=='__main__':
    ap=argparse.ArgumentParser(); ap.add_argument('--limit',type=int,default=31); args=ap.parse_args()
    t=time.monotonic();run(args.limit);print(f'elapsed {time.monotonic()-t:.3f}s')

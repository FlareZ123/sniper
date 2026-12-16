#!/usr/bin/env python3
"""Exact corroboration, not a proof: all binary prefixes through L=13."""
from itertools import product

def threshold(prefix):
    L=len(prefix)+1
    S=[i+1 for i,c in enumerate(prefix) if c]
    M=[i+1 for i,c in enumerate(prefix) if not c]
    if not M: return 2, L+1, 0
    g=M[0]-1
    v=[]
    for j in range(L+g):
        v.append(1+sum(v[j-i] for i in S if i<=j))
    return 2+sum(v[L-i+g] for i in M)//(1<<g), L+g+1, sum(v[L-i+g] for i in M)%(1<<g)

def gaps(cs, limit):
    H=[]; B=[]; L=len(cs); total=0
    for n in range(1,limit+1):
        h=int(n<=L)+sum(c*H[-i] for i,c in enumerate(cs,1) if i<n)
        B.append(1+total-h); H.append(h); total+=h
    return B

if __name__=='__main__':
    profiles=boundary=checks=0
    for L in range(2,14):
        for p in product((0,1), repeat=L-2):
            prefix=(1,)+p
            T,critical,rem=threshold(prefix); profiles+=1
            for N in sorted({1, max(1,T-1), T, T+1}):
                b=gaps(prefix+(N,),6*L); checks+=1
                if N<=T: assert min(b)>=0,(prefix,N,T,b)
                else:
                    assert b[critical-1]<0 and next(i+1 for i,x in enumerate(b) if x<0)<=critical<=2*L-1
                if 0 in prefix and N==T:
                    g=prefix.index(0)
                    zeros=[i+1 for i,x in enumerate(b) if x==0 and i+1>g+1]
                    assert zeros==([critical] if rem==0 else []),(prefix,zeros,critical,rem)
                    boundary+=rem==0
    print(f'{profiles} binary prefixes; {checks} exact boundary/failure runs; {boundary} attained critical zeros; PASS')

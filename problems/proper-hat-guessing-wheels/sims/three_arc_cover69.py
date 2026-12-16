#!/usr/bin/env python3
"""Necessary graph cover CNF for realized independent 3-rim arcs at Q=8.
See the accompanying proof for exact overlap and intervening-arc obstructions.
A cover assigns each of the 28 pairs to one arc that separates it; all other
pairs may be discarded, since every constraint is inherited by subgraphs.
"""
import argparse
import itertools as I
P=argparse.ArgumentParser(); P.add_argument('m',type=int); P.add_argument('out'); P.add_argument('--no-chain',action='store_true'); a=P.parse_args()
m=a.m
assert m>=5
E=list(I.combinations(range(8),2)); C=[]
X={(i,e):1+28*i+j for i in range(m) for j,e in enumerate(E)}
A={(i,h):28*m+1+8*i+h for i in range(m) for h in range(8)}
def x(i,h,k):return X[i,tuple(sorted((h,k)))]
def act(i,h):return A[i,h]
for e in E:
    L=[X[i,e] for i in range(m)]
    C.append(L)
    C.extend([-u,-v] for u,v in I.combinations(L,2))
for i in range(m):
    # Active iff at least one incident assigned pair.
    for h in range(8):
        L=[x(i,h,k) for k in range(8) if k!=h]
        C.extend([-v,act(i,h)] for v in L)
        C.append([-act(i,h)]+L)
    # The independent three-rim separator graph is triangle-free.
    for h,k,l in I.combinations(range(8),3):
        C.append([-x(i,h,k),-x(i,h,l),-x(i,k,l)])
    for d in (-2,-1,1,2):
        j=(i+d)%m
        # Any overlap: no pair of arc i has both hubs active in arc j.
        for h,k in E:
            C.append([-x(i,h,k),-act(j,h),-act(j,k)])
        # If either hub is active in the one-endpoint-overlapping arc,
        # neither can be active in the intervening arc.
        if abs(d)==2 and not a.no_chain:
            mid=(i+d//2)%m
            for h,k in E:
                for u,v in I.product((h,k),repeat=2):
                    C.append([-x(i,h,k),-act(j,u),-act(mid,v)])
# Rotate the rim to put pair 01 at arc start 0; no further symmetry assumptions.
C.append([x(0,0,1)])
with open(a.out,'w') as f:
    f.write(f'p cnf {36*m} {len(C)}\n')
    f.writelines(' '.join(map(str,L))+' 0\n' for L in C)
print(f'm={m} vars={36*m} clauses={len(C)} chain={not a.no_chain}')

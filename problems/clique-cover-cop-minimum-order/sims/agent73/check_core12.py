"""Exact finite diagnostic for the analytic order-12 core exclusion.

No graph generation or cop solver is a premise of the theorem. Enumerates all
labelled 4+4+4 clique graphs with the forced degree and intersection conditions.
"""
from itertools import combinations, product
import json

def trans(M):
    return tuple(sum(((M[i] >> j) & 1) << i for i in range(4)) for j in range(4))

def comp(A,B):
    return all((a & b).bit_count()==1 for a in A for b in B)

pairs=[sum(1<<i for i in p) for p in combinations(range(4),2)]
mat=[M for M in product(pairs,repeat=4) if all(t.bit_count()==2 for t in trans(M))]
assert len(mat)==90
count=0
c8_hist={0:0,1:0,2:0,3:0}
minimum_dom_pairs=100
for A in mat:
    At=trans(A)
    for B in mat:
        Bt=trans(B)
        if not comp(At,Bt): continue
        for C in mat:
            Ct=trans(C)
            if not (comp(A,Ct) and comp(B,C)): continue
            count+=1
            nc8=sum(len(set(M))==4 for M in (A,B,C))
            c8_hist[nc8]+=1
            adj=[]
            for i in range(4): adj.append(15 | (A[i]<<4) | (B[i]<<8))
            for i in range(4): adj.append((15<<4) | At[i] | (C[i]<<8))
            for i in range(4): adj.append((15<<8) | Bt[i] | (Ct[i]<<4))
            dom=[(u,v) for u,v in combinations(range(12),2) if adj[u]|adj[v]==4095]
            assert dom, (A,B,C)
            minimum_dom_pairs=min(minimum_dom_pairs,len(dom))
print(json.dumps({'bipartite_two_regular_matrices':len(mat),'compatible_labelled_graphs':count,
                  'c8_pair_relation_histogram':c8_hist,'minimum_dominating_pairs':minimum_dom_pairs},sort_keys=True))

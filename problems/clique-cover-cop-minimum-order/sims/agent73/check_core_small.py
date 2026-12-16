"""Exhaustive graphs on core sizes (4,4,m), modulo only the labelled third part.

A is fixed to each of the two isomorphism types of a 2-regular 4x4 relation.
All columns (B-column,C-column) are sorted: this is exactly relabeling part3.
"""
from itertools import combinations, combinations_with_replacement, product
from collections import Counter
import json,sys,time
from cop_solver import solve2

def trans(M,width):
    return tuple(sum(((M[i] >> j) & 1) << i for i in range(len(M))) for j in range(width))

def adj_graph(A,B,C,m):
    At=trans(A,4); Bt=trans(B,m); Ct=trans(C,m)
    full=(1<<m)-1
    adj=[]
    for i in range(4): adj.append(15 | (A[i]<<4) | (B[i]<<8))
    for i in range(4): adj.append((15<<4) | At[i] | (C[i]<<8))
    for i in range(m): adj.append((full<<8) | Bt[i] | (Ct[i]<<4))
    return adj

def dominating_pairs(adj):
    full=(1<<len(adj))-1
    return [(u,v) for u,v in combinations(range(len(adj)),2) if adj[u]|adj[v]==full]

def core_graphs(m,counts):
    pairs=[sum(1<<i for i in p) for p in combinations(range(4),2)]
    for name,A in [('two_c4',(3,3,12,12)),('c8',(3,6,12,9))]:
        At=trans(A,4)
        bs=[v for v in pairs if all((v&w).bit_count()==1 for w in At)]
        cs=[v for v in pairs if all((v&w).bit_count()==1 for w in A)]
        types=list(product(bs,cs)); full=(1<<m)-1
        for cols in combinations_with_replacement(types,m):
            counts['column_multisets']+=1
            B=trans(tuple(b for b,c in cols),4)
            C=trans(tuple(c for b,c in cols),4)
            if any(not (2<=v.bit_count()<=m-2) for v in B+C):continue
            counts['degree_pass']+=1
            if not all((b|c)!=full and (b&c)!=b and (b&c)!=c for b in B for c in C):continue
            counts['intersection_pass']+=1
            yield name,A,B,C

def run(m):
    counts=Counter();examples=[];start=time.monotonic()
    for name,A,B,C in core_graphs(m,counts):
        adj=adj_graph(A,B,C,m)
        if dominating_pairs(adj):counts['dominating_pair']+=1;continue
        counts['retrograde_checked']+=1
        result=solve2([[v for v in range(len(adj)) if mask>>v&1] for mask in adj])
        if not result['two_cop_win']:
            counts['cop_three']+=1;examples.append({'A':A,'B':B,'C':C,'result':result})
        else:counts['cop_two_without_dom_pair']+=1
    return {'core_sizes':[4,4,m],'counts':dict(counts),'examples':examples,'seconds':time.monotonic()-start}

if __name__=='__main__':print(json.dumps(run(int(sys.argv[1])),sort_keys=True))

#!/usr/bin/env python3
"""Exhaustive labeled bipartite gamma_st=2 stability check; no complement criterion used."""
from itertools import combinations

def gamma2(adj, mask):
    vertices = [i for i in range(len(adj)) if mask >> i & 1]
    d = [(a & mask).bit_count() for a in adj]
    covered = []
    for i in vertices:
        c = 1 << i
        for j in vertices:
            if adj[i] >> j & 1 and d[j] <= d[i]:
                c |= 1 << j
        if c == mask:
            return False
        covered.append(c)
    return any(x | y == mask for x,y in combinations(covered,2))

def connected(adj,mask):
    seen=1
    while True:
        new=seen
        for i in range(len(adj)):
            if seen >> i & 1:
                new |= adj[i]
        if new==seen:
            return seen==mask
        seen=new

def census(a,b):
    n=a+b; full=(1<<n)-1; counts=[0,0,0,0]
    singles=[full^(1<<i) for i in range(n)]
    pairs=[full^(1<<i)^(1<<j) for i,j in combinations(range(n),2)]
    triples=[full^(1<<i)^(1<<j)^(1<<k) for i,j,k in combinations(range(n),3)]
    for edges in range(1<<(a*b)):
        adj=[0]*n
        for i in range(a):
            row=(edges>>(i*b))&((1<<b)-1)
            adj[i]=row<<a
            while row:
                j=(row&-row).bit_length()-1
                adj[a+j]|=1<<i; row&=row-1
        if not all(adj) or not connected(adj,full) or not gamma2(adj,full):
            continue
        counts[0]+=1
        if any(not gamma2(adj,s) for s in singles):
            counts[1]+=1; continue
        if any(not gamma2(adj,s) for s in pairs):
            counts[2]+=1; continue
        assert a==b==3 and all(x.bit_count()==2 for x in adj), (a,b,edges)
        assert any(not gamma2(adj,s) for s in triples)
        counts[3]+=1
    print(f'{a}x{b}: gamma2, st1, st2, st3 = {counts}',flush=True)
    return counts

if __name__=='__main__':
    for a,b in [(2,2),(2,3),(2,4),(2,5),(2,6),(3,3),(3,4),(3,5),(4,4)]:
        census(a,b)

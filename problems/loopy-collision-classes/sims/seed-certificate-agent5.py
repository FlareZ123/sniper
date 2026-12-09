#!/usr/bin/env python3
from collections import Counter
from functools import lru_cache

A = [(0,1),(0,4),(0,5),(0,6),(0,7),(1,2),(2,3),(2,6),
     (3,4),(3,6),(3,7),(4,5),(4,7)]
B = [(0,1),(0,4),(0,5),(0,6),(0,7),(1,2),(1,7),(2,3),
     (2,6),(3,4),(3,5),(3,6),(5,6)]

@lru_cache(None)
def partitions(mask):
    if not mask:
        return ((),)
    bit = mask & -mask
    rest = mask ^ bit
    ans, s = [], rest
    while True:
        ans.extend((bit | s,) + p for p in partitions(rest ^ s))
        if s == 0:
            return tuple(ans)
        s = (s - 1) & rest

def partition_profile(edges, n=8):
    masks = [(1<<i)|(1<<j) for i,j in edges]
    pairs = [(s.bit_count(), sum(s&e == e for e in masks))
             for s in range(1<<n)]
    return Counter(tuple(sorted(pairs[s] for s in p))
                   for p in partitions((1<<n)-1))

def extended_u(edges, n=8):
    ans = Counter()
    for mask in range(1<<len(edges)):
        par = list(range(n))
        def root(i):
            while par[i] != i:
                i = par[i]
            return i
        for k,(i,j) in enumerate(edges):
            if mask>>k & 1:
                par[root(i)] = root(j)
        sizes = Counter(root(i) for i in range(n))
        ec = Counter(root(i) for k,(i,j) in enumerate(edges) if mask>>k & 1)
        ans[tuple(sorted((s,ec[i]-s+1) for i,s in sizes.items()))] += 1
    return ans

def degree_two_nontriangle_neighbor_degrees(edges, n=8):
    adj = [set() for _ in range(n)]
    for i,j in edges:
        adj[i].add(j); adj[j].add(i)
    ans = []
    for i in range(n):
        if len(adj[i]) == 2:
            j,k = adj[i]
            if j not in adj[k]:
                ans.append(tuple(sorted((len(adj[j]),len(adj[k])))))
    return sorted(ans)

if __name__ == '__main__':
    p,q = partition_profile(A),partition_profile(B)
    assert p == q and sum(p.values()) == 4140 and len(p)==194
    u,v = extended_u(A),extended_u(B)
    assert u == v and sum(u.values()) == 8192 and len(u)==74
    a,b = map(degree_two_nontriangle_neighbor_degrees, (A,B))
    assert a == [(3,5)] and b == [(4,5)]
    print('Exact extended partition profiles:',len(p),'terms,',sum(p.values()),'partitions')
    print('Exact extended U-polynomials:',len(u),'terms,',sum(u.values()),'spanning subgraphs')
    print('Nonisomorphism certificate:',a,b)

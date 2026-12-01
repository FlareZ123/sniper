#!/usr/bin/env python3
"""Exact core-mask/leaf-count replay of the interpolation theorem."""
from itertools import combinations
from functools import lru_cache
from fractions import Fraction
from math import comb, factorial, prod
import networkx as nx


def count_compressed(G,k,d,groups=(),m=0):
    n=len(G); ids={v:i for i,v in enumerate(G)}
    adj=[0]*n
    for v in G:
        adj[ids[v]]=sum(1<<ids[u] for u in nx.single_source_shortest_path_length(G,v,cutoff=d) if u!=v)
    belonging={ids[v]:g for g,S in enumerate(groups) for v in S}
    groupmask=[sum(1<<ids[v] for v in S) for S in groups]
    opts=[[] for _ in range(n)]
    for i in range(n):
        higher=[j for j in range(i+1,n) if adj[i]>>j&1]
        for a in range(k):
            for T in combinations(higher,a):
                C=(i,)+T
                if any(not (adj[u]>>v&1) for u,v in combinations(C,2)):
                    continue
                mask=sum(1<<x for x in C)
                l=k-len(C)
                if l==0:
                    opts[i].append((mask,-1,0))
                elif i in belonging and mask&groupmask[belonging[i]]==mask:
                    opts[i].append((mask,belonging[i],l))
    @lru_cache(None)
    def pure(l):
        return factorial(l)//(factorial(k)**(l//k)*factorial(l//k)) if l%k==0 else 0
    @lru_cache(None)
    def rec(mask,remaining):
        if mask==0:
            return prod(pure(x) for x in remaining)
        i=(mask&-mask).bit_length()-1
        ans=0
        for block,g,l in opts[i]:
            if mask&block!=block:
                continue
            if g<0:
                ans+=rec(mask^block,remaining)
            elif remaining[g]>=l:
                new=remaining[:g]+(remaining[g]-l,)+remaining[g+1:]
                ans+=comb(remaining[g],l)*rec(mask^block,new)
        return ans
    return rec((1<<n)-1,(m,)*len(groups))


def core_graph(H,d):
    G=nx.Graph();G.add_nodes_from(H)
    e=2*(d//2); roots=[]; groups=[]
    for i,(u,v) in enumerate(H.edges):
        path=[u]+[('root',i,j) for j in range(e-1)]+[v]
        nx.add_path(G,path); roots.extend(path[1:-1])
    for v in roots:
        S=[v]+[(v,'stem',j) for j in range(d-1)]
        nx.add_path(G,S);groups.append(S)
    return G,groups


def recover(H,k,d):
    G,groups=core_graph(H,d); g=len(groups)
    r=(-d)%k; h=d-(d+r)//k; D=g*h
    values=[]
    for M in range(h,h+D+1):
        m=k*M+r
        actual=count_compressed(G,k,d,groups,m)
        ratio=Fraction(factorial(k)**M*factorial(M),factorial(m))**g
        values.append(actual*ratio)
    for _ in range(D):
        values=[b-a for a,b in zip(values,values[1:])]
    leading=values[0]/factorial(D)
    C=Fraction(factorial(k)**h,factorial(k-1)**d)**g
    recovered=leading/C
    want=count_compressed(H,k,1)
    assert recovered==want,(k,d,recovered,want)
    return D+1,want


def main():
    cases=[]
    for d in range(2,6): cases.append((nx.complete_graph(2),2,d))
    for H in (nx.path_graph(4),nx.cycle_graph(4),nx.complete_graph(4)):
        cases.append((H,2,2))
    for d in (2,3):
        for H in (nx.path_graph(3),nx.complete_graph(3)):
            cases.append((H,3,d))
    cases.extend([(nx.path_graph(4),4,2),(nx.complete_graph(4),4,2)])
    total=0
    for H,k,d in cases:
        q,want=recover(H,k,d);total+=q
        print(f'PASS k={k} d={d} |H|={len(H)} edges={H.number_of_edges()} evaluations={q} factor count={want}',flush=True)
    print(f'PASS {len(cases)} interpolation instances, {total} exact counting queries')

if __name__=='__main__':main()

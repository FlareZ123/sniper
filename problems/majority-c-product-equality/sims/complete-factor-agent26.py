#!/usr/bin/env python3
"""Direct product subset partition regressions for complete-factor bounds."""
from functools import lru_cache
import random
import networkx as nx

def oracle(G,m):
    n=len(G);N=n*m;H=nx.cartesian_product(nx.convert_node_labels_to_integers(G),nx.complete_graph(m))
    labels={v:v[0]*m+v[1] for v in H};A=[0]*N
    for u,v in H.edges():
        i,j=labels[u],labels[v];A[i]|=1<<j;A[j]|=1<<i
    q=[(a.bit_count()+1)//2 for a in A];opts=[[] for _ in A]
    pure=[];small=0;valid=0
    def bits(S):
        while S:
            x=S&-S;S^=x;yield x.bit_length()-1
    full=(1<<N)-1
    for S in range(1,full+1):
        vs=list(bits(S))
        if any((A[v]&S).bit_count()<q[v] for v in vs):continue
        valid+=1;size=len(vs);supp={v//m for v in vs}
        if len(supp)==1 and size<m:pure.append(S)
        elif len(supp)>=2:
            assert size>=m
            if size==m:
                small+=1;ds=[G.degree(v) for v in supp]
                assert (len(supp)==2 and m%2==0 and ds==[1,1]) or (len(supp)==m and all(d==m-1 for d in ds))
        opts[(S&-S).bit_length()-1].append(S)
    @lru_cache(None)
    def f(S):
        if not S:return 0
        return max((1+f(S^T) for T in opts[(S&-S).bit_length()-1] if S&T==T),default=-10000)
    for S in pure:assert f(full^S)<0
    return f(full),valid,len(pure),small

def tests():
    rng=random.Random(261201);count=0;formula=0;strict=0;valid=0;pure=0;small=0
    gs=[G for G in nx.graph_atlas_g() if 1<=len(G)<=5 and nx.is_connected(G)]
    gs.extend(rng.sample([G for G in nx.graph_atlas_g() if len(G)==6 and nx.is_connected(G)],25))
    for G in gs:
        G=nx.convert_node_labels_to_integers(G);n=len(G);D=max(dict(G.degree()).values())
        base,*_=oracle(G,1)
        for m in range(1,min(6,16//n+1)):
            val,v,p,s=oracle(G,m);count+=1;valid+=v;pure+=p;small+=s
            assert val<=n and (val==n)==(D<=m-1),(list(G.edges()),m,val,D)
            B=[u for u in G if G.degree(u)>=m];K=G.subgraph(B)
            bound=n-len(B)+len(nx.max_weight_matching(K,maxcardinality=True))
            if D<=m+1:
                assert val>=bound
                if not any(nx.triangles(K).values()):
                    assert val==bound,(list(G.edges()),m,val,bound)
                    formula+=1
                if m>=3 and n>1:assert val>base;strict+=1
            if m>=3 and any(1<=G.degree(u)<=m-1 for u in G):assert val>base
    print('PASS',count,'product values',formula,'formula cases',strict,'strict cases',valid,'feasible subsets',pure,'partial pure exclusions',small,'mixed minimum classes')
if __name__=='__main__':tests()

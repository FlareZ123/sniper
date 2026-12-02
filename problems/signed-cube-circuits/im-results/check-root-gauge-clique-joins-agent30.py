#!/usr/bin/env python3
"""Exact replay of rooted clique-join lifting and threshold circuit construction."""
from fractions import Fraction as Q
from itertools import combinations, product
from random import Random
import networkx as nx
from importlib.machinery import SourceFileLoader
from pathlib import Path
# Companion file contains exact half-graph port routine and missing-row rank checker.
path=Path(__file__).with_name('check-antichain-split-modules-agent30.py')
if not path.exists():path=Path(__file__).with_name('antichain-check.py')
M=SourceFileLoader('antichain',str(path)).load_module()
put,get,check,clique_port=M.put,M.get,M.check,M.clique_port


def join_lift(P,R,b,w,components):
    """P components each (vertex list, root, pinned circuit or None for clique).
    Return a full-support circuit on (H[P] union {b}) join K[R], sole survivor b.
    """
    W=sum(w.values());L=[sum(w[i] for i in C)/w[a] for C,a,u in components]
    j=min(range(len(L)),key=lambda i:L[i]);C0,a0,u0=components[j]
    k=(1+len(R))//2;A=[a0]+R[:k-1];B=R[k-1:2*k-1];anchor=B[-1]
    d=w[anchor];lam=L[j]/d;y={}
    for i,a in enumerate(A):
        for h,c in enumerate(B):
            if i+h>=k-1:put(y,a,c,lam)
    for i,(C,a,u) in enumerate(components):
        z=L[i]/d
        if i!=j:put(y,a,anchor,z)
        if u is None:
            if len(C)>=2:
                u,_=clique_port([x for x in C if x!=a],a,w,{x:Q(1) for x in C if x!=a},z)
            else:u={}
        y.update(u)
    D={i:sum(w[j]*get(y,i,j) for j in P+R) for i in P+R}
    assert all(D[i]==1 for i in P)
    assert len({D[i] for i in R})==len(R) and all(D[i]!=1 for i in R)
    v={}
    for i,j in combinations(P+R,2):
        z=W/w[b]*(get(y,i,j)-(D[i]-D[j])/W)
        if z:put(v,i,j,z)
    for i in R:put(v,i,b,(1-D[i])/w[b])
    return v


def construct(F,w):
    """Recursive singleton-branch universal clique class, including thresholds.
    Complete graphs used only as auxiliary components, not returned as circuits.
    """
    V=sorted(F);w={i:w[i] for i in V}
    if len(V)==1:return {},V[0]
    if len(V)==2 and F.has_edge(*V):
        a,b=V;v={};put(v,a,b,1/w[b]);return v,b
    R=[i for i in V if F.degree(i)==len(V)-1];P0=[i for i in V if i not in R]
    assert R and P0
    b=next(i for i in P0 if F.subgraph(P0).degree(i)==0)
    P=[i for i in P0 if i!=b];components=[]
    for C0 in nx.connected_components(F.subgraph(P)):
        C=sorted(C0);G=F.subgraph(C)
        if G.number_of_edges()==len(C)*(len(C)-1)//2:components.append((C,C[0],None))
        else:
            u,a=construct(G,w);components.append((C,a,u))
    v=join_lift(P,R,b,w,components)
    return v,b


def check_instance(F,w):
    for C0 in nx.connected_components(F):
        C=sorted(C0);G=F.subgraph(C);ww={i:w[i] for i in C}
        if len(C)>=3 and G.number_of_edges()==len(C)*(len(C)-1)//2:continue
        v,b=construct(G,ww);check(G,ww,v,set(C)-{b})


def make_threshold(bits):
    F=nx.Graph();F.add_node(0)
    for i,x in enumerate(bits,1):
        F.add_node(i)
        if x:F.add_edges_from((i,j) for j in range(i))
    return F


def main():
    rng=Random(317);count=0
    for n in range(1,11):
        for bits in product(range(2),repeat=n-1):
            F=make_threshold(bits);w={i:Q(1+(i*i+5*i)%13) for i in F};check_instance(F,w);count+=1
    # Universal-clique joins of several clique components of arbitrary sizes and isolates.
    for _ in range(250):
        sizes=[rng.randrange(1,7) for _ in range(rng.randrange(1,5))];r=rng.randrange(1,7)
        F=nx.Graph();start=0
        for k in sizes:
            C=list(range(start,start+k));F.add_nodes_from(C);F.add_edges_from(combinations(C,2));start+=k
        b=start;F.add_node(b);R=list(range(b+1,b+1+r));F.add_nodes_from(R);F.add_edges_from(combinations(R,2));F.add_edges_from(product(range(b+1),R));w={i:Q(rng.randrange(1,31)) for i in F}
        check_instance(F,w);count+=1
    # Nested joins where P includes already noncomplete rooted components.
    for _ in range(120):
        Gs=[]
        for j in range(rng.randrange(1,4)):
            n=rng.randrange(3,10);bits=[rng.randrange(2) for _ in range(n-2)]+[1];Gs.append(make_threshold(bits))
        F=nx.disjoint_union_all(Gs);b=len(F);F.add_node(b);R=list(range(b+1,b+1+rng.randrange(1,5)));F.add_nodes_from(R);F.add_edges_from(combinations(R,2));F.add_edges_from(product(range(b+1),R));w={i:Q(rng.randrange(1,31)) for i in F}
        check_instance(F,w);count+=1
    print('PASS',count,'threshold and recursive clique-join constructions')
if __name__=='__main__':main()

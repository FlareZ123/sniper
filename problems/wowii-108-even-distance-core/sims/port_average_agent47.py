#!/usr/bin/env python3
"""Finite diagnostics of the averaged reciprocal-port bound; requires NetworkX.
The proof is analytic; no finite enumeration is a premise.
"""
from collections import Counter
from fractions import Fraction
from random import Random
import networkx as nx
from port_deficit_agent47 import maximum_independent, port_family


def check(G,I,max_packings=20000):
    I=list(I)
    dist=dict(nx.all_pairs_shortest_path_length(G))
    E={v:{w for w in G if dist[v][w]%2==0} for v in G}
    M=max(map(len,E.values()))
    P=nx.Graph(); P.add_nodes_from(I)
    P.add_edges_from((v,w) for v in I for w in E[v] if w in I and w!=v)
    Cmp=nx.complement(P)
    packs=[]; r=0
    for R in nx.find_cliques(Cmp):
        if len(R)>r: r=len(R); packs=[]
        if len(R)==r:
            if len(packs)<max_packings: packs.append(R)
            else: packs.append(None); break
    if None in packs:return False
    a=len(I);s=M-r+1;delta=r*s-a
    assert delta>=0
    if r<2:return True
    mu=min(g*(g-1)+(r-1-g)*(s-1) for g in range(1,r))
    # Fix globally reciprocal geodesics, independent of the sampled packing.
    port={}
    for i,x in enumerate(I):
        for y in I[i+1:]:
            if y not in E[x]:
                path=nx.shortest_path(G,x,y)
                port[x,y]=path[-2];port[y,x]=path[1]
    O_total=B_total=S2_total=N2_total=external_total=roots_external_total=0
    for R in packs:
        C={x:{y for y in I if E[y]&set(R)=={x}} for x in R}
        e={x:s-len(E[x]&set(I)) for x in R}
        O=sum(len(E[x]&set(I)) for x in R)-a
        assert sum(e.values())==delta-O
        X={x:E[x]-set(I)-{port[x,y] for y in R if x!=y} for x in R}
        assert all(len(X[x])<=e[x] for x in R)
        B=S2=N2=0
        for x in R:
            S=Counter()
            for y in R:
                if x==y:continue
                count=Counter(port[x,z] for z in C[y])
                for z,n in count.items():
                    if z!=port[x,y]:
                        assert z in X[x]
                        B+=n;S[z]+=n;N2+=n*n
            S2+=sum(n*n for n in S.values())
        external=sum(len((E[y]&set(I))-C[x]) for x in R for y in C[x])
        root_external=sum(len((E[x]&set(I))-C[x]) for x in R)
        assert root_external<=2*O
        assert S2-N2<=r*external
        assert B<=s*(delta-O)
        assert r*mu<=r*delta+(r-2)*O+B
        B_total+=B;O_total+=O;S2_total+=S2;N2_total+=N2
        external_total+=external;roots_external_total+=root_external
    n=len(packs)
    assert 2*N2_total<=s*B_total
    assert external_total<=s*roots_external_total
    assert S2_total*2<=s*B_total+4*r*s*O_total
    assert B_total**2<=(n*delta-O_total)*S2_total
    assert 2*B_total**2<=(n*delta-O_total)*(s*B_total+4*r*s*O_total)
    return True


def main():
    n=0
    for G in nx.graph_atlas_g():
        if len(G) and nx.is_connected(G):
            if check(G,maximum_independent(G)):n+=1
    print('atlas',n,'PASS')
    rng=Random(47108);n=0
    for k in range(4,23):
        for j in range(12):
            G=nx.gnp_random_graph(k,rng.uniform(.03,.85),seed=rng.randrange(2**32))
            if nx.is_connected(G) and check(G,maximum_independent(G)):n+=1
    print('connected random',n,'PASS')
    n=0
    for k in range(2,6):
        for t in range(2,6):
            for matching in [False,True]:
                G,I=port_family(k,t,matching)
                if check(G,I):n+=1
    print('port families',n,'PASS')
    assert Fraction(32,3375)-Fraction(43,375)**2/72>0
    assert Fraction(118,729)<Fraction(181,1000)
    assert Fraction(5,32)<Fraction(181,1000)


if __name__=='__main__':main()

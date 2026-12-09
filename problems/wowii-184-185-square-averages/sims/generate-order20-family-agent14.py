#!/usr/bin/env python3
"""Generate 68 analytic order-20 WOWII 185 counterexample types and match search logs."""
from itertools import combinations, combinations_with_replacement, product
from collections import Counter, defaultdict
import networkx as nx
import re,sys

def arm_types(k):
    return [(a,b,k-a-b,e) for a in range(1,k) for b in range(a,k-a+1) for e in range(2)]

def graph(d,T,U):
    G=nx.Graph();G.add_nodes_from(range(20));G.add_edges_from((0,j) for j in range(1,6));G.add_edges_from(product((1,2),(3,4)))
    nxt=6
    for (a,b,c,e),(s,t) in zip((T,U),((1,2),(3,4))):
        if e:G.add_edge(s,t)
        V=list(range(nxt,nxt+a+b+c));nxt+=len(V)
        G.add_edges_from(combinations(V,2))
        G.add_edges_from((s,v) for v in V[:a]+V[a+b:])
        G.add_edges_from((t,v) for v in V[a:])
    assert nxt+d-1==20
    G.add_edges_from(combinations([5]+list(range(nxt,20)),2))
    return G

def family():
    for d,p,q in ((7,4,4),(8,3,4)):
        pairs=combinations_with_replacement(arm_types(p),2) if p==q else product(arm_types(p),arm_types(q))
        for T,U in pairs:yield (d,T,U),graph(d,T,U)

def main():
    groups=defaultdict(list);count=0
    for t,G in family():
        F=nx.complement(nx.power(G,2));assert F.number_of_edges()==96 and sum(bool(k) for _,k in F.degree)==19
        assert [v for v in G if nx.eccentricity(G,v)==2]==[0]
        key=nx.weisfeiler_lehman_graph_hash(G,iterations=5)
        assert all(not nx.is_isomorphic(G,H) for _,H in groups[key]),t
        groups[key].append((t,G));count+=1
    assert count==68
    found=Counter();lines=0
    for path in sys.argv[1:]:
        with open(path) as f:
            for line in f:
                if not line.startswith('GRAPH'):continue
                m=re.fullmatch(r'GRAPH n=20 raw=4 e=96 m=19 gamma=6 b=8 edges=(.*)\s*',line)
                assert m,line
                G=nx.Graph();G.add_nodes_from(range(20));G.add_edges_from(tuple(map(int,e.split(','))) for e in m.group(1).split())
                k=nx.weisfeiler_lehman_graph_hash(G,iterations=5)
                hits=[t for t,H in groups[k] if nx.is_isomorphic(G,H)]
                assert len(hits)==1,(path,line,hits)
                found[hits[0]]+=1;lines+=1
    print('Analytic family:',count,'pairwise nonisomorphic types')
    if sys.argv[1:]: print('All',lines,'search graphs matched, covering',len(found),'of 68 types')
    for d,p,q in ((7,4,4),(8,3,4)):
        print('d=',d,'arm sizes',p,q,'types matched',sum(t[0]==d for t in found))
if __name__=='__main__':main()

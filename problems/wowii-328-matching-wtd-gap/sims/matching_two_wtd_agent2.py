#!/usr/bin/env python3
"""WOWII 328: exact matching-two classification and minimum counterexamples."""
from itertools import combinations
import networkx as nx


def td_sizes(g):
    g=nx.convert_node_labels_to_integers(g)
    N=[sum(1<<v for v in g[u]) for u in g]
    result=set()
    for mask in range(1,1<<len(g)):
        if all(x&mask for x in N):
            witnesses=0
            for x in N:
                s=x&mask
                if not s&(s-1):
                    witnesses|=s
            if witnesses==mask:
                result.add(mask.bit_count())
    return result


def cover_two(a,b,c,edge):
    g=nx.Graph();g.add_nodes_from((0,1))
    if edge:g.add_edge(0,1)
    for i in range(a):g.add_edge(0,len(g))
    for i in range(b):g.add_edge(1,len(g))
    for i in range(c):
        u=len(g);g.add_edges_from(((0,u),(1,u)))
    return g


def triangle_branch(n,j):
    g=nx.complete_graph(range(1,4));g.add_node(0)
    g.add_edges_from((0,v) for v in range(1,j+1))
    g.add_edges_from((0,v) for v in range(4,n))
    return g


def mu(g):return len(nx.max_weight_matching(g,maxcardinality=True))


def classify(g):
    for a,b in combinations(g,2):
        R=set(g)-{a,b}
        if not g.subgraph(R).number_of_edges():
            X={v for v in R if set(g[v])=={a}}
            Y={v for v in R if set(g[v])=={b}}
            Z=R-X-Y
            return not g.has_edge(a,b) and bool(X and Y and Z)
    for u in g:
        H=g.copy();H.remove_node(u)
        comps=[C for C in nx.connected_components(H) if len(C)>1]
        if len(comps)==1 and len(comps[0])==3 and H.subgraph(comps[0]).number_of_edges()==3:
            return len(set(g[u])&comps[0])==1
    raise AssertionError('no structure')


def gap_extremizer(k,n):
    g=nx.Graph();g.add_node(0)
    for _ in range(k-1):
        a=len(g);b=a+1;g.add_edges_from(((0,a),(0,b),(a,b)))
    v=len(g);g.add_edge(0,v)
    while len(g)<n:g.add_edge(v,len(g))
    return g


def windmill(k):
    g=nx.Graph();g.add_node(0)
    for _ in range(k):
        a=len(g);b=a+1;g.add_edges_from(((0,a),(0,b),(a,b)))
    return g


def main():
    atlas=count=0;small=[];gap_checks=0
    for g in nx.graph_atlas_g():
        if len(g)<2 or not nx.is_connected(g):continue
        k=mu(g);sizes=td_sizes(g)
        assert max(sizes)<=2*k
        if k>=2 and max(sizes)-min(sizes)==2*k-2:
            assert nx.is_isomorphic(g,gap_extremizer(k,len(g))) or nx.is_isomorphic(g,windmill(k))
            assert sizes=={2,2*k}
            gap_checks+=1
    for g in nx.graph_atlas_g():
        if len(g)>=6 and nx.is_connected(g) and mu(g)==2:
            assert (len(td_sizes(g))>1)==classify(g)
            atlas+=1
    for n in range(6,13):
        for a in range(n-1):
            for b in range(n-1-a):
                c=n-2-a-b
                for edge in (False,True):
                    g=cover_two(a,b,c,edge)
                    if not nx.is_connected(g) or mu(g)!=2:continue
                    bad=not edge and bool(a and b and c)
                    assert (len(td_sizes(g))>1)==bad
                    if bad and n==8 and a<=b:small.append(g)
                    count+=1
        for j in (1,2,3):
            g=triangle_branch(n,j)
            assert mu(g)==2 and (len(td_sizes(g))>1)==(j==1)
            if n==8 and j==1:small.append(g)
            count+=1
    assert len(small)==7
    assert all(not nx.is_isomorphic(g,h) for g,h in combinations(small,2))
    for k in range(2,5):
        for n in range(4*k,19):
            g=gap_extremizer(k,n)
            assert mu(g)==k and td_sizes(g)=={2,2*k}
            gap_checks+=1
    print(f'PASS: {atlas} matching-two atlas classes, {count} structural instances, 7 distinct minimum counterexamples; {gap_checks} extremal-gap cases')


if __name__=='__main__':main()

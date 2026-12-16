#!/usr/bin/env python3
"""Literal spaced-port core / three-terminal ring completion.
The unbounded correctness argument is analytic. No nonstandard dependencies.
Run from the same directory as synchronized_cubic54.py.
"""
from itertools import combinations
import sys
sys.setrecursionlimit(100000)
from synchronized_cubic54 import (CAP_EDGES, CAP_SET, normalized_edges,
    connected_even_input, lift, adjlist, bridgeless, two_dominating, exhaustive_mis,
    core_mis)

POLE_EDGES=[e for e in CAP_EDGES if e!=(4,7)]
CLOSED_POLE=POLE_EDGES+[(4,15),(7,15),(14,15)]


def spaced_core(n, edges):
    edges=normalized_edges(n,edges)
    d=[0]*n
    for u,v in edges:d[u]+=1;d[v]+=1
    graph_edges=[];cycles=[];rewards=[];ports={};next_vertex=0
    def edge(u,v):graph_edges.append(tuple(sorted((u,v))))
    for v in range(n):
        # One port per four consecutive cyclic positions. There are
        # 2d+1 true slots and two false slots, hence 2d+3 slots.
        t=2*d[v]+1;L=4*(t+2)
        for c in range(2):
            cycle=list(range(next_vertex,next_vertex+L));next_vertex+=L
            cycles.append(cycle)
            for i in range(L):edge(cycle[i],cycle[(i+1)%L])
            ports[v,c,1]=iter(cycle[0:4*t:4])
            ports[v,c,0]=iter([cycle[4*t+1],cycle[4*(t+1)+1]])
        reward=next_vertex;next_vertex+=1;rewards.append(reward)
        def port(c,b):return next(ports[v,c,b])
        edge(port(0,1),port(1,0));edge(port(0,0),port(1,1))
        edge(reward,port(0,0));edge(reward,port(1,0))
    for u,v in edges:
        for a in range(2):
            for b in range(2):
                edge(next(ports[u,a,1]),next(ports[v,b,1]))
    assert next_vertex==32*len(edges)+25*n
    return next_vertex,normalized_edges(next_vertex,graph_edges),cycles,rewards


def ring_complete(n,edges):
    d=[0]*n
    for u,v in edges:d[u]+=1;d[v]+=1
    deficit=[v for v in range(n) if d[v]==2]
    assert all(x in (2,3) for x in d) and len(deficit)>=3
    D=len(deficit)
    new=list(edges);fixed=set()
    for i,a in enumerate(deficit):
        p=n+15*i;q=n+15*((i+1)%D)
        new.extend((p+u,p+v) for u,v in POLE_EDGES)
        new.extend([(p+4,q+7),(a,p+14)])
        fixed.update(p+v for v in CAP_SET)
    N=n+15*D
    return N,normalized_edges(N,new),fixed


def three_edge_connected(n,edges):
    """Direct test: for each edge remove it and test for bridges.
    Connected with >=3 edges; every <=2 edge deletion must stay connected.
    Only the finite diagnostic uses this O(m(n+m)) method.
    """
    return len(edges)>=3 and all(bridgeless(n,edges[:i]+edges[i+1:]) for i in range(len(edges)))


def main():
    a,old=exhaustive_mis(15,CAP_EDGES)
    b,after=exhaustive_mis(15,POLE_EDGES)
    assert a==b==6 and old==[frozenset(CAP_SET)]
    assert len(after)==13 and all(4 in S and (S==CAP_SET or 7 in S) for S in after)
    assert three_edge_connected(16,CLOSED_POLE)
    print('pole: exhaustive 32768 masks each, maxima 1/13; closure 3-edge-connected')
    # Exact core maxima through order three. Space increases run time, so
    # use all inputs through two plus the connected order-three path and triangle.
    tests=nodes=0
    for q in range(4):
        pairs=list(combinations(range(q),2))
        for mask in range(1<<len(pairs)):
            if q==3 and mask not in (3,7):continue
            E=[e for i,e in enumerate(pairs) if mask>>i&1]
            alpha,mis=exhaustive_mis(q,E)
            n,F,cycles,rewards=spaced_core(q,E)
            opt=alpha+sum(len(c)//2 for c in cycles)
            actual_alpha,actual,nn=core_mis(n,F,cycles,rewards,opt)
            assert actual_alpha==opt and set(actual)=={frozenset(lift(S,cycles,rewards)) for S in mis}
            assert all(two_dominating(S,adjlist(n,F)) for S in actual)
            tests+=1;nodes+=nn
    print('exact literal spaced core instances',tests,'branch nodes',nodes)
    # All labelled inputs through order four; verify all lifted maxima and
    # explicitly test every pair of edge removals on the smallest completion.
    # Larger finite inputs checked for structural prerequisites and lifts only.
    mapped=graphs=cuts=0
    for q in range(5):
        pairs=list(combinations(range(q),2))
        for mask in range(1<<len(pairs)):
            E=[e for i,e in enumerate(pairs) if mask>>i&1]
            alpha,mis=exhaustive_mis(q,E)
            p,G,r=connected_even_input(q,E)
            n,F,cycles,rewards=spaced_core(p,G)
            ac=adjlist(n,F);d=[len(a) for a in ac]
            assert bridgeless(n,F) and all(x in (2,3) for x in d)
            assert all(sum(d[w]==3 for w in ac[v])<=1 for v in range(n) if d[v]==3)
            N,H,fixed=ring_complete(n,F);a=adjlist(N,H)
            assert N==392*len(G)+310*p and all(len(x)==3 for x in a)
            if q==0: # exact low-link repeated-edge deletion on the smallest completed instance
                assert three_edge_connected(N,H);cuts+=1
            for S in mis:
                S2=set(S)|set(range(q,q+r))
                T=lift(S2,cycles,rewards)|fixed
                assert len(T)==alpha+r+sum(len(c)//2 for c in cycles)+len(fixed)
                assert two_dominating(T,a)
                mapped+=1
            graphs+=1
    print('completed labelled inputs',graphs,'mapped maxima',mapped,'literal 3-edge-connectivity tests',cuts,'PASS')

if __name__=='__main__':main()

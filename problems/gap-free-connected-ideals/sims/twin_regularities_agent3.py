#!/usr/bin/env python3
"""Exact F2 twin recurrence diagnostics and integral sharp-family cycle checks."""
from collections import Counter
from itertools import combinations
import random
import networkx as nx
from packing_regularities_agent3 import neighbors, components, R, bettis


def twin_checks():
    rng=random.Random(3107)
    tests=0
    for n in range(2,7):
        for trial in range(18):
            G=nx.empty_graph(n)
            p=rng.choice((.2,.4,.6,.8))
            G.add_edges_from((i,j) for i,j in combinations(range(n),2) if rng.random()<p)
            y=rng.randrange(n)
            for adjacent in (False,True):
                H=G.copy()
                x=n
                H.add_node(x)
                H.add_edges_from((x,v) for v in G[y])
                if adjacent:H.add_edge(x,y)
                a=neighbors(H)
                W=(1<<(n+1))-1
                for t in range(3,n+2):
                    predicted=R(a,W^(1<<x),t)
                    for L in combinations([i for i in range(n) if i!=y],t-2):
                        C=(1<<x)|sum(1<<i for i in L)
                        if len(tuple(components(a,C)))!=1:continue
                        A=W&~C&~(1<<y)
                        for i in (x,)+L:A &= ~a[i]
                        predicted=max(predicted,t-1+R(a,A,t))
                    actual=R(a,W,t)
                    assert actual==predicted,(n,trial,adjacent,t,predicted,actual)
                    tests+=1
    return tests


def boundary(c):
    d=Counter()
    for face,coef in c.items():
        for j in range(len(face)):
            d[face[:j]+face[j+1:]] += coef*(-1 if j&1 else 1)
    return {f:v for f,v in d.items() if v}


def sharp_family(b):
    m=2*b+1
    # Crosspolytope facets written in increasing column order.
    chain={}
    for s in range(b+1,m+1):
        for S in combinations(range(m),s):
            X=set(S)
            face=tuple(2*i+int(i not in X) for i in range(m))
            chain[face]=(-1)**(m-s)
    cycle=boundary(chain)
    assert cycle and not boundary(cycle)
    assert len(cycle)==m*__import__('math').comb(2*b,b)
    for face,coef in cycle.items():
        assert len(face)==2*b and sum(v&1 for v in face)==b
        assert len({v//2 for v in face})==2*b and abs(coef)==1
    return len(cycle)


def main():
    print('twin formula checks:',twin_checks())
    print('sharp-family integral cycle support:',[(b,sharp_family(b)) for b in range(1,7)])

if __name__=='__main__':main()

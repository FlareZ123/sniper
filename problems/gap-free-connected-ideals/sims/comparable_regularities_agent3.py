#!/usr/bin/env python3
"""Finite diagnostics for exact comparable-neighborhood recurrence."""
from packing_regularities_agent3 import neighbors, components, R
from itertools import combinations
import networkx as nx
import random

def predicted(a,x,y,t):
    n=len(a);W=(1<<n)-1
    assert (a[y]&~((1<<x)|a[x]))==0
    ans=max(R(a,W&~(1<<x),t),R(a,W&~(1<<y),t))
    others=[v for v in range(n) if v not in (x,y)]
    for C0 in combinations(others,t-2):
        C=(1<<x)|sum(1<<v for v in C0)
        if len(tuple(components(a,C)))!=1 or not (a[y]&C):continue
        A=W&~C
        for v in range(n):
            if C>>v&1:A&=~a[v]
        ans=max(ans,t-1+R(a,A,t))
    return ans

def test():
    rng=random.Random(3107);ct=0;strict=0
    for n in range(3,8):
        for trial in range(35):
            x,y=0,1;G=nx.Graph();G.add_nodes_from(range(n));p=rng.random()
            for i,j in combinations(range(2,n),2):
                if rng.random()<p:G.add_edge(i,j)
            if rng.randrange(2):G.add_edge(x,y)
            for v in range(2,n):
                state=rng.randrange(3)
                if state>=1:G.add_edge(x,v)
                if state==2:G.add_edge(y,v)
            a=neighbors(G);W=(1<<n)-1
            for t in range(3,n+1):
                z=predicted(a,x,y,t);truth=R(a,W,t)
                assert z==truth,(G.edges(),t,z,truth)
                ct+=1;strict+=int((a[x]&~(1<<y))!=(a[y]&~(1<<x)))
    print('PASS',ct,'comparable-neighborhood recurrences;',strict,'strict')
if __name__=='__main__':test()

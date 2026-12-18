#!/usr/bin/env python3
"""Exhaustive K5 quotient exception for square-factor domination theorem."""
from itertools import combinations,product
from collections import Counter

pairs=list(combinations(range(5),2))
def graph(orientation):
    out=[[] for _ in range(5)];inc=[[] for _ in range(5)]
    for (i,j),b in zip(pairs,orientation):
        if b:i,j=j,i
        out[i].append(j);inc[j].append(i)
    if any(len(x)!=2 for x in out+inc):return None
    adj=[set() for _ in range(20)]
    def add(u,v):
        assert v not in adj[u] and u!=v
        adj[u].add(v);adj[v].add(u)
    for i in range(5):
        for a,b in product((0,1),(2,3)):add(4*i+a,4*i+b)
    for i in range(5):
        for a,j in enumerate(out[i]):
            b=inc[j].index(i)
            add(4*i+a,4*j+2+b)
    assert all(len(x)==3 for x in adj)
    return adj

def witness(adj):
    cover=[sum(1<<j for j in {i}|ns) for i,ns in enumerate(adj)]
    target=(1<<len(adj))-1
    for D in combinations(range(len(adj)),6):
        w=0
        for i in D:w|=cover[i]
        if w==target:return D
    return None

def main():
    count=0
    for orientation in product((0,1),repeat=len(pairs)):
        adj=graph(orientation)
        if adj is None:continue
        count+=1
        D=witness(adj)
        assert D is not None,orientation
        print('orientation',''.join(map(str,orientation)),'dominating set',D)
    assert count==24,count
    print('K5_QUOTIENT_PASS',count,'labelled regular tournaments')
if __name__=='__main__':main()

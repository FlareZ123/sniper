#!/usr/bin/env python3
"""Literal independent-set and degree-(2k-1) monomial certificates."""
from itertools import combinations

def graph(d):
    n=3+6*d
    edges={(0,1),(1,2),(0,2)}
    for t in range(3):
        for i in range(d):
            u=3+2*(d*t+i);v=u+1
            edges.update({(t,u),(t,v),(u,v)})
    return n,edges

def check(d):
    n,E=graph(d)
    adj=[0]*n
    for u,v in E:
        adj[u]|=1<<v;adj[v]|=1<<u
    edges=[(1<<u)|(1<<v) for u,v in E]
    allv=(1<<n)-1
    best_i=best_v=n+1
    # Search all independent sets via recursive include/exclude with conflict.
    def visit(remaining,B,N):
        nonlocal best_i,best_v
        if not remaining:
            if B|N==allv:best_i=min(best_i,B.bit_count())
            if all(N&e for e in edges):best_v=min(best_v,B.bit_count())
            return
        bit=remaining&-remaining;i=bit.bit_length()-1
        visit(remaining^bit,B,N)
        visit((remaining^bit)&~adj[i],B|bit,N|adj[i])
    visit(allv,0,0)
    assert best_i==best_v==2*d+1,(d,best_i,best_v)
    # Verify an edge-pair divides x*abc, for each variable x.
    for x in range(n):
        exponent=[int(i<3)+int(i==x) for i in range(n)]
        assert any(all(int(i in e)+int(i in f)<=exponent[i] for i in range(n))
                   for e in E for f in E)
    for k in range(2,101):
        a=[int(i<3)+(k-2)*int(i<2) for i in range(n)]
        assert sum(a)==2*k-1
    return n,len(E),best_v
if __name__=="__main__":
    for d in (1,2,3,4):
        print("PASS",d,check(d))

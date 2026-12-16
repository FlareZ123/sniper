#!/usr/bin/env python3
"""Exact standalone witness for alpha-six golden-ratio root (Agent 4)."""
from itertools import combinations

BLOCKS = (((6,9),(7,12),(7,12)), ((23,8),(33,260)),
          ((4,0),(13,38)), ((8,16),))
PADDING = 2275
N = 2376
A = 1296

def mul(a,b):
    c = [0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):
            c[i+j] += x*y
    while len(c)>1 and not c[-1]:
        c.pop()
    return c

def check():
    adj = []
    p = [1]+[0]*6
    for block in BLOCKS:
        start = len(adj)
        q = [1]
        for n,e in block:
            assert 0<=e<=n*n//4
            s = len(adj)
            adj.extend([0]*n)
            edges = [(i,j) for i in range(s,s+n//2)
                     for j in range(s+n//2,s+n)][:e]
            assert len(edges)==e
            for i,j in edges+[(i,j) for i in range(start,s) for j in range(s,s+n)]:
                adj[i] |= 1<<j
                adj[j] |= 1<<i
            q = mul(q,[1,n,e])
        for k in range(1,len(q)):
            p[k] += q[k]
    adj.extend([0]*PADDING)
    p[1] += PADDING
    assert len(adj)==N and p==mul([1,0,3,0,1],[1,N,A])
    # Independent check: enumerate cliques of the explicitly constructed graph.
    counts=[0]*7
    def dfs(s,k):
        counts[k]+=1
        while s:
            bit=s&-s
            s^=bit
            dfs(s&adj[bit.bit_length()-1],k+1)
    dfs((1<<N)-1,0)
    assert counts==p
    print("EXACT PASS",N,p)
if __name__=="__main__":
    check()

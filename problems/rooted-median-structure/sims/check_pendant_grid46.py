#!/usr/bin/env python3
"""Literal graph verification of the sharp 70-vertex C4 pendant host.

Usage: python3 check_pendant_grid46.py [--all]
--all enumerates all 7^4 independent positions of the four tag fibers.
The lower bound and exhaustive equality classification are analytic.
"""
from collections import deque
from itertools import product
import sys

# Three endpoint roots 0,1,2; two middles per consecutive root pair.
EDGES = ((0,3),(3,1),(0,4),(4,1),(1,5),(5,2),(1,6),(6,2))
CHAINS = ((0,3,1,5,2),(0,4,1,6,2))

def graph(positions):
    g = [set() for _ in range(70)]
    def edge(u,v):
        g[u].add(v)
        g[v].add(u)
    def core(a,b):
        return 7*a+b
    for a,b in product(range(7),repeat=2):
        for u,v in EDGES:
            if a==u:
                edge(core(a,b),core(v,b))
            if b==u:
                edge(core(a,b),core(a,v))
    for t,pos in enumerate(positions):
        factor,which=divmod(t,2)
        for j,c in enumerate(CHAINS[which]):
            u=49+5*t+j
            edge(u,core(c,pos) if factor==0 else core(pos,c))
            if j:
                edge(u,u-1)
    edge(69,core(0,0))
    return g

def distances(g):
    out=[]
    for s in range(len(g)):
        d=[-1]*len(g)
        d[s]=0
        q=deque([s])
        while q:
            a=q.popleft()
            for b in g[a]:
                if d[b]<0:
                    d[b]=d[a]+1
                    q.append(b)
        assert min(d)>=0
        out.append(d)
    return out

def medicos(d):
    n=len(d)
    intervals=[[0]*n for _ in range(n)]
    for a in range(n):
        for b in range(a,n):
            mask=sum(1<<c for c in range(n) if d[a][c]+d[c][b]==d[a][b])
            intervals[a][b]=intervals[b][a]=mask
    good=set()
    for r in range(n):
        if all((intervals[a][b]&intervals[r][a]&intervals[r][b]).bit_count()==1
               for a in range(n) for b in range(a+1,n)):
            good.add(r)
    return good

def check(positions):
    g=graph(positions)
    d=distances(g)
    roots={7*a+b for a,b in product(range(3),repeat=2)}|{69}
    assert len(g)==70 and medicos(d)==roots,(positions,medicos(d),roots)
    for a,b,c,e in product(range(3),repeat=4):
        assert d[7*a+b][7*c+e]==2*(abs(a-c)+abs(b-e))
    for a,b in product(range(3),repeat=2):
        assert d[69][7*a+b]==1+2*(a+b)

if __name__=='__main__':
    # With all positions at zero the four tags share the same horizontal
    # placement, but are still separate residual leaves.
    cases=product(range(7),repeat=4) if '--all' in sys.argv else [(0,0,0,0),(6,5,4,3),(1,2,3,4)]
    n=0
    for positions in cases:
        check(positions)
        n+=1
    print(f'PASS: {n} literal 70-vertex hosts; exactly 10 medicos and all weighted distances checked')

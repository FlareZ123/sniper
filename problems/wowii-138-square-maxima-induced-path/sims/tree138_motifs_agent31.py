#!/usr/bin/env python3
"""Direct motif checks; classification in accompanying analytic proof."""
from collections import deque
from itertools import combinations_with_replacement
import sys

def graph(s,types):
    n=s+5;adj=[set() for _ in range(n)]
    def edge(a,b):adj[a].add(b);adj[b].add(a)
    def add(a):
        b=len(adj);adj.append(set());edge(a,b);return b
    for i in range(n-1):edge(i,i+1)
    for x,sign,t in [(2,1,types[0]),(s+2,-1,types[1])]:
        if t=='E': add(x-sign) # order s+7, one extra leaf on each end
        elif t=='A':add(x-sign);add(x-sign)
        elif t=='B':add(x-sign);add(x)
        elif t=='C':add(x-sign);add(x+sign)
        elif t=='D':add(add(x))
        else: raise ValueError(t)
    return adj

def bfs(a,v):
    d=[-1]*len(a);d[v]=0;q=deque([v])
    while q:
        x=q.popleft()
        for y in a[x]:
            if d[y]<0:d[y]=d[x]+1;q.append(y)
    return d

def inv(a):
    d=[bfs(a,v) for v in range(len(a))]
    sq=[sum(x in (1,2) for x in t) for t in d];D=max(sq);M=[v for v,x in enumerate(sq) if x==D]
    s=min(d[x][y] for x in M for y in M if x!=y);path=max(map(max,d))+1
    def dp(v,p):
        ni,ci,ne,ce=1,1,0,1
        for w in a[v]-{p}:
            (wi,wic),(we,wec)=dp(w,v);ni+=we;ci=min(2,ci*wec)
            if wi>we:ne+=wi;ce=min(2,ce*wic)
            elif wi<we:ne+=we;ce=min(2,ce*wec)
            else:ne+=wi;ce=min(2,ce*(wic+wec))
        return (ni,ci),(ne,ce)
    (i,ic),(e,ec)=dp(0,-1);u=int(i!=e and (ic if i>e else ec)==1)
    return s,path,D,M,u

if __name__=='__main__':
    limit=int(sys.argv[1]) if len(sys.argv)>1 else 100
    cases=0
    for s in range(3,limit+1):
        assert inv(graph(s,'EE'))==(s,s+5,5,[2,s+2],int(s%2==0))
        for t in combinations_with_replacement('ABCD',2):
            got=inv(graph(s,t));admissible=not (s==3 and t in [('B','C'),('C','C'),('C','D')] or s==4 and t==('C','C'))
            if admissible:
                expected=(s,s+5,6,[2,s+2],int((s-t.count('B'))%2==0))
                assert got==expected,(s,t,got,expected)
            else:assert got[0]<s,(s,t,got)
            cases+=1
    print(f'PASS {limit-2} baseline trees and {cases} two-motif cases, s=3..{limit}')

#!/usr/bin/env python3
"""Independent exact synchronous Horn closure and small-k coloring search."""
from math import gcd
from pathlib import Path
from collections import Counter
import sys

def indices(bits):
    while bits:
        l=bits&-bits
        yield l.bit_length()-1
        bits^=l

class Horn:
    def __init__(self,D,a,b):
        self.D=D;self.mask=(1<<(D+1))-1
        self.bad=0;self.reverse=[0]*(D+1);self.edge={}
        self.A=a//gcd(a,b)
        for r in range(D//a+1):
            for s in range((D-a*r)//b+1):
                x=D-a*r-b*s;y=D-a*s-b*r
                if r==s or y<0 or max(r,s)>=self.A:
                    self.bad|=1<<x
                else:
                    self.reverse[x]|=1<<y
                    if r<s:self.edge[r,s]=(1<<x)|(1<<y)
        self.cache={}
    def closure(self,seed):
        seed|=1
        if seed in self.cache:return self.cache[seed]
        M=seed
        while True:
            if M&self.bad:out=None;break
            expanded=M
            for x in indices(M):expanded|=(M<<x)|self.reverse[x]
            expanded&=self.mask
            if expanded==M:out=M;break
            M=expanded
        self.cache[seed]=out
        return out
    def graph(self,M,n):
        return [edge for edge,mask in self.edge.items() if edge[1]<n and M&mask==mask]
    def union(self,M,n):
        return [edge for edge,mask in self.edge.items() if edge[1]<n and self.closure(M|mask) is not None]

def color(n,edges,k):
    adj=[set() for _ in range(n)]
    for r,s in edges:adj[r].add(s);adj[s].add(r)
    a=[-1]*n
    def dfs(done,used):
        if done==n:return a[:]
        r=max((i for i in range(n) if a[i]<0),key=lambda i:(len({a[j] for j in adj[i] if a[j]>=0}),len(adj[i])))
        bad={a[j] for j in adj[r] if a[j]>=0}
        for c in range(min(k,used+1)):
            if c in bad:continue
            a[r]=c
            out=dfs(done+1,max(used,c+1))
            if out is not None:return out
        a[r]=-1;return None
    return dfs(0,0)

def critical_core(n,edges,t):
    active=set(range(n))
    while active:
        deg=Counter()
        for x,y in edges:
            if x in active and y in active:deg[x]+=1;deg[y]+=1
        kept={x for x in active if deg[x]>=t}
        if kept==active:return active
        active=kept
    return set()

def finite(path):
    counts=Counter();winners=[]
    for line in Path(path).read_text().splitlines():
        k,D,a,b,*rs=map(int,line.split());h=Horn(D,a,b);counts['systems']+=1
        for r in rs:
            if r==k-1:
                counts['clique']+=1;edges=[(i,j) for i in range(k) for j in range(i+1,k)]
                if all(edge in h.edge for edge in edges):
                    seed=0
                    for edge in edges:seed|=h.edge[edge]
                    if h.closure(seed) is not None:winners.append((k,D,a,b,r));continue
                counts['excluded']+=1
            else:
                counts['nonclique']+=1
                base=h.closure(0)
                assert base is None or not critical_core(r+1,h.union(base,r+1),k-1),(k,D,a,b,r)
                counts['excluded']+=1
    expected=[(k,5*k*k-k-1 if k%2==0 else 5*k*k-2*k-2,2*k,2*(k+1),k-1) for k in range(5,21)]
    assert sorted(winners)==expected
    print('FINITE HORN PASS',dict(counts),len(winners),'canonical winners')

def small(k,W):
    t=k-1;wins=[];counts=Counter()
    for a in range(k,W//(2*t-1)+1):
        for b in range(a+1,(W-a*(t-1))//t+1):
            g=gcd(a,b);A=a//g
            if A<k:continue
            for D in range(max(a*(t-1)+b*t,4*t*t-t),W+1):
                if D%g==0 and D//g<4*t*t-t:continue
                counts['triples']+=1;h=Horn(D,a,b);M=h.closure(0)
                if M is None:continue
                U=h.union(M,A)
                if color(A,U,t) is not None:continue
                counts['uncolorable_union']+=1;seen=set()
                def search(M):
                    if M in seen:return False
                    seen.add(M);counts['nodes']+=1
                    c=color(A,h.graph(M,A),t)
                    if c is None:return True
                    for r,s in U:
                        if c[r]!=c[s]:continue
                        T=h.closure(M|h.edge[r,s])
                        if T is not None and T!=M and search(T):return True
                    return False
                if search(M):wins.append((D,a,b))
    assert wins==[(W,2*k,2*(k+1))],(k,wins)
    print('SMALL PASS',k,dict(counts),wins)

if __name__=='__main__':
    finite(sys.argv[1]);small(3,35);small(4,71)

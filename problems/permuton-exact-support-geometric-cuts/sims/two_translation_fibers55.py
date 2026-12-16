#!/usr/bin/env python3
"""Exact finite-lattice regression for two opposite partial translations.
No solver or floating point. Each vertex stands for one open grid cell.
The analytic continuum proof is in two-translation-fibers-agent55.md.
"""
from functools import lru_cache
from math import gcd
from collections import deque, Counter
from fractions import Fraction
from random import Random

def neighbors(n,a,b,x,diag=False):
    return ([x] if diag else []) + ([x+a] if x+a<n else []) + ([x-b] if x>=b else [])

def all_permutations(n,a,b):
    # Dynamic programming over used columns, then collect all edges on
    # a feasible (respectively optimum) completion, not just one witness.
    adj=[neighbors(n,a,b,x,True) for x in range(n)]
    @lru_cache(None)
    def opt(x,mask):
        if x==n: return 0
        return max((int(x!=y)+opt(x+1,mask|(1<<y))
                    for y in adj[x] if not mask>>y&1),default=-n-1)
    # Impossible suffix scores stay negative.
    @lru_cache(None)
    def feasible(x,mask):
        if x==n: return True
        return any(feasible(x+1,mask|(1<<y)) for y in adj[x] if not mask>>y&1)
    any_edges=set(); best_edges=set()
    def visit(best):
        seen={(0,0)}; stack=[(0,0)]
        while stack:
            x,mask=stack.pop()
            if x==n: continue
            for y in adj[x]:
                if mask>>y&1: continue
                new=(x+1,mask|(1<<y))
                if not feasible(*new): continue
                if best and int(x!=y)+opt(*new)!=opt(x,mask): continue
                (best_edges if best else any_edges).add((x,y))
                if new not in seen: seen.add(new);stack.append(new)
    visit(False);visit(True)
    return opt(0,0),any_edges,best_edges

class Flow:
    def __init__(self,n): self.g=[[] for _ in range(n)]
    def edge(self,u,v,c):
        self.g[u].append([v,c,len(self.g[v])])
        self.g[v].append([u,0,len(self.g[u])-1])
    def maxflow(self,s,t):
        ans=0
        while True:
            d=[-1]*len(self.g);d[s]=0;q=deque([s])
            while q:
                u=q.popleft()
                for v,c,_ in self.g[u]:
                    if c and d[v]<0:d[v]=d[u]+1;q.append(v)
            if d[t]<0:return ans
            it=[0]*len(d)
            def dfs(u,c):
                if u==t:return c
                while it[u]<len(self.g[u]):
                    e=self.g[u][it[u]];v,f,k=e
                    if f and d[v]==d[u]+1:
                        h=dfs(v,min(c,f))
                        if h:e[1]-=h;self.g[v][k][1]+=h;return h
                    it[u]+=1
                return 0
            while True:
                f=dfs(s,10**9)
                if not f:break
                ans+=f

def hall(n,a,b,h):
    s=2*n*(h+1); t=s+1; f=Flow(t+1)
    arrivals={y for x in range(n) for y in neighbors(n,a,b,x)}
    def vin(j,x):return 2*(j*n+x)
    for j in range(h+1):
        for x in range(n):
            u=vin(j,x);f.edge(u,u+1,1)
            if j==0 and x in arrivals:f.edge(s,u,1)
            if j==h:f.edge(u+1,t,1)
            else:
                for y in neighbors(n,a,b,x):f.edge(u+1,vin(j+1,y),n+1)
    return f.maxflow(s,t)

def predicted(n,a,b,h=None):
    M=a+b;q,r=divmod(n,M);d=gcd(a,b);m=M//d
    if h is None:return q*M+m*max(0,r-M+d)
    if q:
        return q*M+sum(all((t+j*a)%M<r for j in range(h+1)) for t in range(M))
    return sum(all((t+j*a)%M<n for j in range(h+2)) for t in range(M))

def predicted_edge(n,a,b,x,y,optimal):
    if x==y:raise ValueError("off-diagonal only")
    M=a+b;q,r=divmod(n,M);d=gcd(a,b);m=M//d;t=x%M;u=y%M
    allhigh=all((t+j*a)%M<r for j in range(m))
    if not q:return allhigh
    if not optimal:return True
    if x//M==y//M:return True
    return not allhigh and (t<r or u<r)

def quantile_replay(n,a,b,rng,tests=4):
    # Rational stationary flow formed from random allowed permutations;
    # reconstruct it using only cumulative off-diagonal row masses, with
    # systematic unit-spaced quantile samples. Compare all edge counts.
    adj=[neighbors(n,a,b,x,True) for x in range(n)]
    def sample():
        @lru_cache(None)
        def can(x,mask):
            if x==n:return True
            return any(can(x+1,mask|(1<<y)) for y in adj[x] if not mask>>y&1)
        p=[];mask=0
        for x in range(n):
            y=rng.choice([y for y in adj[x] if not mask>>y&1 and can(x+1,mask|(1<<y))])
            p.append(y);mask|=1<<y
        return p
    M=a+b;checks=0
    for _ in range(tests):
        k=rng.randrange(2,9);ps=[sample() for j in range(k)]
        target=Counter((x,y) for p in ps for x,y in enumerate(p))
        off=[sum(target[x,y] for y in adj[x] if x!=y) for x in range(n)]
        fibers=[list(range(t,n,M)) for t in range(M)]
        labels=[[x for x in F for j in range(off[x])] for F in fibers]
        rebuilt=Counter()
        for z in range(k):
            p=list(range(n))
            for t,F in enumerate(fibers):
                G=labels[(t+a)%M];L=labels[t]
                assert len(L)==len(G)
                for j in range(z,len(L),k):
                    x,y=L[j],G[j]
                    assert y in neighbors(n,a,b,x) and p[x]==x
                    p[x]=y
            assert sorted(p)==list(range(n))
            rebuilt.update(enumerate(p));checks+=1
        assert rebuilt==target,(n,a,b,target,rebuilt)
    return checks

def main():
    cases=edges=height_cases=quantile_cases=0;rng=Random(5504255)
    for n in range(2,15):
        for a in range(1,n):
            for b in range(1,n):
                cap,any_edges,best_edges=all_permutations(n,a,b)
                assert cap==predicted(n,a,b),(n,a,b,cap,predicted(n,a,b))
                for x in range(n):
                    for y in neighbors(n,a,b,x):
                        assert ((x,y) in any_edges)==predicted_edge(n,a,b,x,y,False),(n,a,b,x,y,"any")
                        assert ((x,y) in best_edges)==predicted_edge(n,a,b,x,y,True),(n,a,b,x,y,"best")
                        edges+=1
                for h in range(min(7,(a+b)//gcd(a,b)+1)):
                    got=hall(n,a,b,h);want=predicted(n,a,b,h)
                    assert got==want,(n,a,b,h,got,want)
                    height_cases+=1
                quantile_cases+=quantile_replay(n,a,b,rng,2)
                cases+=1
    print(f"PASS {cases} triples, {edges} off-diagonal support edges, {height_cases} exact layered flows, {quantile_cases} reconstructed permutations")

if __name__=="__main__":main()

#!/usr/bin/env python3
"""Exact residual checks after critic arithmetic sieve.
Usage: g++ -O3 -std=c++17 critic_finite.cpp -o /tmp/critic_finite
       /tmp/critic_finite 5 50 | python critic_residual.py
"""
from math import gcd
from functools import lru_cache
import sys

def close_search(D,a,b,k):
    A=a//gcd(a,b)
    # All endpoint values >= A are isolated by transfer; forbid their residuals.
    mask=(1<<(D+1))-1
    ban=0; rules=[0]*(D+1); seeds={}
    for r in range(D//a+1):
        for s in range((D-a*r)//b+1):
            x=D-a*r-b*s; y=D-a*s-b*r
            if r==s or r>=A or s>=A or y<0: ban|=1<<x
            else:
                rules[x]|=1<<y
                if r<s: seeds[r,s]=(1<<x)|(1<<y)
    @lru_cache(None)
    def closure(seed):
        if ban&1:return None
        M=1;todo=(seed|rules[0])&~1
        while todo:
            if todo&ban:return None
            v=todo&-todo;todo^=v;i=v.bit_length()-1
            M|=v;todo|=((M<<i)|rules[i])&mask&~M
        return M
    if closure(0) is None:return False
    seeds={e:m for e,m in seeds.items() if closure(m) is not None}
    def colorable(E):
        G={}
        for u,v in E:G.setdefault(u,set()).add(v);G.setdefault(v,set()).add(u)
        while any(len(N)<k-1 for N in G.values()):
            v=next(v for v,N in G.items() if len(N)<k-1)
            for u in G.pop(v):G[u].remove(v)
        C={}
        def dfs():
            if len(C)==len(G):return True
            u=max((u for u in G if u not in C),key=lambda u:(len({C[v] for v in G[u] if v in C}),len(G[u]),u))
            used={C[v] for v in G[u] if v in C}
            for c in range(min(k-1,max(C.values(),default=-1)+2)):
                if c in used:continue
                C[u]=c
                if dfs():return True
                del C[u]
            return False
        return dfs()
    def seed(E):
        z=0
        for e in E:z|=seeds[e]
        return z
    @lru_cache(None)
    def visit(E):
        if colorable(E):return False
        if closure(seed(E)) is not None:return True
        # Any admissible subgraph must omit an edge of a minimal infeasible subset.
        F=set(E)
        for e in sorted(E):
            F.remove(e)
            if closure(seed(F)) is not None:F.add(e)
        assert F and closure(seed(F)) is None
        return any(visit(E-{e}) for e in sorted(F))
    return visit(frozenset(seeds))

def main():
    k=None; total=0; by_k={}
    for line in sys.stdin:
        fields=line.split()
        if not fields:continue
        if fields[1]=='rep':
            k=int(fields[0]);by_k[k]=0
        else:
            D,a,b=map(int,fields)
            assert k is not None and gcd(a,b)==1
            assert not close_search(D,a,b,k),(k,D,a,b)
            by_k[k]+=1;total+=1
    assert set(by_k)==set(range(5,51))
    assert total==sum([34,56,25,43,7,23,3,14,2,7,1,2]),(total,by_k)
    print('PASS coprime residuals',total,{k:n for k,n in by_k.items() if n})
    for k in range(5,12):
        t=k-1;Dmax=5*k*k-(2*k+2 if k%2 else k+1)
        checked=0;wins=[]
        for A in range(k,Dmax+1):
            if 2*((t-1)*A+t*(A+1))>Dmax:break
            for B in range(A+1,Dmax+1):
                mn=2*((t-1)*A+t*B)
                if mn>Dmax:break
                if gcd(A,B)!=1:continue
                for D in range(mn|1,Dmax+1,2):
                    checked+=1
                    if close_search(D,2*A,2*B,k):wins.append((D,2*A,2*B))
        assert wins==[(Dmax,2*k,2*(k+1))],wins
        print('PASS gcd=2',k,checked,'triples',wins)
if __name__=='__main__':main()

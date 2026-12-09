#!/usr/bin/env python3
"""Independent exact support classification checks for maximum-degree-2 decks.
Large-order check uses component signatures, not isomorphism/permutation code.
Input/output types are (tuple of path orders including isolates, tuple of cycle orders).
"""
from collections import Counter
from functools import lru_cache
from itertools import combinations
import sys

def parts(n,lo):
    if n==0:
        yield ()
    for i in range(lo,n+1):
        for p in parts(n-i,i):yield (i,)+p

def graphs(n):
    for a in range(n+1):
        for p in parts(a,1):
            for c in parts(n-a,3):yield p,c

def edges(g):
    P,C=g; E=[]; v=0
    for s in P+C:
        E.extend((v+j,v+j+1) for j in range(s-1));v+=s
    v=sum(P)
    for s in C:E.append((v,v+s-1));v+=s
    return tuple(E)

def signature(n,E):
    adj=[[] for _ in range(n)]
    for x,y in E:adj[x].append(y);adj[y].append(x)
    seen=set();P=[];C=[]
    for v in range(n):
        if v in seen:continue
        q=[v];seen.add(v)
        for x in q:
            for y in adj[x]:
                if y not in seen:seen.add(y);q.append(y)
        (C if all(len(adj[x])==2 for x in q) else P).append(len(q))
    return tuple(sorted(P)),tuple(sorted(C))

@lru_cache(None)
def cards(g):
    n=sum(g[0]+g[1]);E=edges(g)
    return tuple(signature(n,[e for e in E if v not in e]) for v in range(n))

@lru_cache(None)
def choices(h):
    n=sum(h[0]+h[1]);E=edges(h);out={}
    for k in range(3):
        for D in combinations(range(len(E)),k):
            sig=signature(n,[e for j,e in enumerate(E) if j not in D]);mask=sum(1<<j for j in D)
            out.setdefault(sig,[]).append(mask)
    return out

def feasible(g,h):
    E=edges(h); opts=choices(h);cs=cards(g)
    if any(c not in opts for c in cs):return False
    rows=sorted((opts[c] for c in cs),key=len);target=(1<<len(E))-1
    suffix=[0]*(len(rows)+1)
    for j in range(len(rows)-1,-1,-1):
        m=0
        for x in rows[j]:m|=x
        suffix[j]=suffix[j+1]|m
    @lru_cache(None)
    def go(i,once,twice):
        if i==len(rows):return twice==target
        if (target^twice)&~suffix[i]:return False
        for x in rows[i]:
            if not x&twice and go(i+1,once|x,twice|(once&x)):return True
        return False
    ans=go(0,0,0);go.cache_clear();return ans

def predicted(g):
    P,C=g;ans={g}
    if 1 in P:return ans
    if len(P)==1 and not C and P[0]>=4:ans.add(((1,),(P[0]-1,)))
    if len(P)==2:
        p,q=P
        if all(s==p+q for s in C):ans.add(((1,p+q-1),C))
        if p==q and p>=3 and all(s==p for s in C):ans.add(((1,p-1),tuple(sorted(C+(p,)))))
    return ans

def run(lo=7,hi=11):
    for n in range(lo,hi+1):
        gs=list(graphs(n));group={}
        for h in gs:group.setdefault(len(h[0]),[]).append(h)
        tested=spurious=0
        for g in gs:
            # With an isolated vertex one card contains the whole support.
            if 1 in g[0]:continue
            res={h for h in group[len(g[0])] if feasible(g,h)}
            assert res==predicted(g),(n,g,res,predicted(g))
            tested+=1;spurious+=len(res)-1
        print(n,'types',len(gs),'nonisolated input types',tested,'spurious ordered pairs',spurious,flush=True)
    print('PASS',flush=True)
if __name__=='__main__':run(7,int(sys.argv[1]) if len(sys.argv)>1 else 11)

# Small n can have higher-degree supports, so use the general A5 coefficient
# checker on the entire NetworkX atlas. Masks use lexicographic unordered edges.
def small():
    import coherent_deck as c
    import networkx as nx
    expected={3:{},4:{33:{48},13:{56,52},45:{60}},5:{529:{648},153:{688,149,680},665:{151,155,481}},6:{20528:{8290},8266:{8290,624,60},21009:{4712,4776,4649,9313,4696},24620:{4776},21041:{4653,1731,29448,15426,4905}}}
    for n in range(3,7):
        gs=[g for g in nx.graph_atlas_g() if len(g)==n]
        bs=[c.encode(n,g.edges()) for g in gs];got={};total=0
        for g,b in zip(gs,bs):
            if max(dict(g.degree()).values(),default=0)>2:continue
            total+=1
            _,counts=c.count(n,b,bs)
            hs=set(counts)-{b}
            if hs:got[b]=hs
        assert got==expected[n],(n,got)
        print('small',n,'input types',total,'spurious ordered pairs',sum(map(len,got.values())),flush=True)

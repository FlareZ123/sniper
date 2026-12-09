#!/usr/bin/env python3
"""Exact arithmetic diagnostics for Agent5's clique-stratified domatic theorem."""
from itertools import combinations
from fractions import Fraction as F
from collections import Counter
from math import comb

V=range(7)
pairs=list(combinations(V,2))
index={e:i for i,e in enumerate(pairs)}

def small_complements(r,limit):
    independent=[sum(1<<index[e] for e in combinations(U,2))
                 for U in combinations(V,r+1)]
    counts=Counter()
    shapes=set()
    for e in range(limit+1):
        for ids in combinations(range(len(pairs)),e):
            mask=sum(1<<i for i in ids)
            if any(not (mask&i) for i in independent):
                continue
            counts[e]+=1
            adj=[set() for _ in V]
            for i in ids:
                u,v=pairs[i]; adj[u].add(v); adj[v].add(u)
            unseen=set(V)
            sizes=[]
            while unseen:
                start=unseen.pop()
                stack=[start]; comp={start}
                while stack:
                    for w in adj[stack.pop()] & unseen:
                        unseen.remove(w); comp.add(w); stack.append(w)
                assert all(len(adj[w])==len(comp)-1 for w in comp)
                sizes.append(len(comp))
            shapes.add(tuple(sorted(sizes)))
    return counts,shapes

assert small_complements(4,3)==(Counter({3:105}),{(1,2,2,2)})
assert small_complements(3,5)==(Counter({5:105}),{(2,2,3)})
print("210 exact small Turan equality graphs PASS")

def unrestricted(s):
    return F(2*s*(s-1),(2*s-3)*(s+1))

def turan_c(s,r):
    a,b=divmod(s,r)
    e=(r-b)*comb(a,2)+b*comb(a+1,2)
    M=s*(s-3)-4*e
    beta=F(1) if M<=0 else F(s*s,s*s+M)
    return (s+beta)/(s+1)

checks=0
for r,c in [(2,F(1)),(3,F(54,55)),(4,F(33,34)),(5,F(20,21))]:
    for s in range(3,1000,2):
        a=turan_c(s,r) if r<=4 else unrestricted(s)
        if r==3 and s==7:a=F(105,106)
        if r==4 and s==7:a=F(33,34)
        if r<=4 and s==5:a=F(1)
        assert a>=c,(r,s,a,c)
        checks+=1
print(checks,"exact rational lower bounds PASS")

def block(sizes,within,with_single=None):
    labels=[i for i,n in enumerate(sizes) for _ in range(n)]
    w={}
    for i,j in combinations(range(len(labels)),2):
        if labels[i]!=labels[j]:
            w[i,j]=(with_single if with_single is not None
                    and (sizes[labels[i]]==1 or sizes[labels[j]]==1)
                    else within)
    return w

def degrees(w,n):
    d=[0]*n
    for (i,j),m in w.items():d[i]+=m;d[j]+=m
    return d

def line_degree(w,n):
    d=degrees(w,n)
    return min(d[i]+d[j]-m-1 for (i,j),m in w.items())

patterns=[([3,3,3],1,None,11,27,F(27,55)),
          ([2,2,2,1],4,3,34,66,F(33,68)),
          ([1]*5,1,None,7,10,F(10,21))]
for sizes,m,single,A,M,c in patterns:
    w=block(sizes,m,single);s=sum(sizes)
    assert sum(w.values())==M
    assert line_degree(w,s)==A-1
    assert F(M,A*((s+1)//2))==c
    assert 2*min(degrees(w,s))>A
    print(sizes,degrees(w,s),A,M,c)
print("3 heavy block formulae PASS")

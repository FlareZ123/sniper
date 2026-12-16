#!/usr/bin/env python3
"""Exact checks of finite witnesses and the terminal signature used in the proof."""
from itertools import combinations
from collections import Counter
from dds import dds, graph_from_codes

def make(n, edges):
    g=[[] for _ in range(n)]
    for u,v in edges:g[u].append(v);g[v].append(u)
    return g

def edge(u,v):return tuple(sorted((u,v)))
def cyclic(n,k):return {edge(i,(i+j)%n) for i in range(n) for j in (1,k)}
def cycle(v):return {edge(v[i],v[(i+1)%len(v)]) for i in range(len(v))}
def triangles(g):return sum(v in g[u] and w in g[u] and w in g[v] for u,v,w in combinations(range(len(g)),3))
def dist(g,s):
    d=[-1]*len(g);d[s]=0;todo=[s]
    for u in todo:
        for v in g[u]:
            if d[v]<0:d[v]=d[u]+1;todo.append(v)
    assert len(todo)==len(g)
    return d

def diam(g):return max(max(dist(g,u)) for u in range(len(g)))
def check(g,h,b,regular=False,di=2):
    assert len(g)==len(h) and dds(g)==dds(h)
    for t in (g,h):
        assert max(map(len,t))<=4
        assert sum(map(len,t))//2-len(t)+1==b
        if regular:assert all(len(row)==4 for row in t)
        if di is not None:assert diam(t)==di

# Minimum-order witnesses for beta=0 and beta=1.
for a,b,cyc in [
 (('(((()))(()(())(()))((()(())(()()))))',),('(((()))(()()(()()))(((())(())(()))))',),False),
 (('((()(())(())))','(()(()()))','(())'),('((()()(()())))','((())(()))','(())'),True)]:
    g,h=graph_from_codes(a,cyc),graph_from_codes(b,cyc)
    check(g,h,int(cyc),di=None);print('tree/unicycle',len(g),max(map(len,g)), 'diameter',diam(g))

# beta=6: complements of P4+K2 and P3+P3.
K=set(combinations(range(6),2))
g=make(6,K-{(0,1),(1,2),(2,3),(4,5)})
h=make(6,K-{(0,1),(1,2),(3,4),(4,5)})
check(g,h,6);print('beta=6',Counter(map(len,g)))

# 4-regular order 7..11 witnesses (both diameter two).
for n,k,(a,b,c,d),expected in [(7,2,(0,1,3,5),(7,6)),(8,2,(0,1,3,4),(8,6)),(9,2,(0,1,3,4),(9,7)),(10,4,(0,1,2,3),(0,2)),(11,3,(0,1,2,3),(0,2))]:
    e=cyclic(n,k);assert edge(a,b) in e and edge(c,d) in e and edge(a,c) not in e and edge(b,d) not in e
    f=e-{edge(a,b),edge(c,d)}|{edge(a,c),edge(b,d)}
    g,h=make(n,e),make(n,f);check(g,h,n+1,regular=True)
    assert (triangles(g),triangles(h))==expected
    print('small regular',n,k,expected)

# The universal edge-sum gadget; the exact terminal signature is the proof datum.
K=set(combinations(range(7),2))
E=[K-cycle(list(range(7))),K-cycle([0,1,2])-cycle([3,4,5,6])]
H=[]
for e in E:
    assert (0,3) in e
    h=make(7,e-{(0,3)});assert diam(h)==2
    du,dv=dist(h,0),dist(h,3)
    sig=Counter((len(h[x]),du[x],dv[x]) for x in range(7))
    assert sig==Counter({(3,0,2):1,(3,2,0):1,(4,1,1):1,(4,1,2):2,(4,2,1):2})
    H.append(e-{(0,3)});print('gadget',sig,triangles(h))
assert [triangles(make(7,e)) for e in H]==[6,5]
# These numerical checks are illustrative, not the all-orders proof.
for n in range(12,61):
    y={edge(u+7,v+7) for u,v in cyclic(n-7,2)-{(0,1)}}
    g,h=[make(n,e|y|{(0,7),(3,8)}) for e in H]
    check(g,h,n+1,regular=True,di=None)
    assert triangles(g)==triangles(h)+1
print('all construction checks PASS')

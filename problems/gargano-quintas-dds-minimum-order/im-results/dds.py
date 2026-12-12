#!/usr/bin/env python3
"""Rooted-tree code / cycle necklace enumeration of all simple unicyclic graphs."""
from collections import defaultdict, deque
from functools import lru_cache

@lru_cache(None)
def rooted(n):
    if n==1:return ('()',)
    opts=sorted((s,t) for s in range(1,n) for t in rooted(s))
    out=[]
    def go(left,i,parts):
        if left==0:
            out.append('('+''.join(parts)+')');return
        for j in range(i,len(opts)):
            s,t=opts[j]
            if s>left:break
            go(left-s,j,parts+[t])
    go(n-1,0,[])
    return tuple(out)

def graph_from_codes(codes,cycle=False):
    g=[[] for _ in codes]
    def edge(a,b):g[a].append(b);g[b].append(a)
    if cycle:
        for i in range(len(codes)):edge(i,(i+1)%len(codes))
    elif len(codes)==2:edge(0,1)
    def attach(code,root):
        stack=[]
        for ch in code:
            if ch=='(':
                if not stack:v=root
                else:
                    v=len(g);g.append([]);edge(v,stack[-1])
                stack.append(v)
            else:stack.pop()
    for i,code in enumerate(codes):attach(code,i)
    return g

def necklaces(n,l):
    # All rooted sequences of length l and total vertex count n,
    # retaining the lexicographically smallest dihedral rotation.
    def rec(left,k,parts):
        if k==0:
            if left==0:
                t=tuple(parts);r=t[::-1]
                if all(t<=t[i:]+t[:i] and t<=r[i:]+r[:i] for i in range(l)):
                    yield t
            return
        for s in range(1,left-k+2):
            for code in rooted(s):
                yield from rec(left-s,k-1,parts+[code])
    yield from rec(n,l,[])

def trees(n):
    # Unique centroid case: all branches have size < n/2.
    opts=sorted((s,t) for s in range(1,(n+1)//2) for t in rooted(s))
    def rec(left,start,parts):
        if left==0:
            yield ('('+''.join(parts)+')',);return
        for i in range(start,len(opts)):
            s,t=opts[i]
            if s>left:break
            yield from rec(left-s,i,parts+[t])
    yield from rec(n-1,0,[])
    # Two-centroid case: the bridge splits equal rooted halves.
    if n%2==0:
        opts=rooted(n//2)
        for i,t in enumerate(opts):
            for u in opts[i:]:yield (t,u)

def dds(g):
    n=len(g);key=[]
    for s in range(n):
        d=[-1]*n;d[s]=0;todo=[s]
        count=[0]*n
        for u in todo:
            for v in g[u]:
                if d[v]<0:
                    d[v]=d[u]+1;count[d[v]]+=1;todo.append(v)
        assert len(todo)==n
        key.append(bytes(count[1:]))
    return b''.join(sorted(key))

def classify_unicyclic(n):
    seen={};collisions=[];count=0
    for l in range(3,n+1):
        for codes in necklaces(n,l):
            g=graph_from_codes(codes,True);assert len(g)==n
            key=dds(g);count+=1
            if key in seen:collisions.append((seen[key],codes,max(map(len,g))))
            else:seen[key]=codes
    print('unicyclic',n,count,'distinct',len(seen),'extra',len(collisions),flush=True)
    for pair in collisions[:20]:print(' ',pair,flush=True)
    return collisions

def classify_trees(n):
    seen={};collisions=[];count=0
    for codes in trees(n):
        g=graph_from_codes(codes);assert len(g)==n
        key=dds(g);count+=1
        if key in seen:collisions.append((seen[key],codes,max(map(len,g))))
        else:seen[key]=codes
    print('trees',n,count,'distinct',len(seen),'extra',len(collisions),flush=True)
    for pair in collisions[:20]:print(' ',pair,flush=True)
    return collisions

if __name__=='__main__':
    import sys
    mode=sys.argv[1];lo=int(sys.argv[2]);hi=int(sys.argv[3])
    for n in range(lo,hi+1):
        (classify_unicyclic if mode=='u' else classify_trees)(n)

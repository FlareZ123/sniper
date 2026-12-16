"""Construct the central-binomial-palette odd coloring of a finite k-tree.
Standard library only. Input adjacency sets are for a simple k-tree; verification
at the end is independent of the construction. Reproduction: python3 ... --self-test.
"""
from itertools import combinations
from math import comb
import random
import argparse

def palette(k):
    if k < 2: raise ValueError('k must be at least 2')
    c=3 if k==2 else 4
    while comb(c,c//2)<k: c+=1
    return k+c+1,c,c//2

def parity(adj, v, colors):
    mask=0
    for u in adj[v]:
        if u in colors: mask ^= 1<<colors[u]
    return mask

def check(adj, colors):
    assert set(colors)==set(adj)
    assert all(colors[v]!=colors[u] for v in adj for u in adj[v])
    assert all(not adj[v] or parity(adj,v,colors) for v in adj)

def add_order(adj,k):
    # Choose a simplicial vertex and a k-clique containing it as the root.
    v=next(v for v in adj if len(adj[v])==k)
    w=min(adj[v]); root={v}|(adj[v]-{w})
    work={u:set(ns) for u,ns in adj.items()}; removed=[]
    while len(work)>k:
        x=next((x for x in work if x not in root and len(work[x])==k),None)
        assert x is not None
        assert all(b in work[a] for a,b in combinations(work[x],2))
        removed.append(x)
        for y in work[x]:work[y].remove(x)
        del work[x]
    order=sorted(root)+removed[::-1]
    assert set(order)==set(adj)
    idx={v:i for i,v in enumerate(order)}
    parent={v:{u for u in adj[v] if idx[u]<idx[v]} for v in order[k:]}
    assert all(len(s)==k for s in parent.values())
    return order,parent,idx

def construct(adj,k):
    q,c,r=palette(k)
    def recurse(adj):
        if len(adj)<=q:
            return {v:i for i,v in enumerate(sorted(adj))}
        order,parent,idx=add_order(adj,k)
        children={v:[] for v in order[k:]}
        roots=[]
        for v in order[k:]:
            y=max(parent[v],key=idx.get)
            if idx[y]<k:roots.append(v)
            else:children[y].append(v)
        assert len(roots)==1
        size={}
        for v in order[k:][::-1]:size[v]=1+sum(size[w] for w in children[v])
        x=next(v for v in order[k:][::-1] if size[v]>=r+1)
        branch={x};stack=[x]
        while stack:
            for y in children[stack.pop()]:branch.add(y);stack.append(y)
        W=parent[x]
        assert all(adj[v]<=branch|W for v in branch)
        assert all(len(adj[v])<=k+r-1 for v in branch-{x})
        outside=set(adj)-branch
        colors=recurse({v:adj[v]&outside for v in outside})
        tail=sorted(branch-{x},key=idx.get)
        near=[v for v in tail if v in adj[x]]
        if len(near)>=r:
            tail=near+[v for v in tail if v not in adj[x]]
        U=tail[:r]
        common=set(W);inject={}
        for v in U:
            missing=common-adj[v]
            assert len(missing)<=1
            for w in missing:inject[w]=v
            common-=missing
        special={colors[w] for w in inject}; l=len(special)
        assert l<=r
        rootcols={colors[w] for w in W}
        fresh=sorted(set(range(q))-rootcols)
        C=special|set(fresh[:c-l])
        Cmask=sum(1<<a for a in C)
        forbidden={parity(adj,w,colors)&Cmask for w in common}
        if len(near)>=r:forbidden.add(sum(1<<a for a in special))
        S=next(set(s) for s in combinations(sorted(C),r) if sum(1<<a for a in s) not in forbidden)
        for w,v in inject.items():
            if colors[w] in S:colors[v]=colors[w]
        remaining=iter(sorted(S-special))
        for v in U:
            if v not in colors:colors[v]=next(remaining)
        # The root x and remainder avoid C. Preserve each exceptional W vertex.
        def finish(v):
            used={colors[u] for u in adj[v] if u in colors}
            bad={parity(adj,w,colors).bit_length()-1 for w in inject if w in adj[v] and parity(adj,w,colors).bit_count()==1}
            colors[v]=min(set(range(q))-C-used-bad)
        finish(x)
        for v in tail[r:]:finish(v)
        check(adj,colors)
        return colors
    return recurse(adj)

def random_ktree(k,n,rng):
    adj={i:set(range(k+1))-{i} for i in range(k+1)}
    faces=[tuple(j for j in range(k+1) if j!=i) for i in range(k+1)]
    for i in range(k+1,n):
        face=rng.choice(faces);adj[i]=set(face)
        for j in face:
            adj[j].add(i)
            faces.append(tuple(sorted((set(face)-{j})|{i})))
    return adj

def selftest():
    rng=random.Random(20261211); count=0
    for k in range(2,31):
        q,c,r=palette(k)
        assert 1<=r<k and comb(c,r)>=k and (r>=2 or comb(c,r)>k)
        for _ in range(40):
            n=rng.randrange(k+1,k+100)
            adj=random_ktree(k,n,rng)
            colors=construct(adj,k);check(adj,colors);assert max(colors.values())<q
            count+=1
    print('independently validated',count,'random k-trees for k=2..30')
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--self-test',action='store_true');a=p.parse_args()
    if a.self_test:selftest()

#!/usr/bin/env python3
"""Exact integer diagnostics for the sharp ultrametric stability bound."""
from itertools import combinations
from random import Random
from collections import defaultdict

def distances(edges, leaves):
    adj=defaultdict(list)
    for a,b,w in edges:
        assert w>0
        adj[a].append((b,w)); adj[b].append((a,w))
    d={}
    for a in leaves:
        stack=[(a,None,0)]
        while stack:
            v,p,t=stack.pop()
            if v in leaves: d[a,v]=t
            stack.extend((u,v,t+w) for u,w in adj[v] if u!=p)
    return d

def check(edges, leaves, sharp_stat=False, sharp_gap=False):
    d=distances(edges, leaves)
    x,y=max(combinations(leaves,2),key=lambda p:d[p]); diam=d[x,y]
    h={v:diam-max(d[x,v],d[y,v]) for v in leaves}
    g=max(h.values()); gaps=[]; twice_stats=[]
    for a,b,c in combinations(leaves,3):
        A,B,C=sorted((d[a,b],d[a,c],d[b,c])); u=C-B; v=C-A
        gaps.append(u)
        twice_stats.append(3*u*u-max(0,2*u-v)**2)
        # Midpoint extensions give an ultrametric, without changing topology.
        z=sorted((d[a,b]+h[a]+h[b],d[a,c]+h[a]+h[c],d[b,c]+h[b]+h[c]))
        assert z[1]==z[2]<=diam
    assert max(gaps)==g
    rest=[h[v] for v in leaves if v not in (x,y)]
    gap_lb=sum(t*t for t in rest)+sum((a-b)**2 for a,b in combinations(rest,2))
    assert sum(t*t for t in gaps)>=gap_lb
    assert 2*sum(twice_stats)>=(3*len(leaves)-5)*g*g
    if sharp_stat: assert 2*sum(twice_stats)==(3*len(leaves)-5)*g*g
    if sharp_gap: assert sum(t*t for t in gaps)==gap_lb

def random_tree(n,rng):
    edges=[(n,0,rng.randrange(1,21)),(n,1,rng.randrange(1,21)),(n,2,rng.randrange(1,21))]
    for v in range(3,n):
        if rng.randrange(3)==0:
            u=rng.choice([z for e in edges for z in e[:2] if z>=n])
            edges.append((u,v,rng.randrange(1,21)))
        else:
            i=rng.randrange(len(edges)); a,b,_=edges.pop(i); u=n+v-2
            edges.extend([(a,u,rng.randrange(1,21)),(b,u,rng.randrange(1,21)),(u,v,rng.randrange(1,21))])
    return edges

def sharp_stat_tree(n):
    # g=4, radius=20, z branches from center, w's from depth 1.
    if n==3: return [(n,0,20),(n,1,20),(n,2,16)]
    return [(n,1,20),(n,2,16),(n,n+1,1),(n+1,0,19)]+[(n+1,i,17) for i in range(3,n)]

def sharp_gap_tree(deficits):
    # Arbitrary even nonnegative deficits, besides the two diameter endpoints.
    n=len(deficits)+2; r=H=10+max(deficits,default=0); R=r+H
    positions=sorted({r-d//2 for d in deficits})
    edges=[(n,1,R)]; prev=n; depth=0
    for k,s in enumerate(positions,n+1):
        edges.append((prev,k,s-depth)); prev=k; depth=s
        edges.extend((k,i,H-d//2) for i,d in enumerate(deficits,2) if r-d//2==s)
    edges.append((prev,0,R-depth)); return edges

if __name__=='__main__':
    rng=Random(20261203); random_cases=sharp_cases=gap_cases=0
    for n in range(3,19):
        for _ in range(80):
            check(random_tree(n,rng),list(range(n)));random_cases+=1
        check(sharp_stat_tree(n),list(range(n)),sharp_stat=True); sharp_cases+=1
        for _ in range(20):
            h=[2*rng.randrange(0,12) for _ in range(n-2)]
            check(sharp_gap_tree(h),list(range(n)),sharp_gap=True);gap_cases+=1
    print(f'PASS: {random_cases} random trees, {sharp_cases} exact sharp-stat families, {gap_cases} prescribed-deficit gap extremizers')

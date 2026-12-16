#!/usr/bin/env python3
"""Exact regression for intermediate-outdegree dichotomy; Python 3."""
from itertools import combinations, product
from collections import defaultdict, deque
import random

def topo(vertices, arcs):
    out = defaultdict(list); indeg = dict.fromkeys(vertices, 0)
    for u,v in arcs:
        out[u].append(v); indeg[v] += 1
    q = deque(u for u in vertices if indeg[u] == 0); order = []
    while q:
        u=q.popleft(); order.append(u)
        for v in out[u]:
            indeg[v]-=1
            if not indeg[v]: q.append(v)
    assert len(order)==len(vertices)
    return {u:i for i,u in enumerate(order)}

def timing(vertices, arcs, f, late):
    H=[e for e in arcs if e!=f]; ranks=topo(vertices,H)
    return sorted((e for e in H if e not in late),key=lambda e:-ranks[e[0]])+[f]+sorted(late,key=lambda e:-ranks[e[0]])

def reach_sets(vertices, order):
    ids={u:i for i,u in enumerate(vertices)}
    R={u:1<<ids[u] for u in vertices}
    for u,v in reversed(order): R[u]|=R[v]
    return R

def acceptable(vertices, arcs, f, late, k):
    return max(r.bit_count() for r in reach_sets(vertices,timing(vertices,arcs,f,late)).values())<=k

def solve(vertices, arcs, f, k):
    out=defaultdict(list)
    for u,v in arcs: out[u].append((u,v))
    if max(map(len,out.values()),default=0)>=k: return None
    extras={}
    for u in vertices:
        B={u}|{v for _,v in out[u]}; rows=[]
        def add(w,e,g):
            if w not in B and (e is None or g is None or e!=g):rows.append((w,e,g))
        for e in out[u]:
            for g in out[e[1]]:
                if e==g:continue
                if e==f:
                    add(g[1],None,g)
                elif g==f:
                    add(g[1],e,None)
                    for h in out[f[1]]:
                        if h!=f:add(h[1],e,h)
                else:add(g[1],e,g)
        extras[u]=rows
    inter=[u for u in vertices if 2<=len(out[u])<=k-2]
    fixed=[e for u in inter for e in out[u] if e!=f]
    for bits in product((False,True),repeat=len(fixed)):
        late={e for e,b in zip(fixed,bits) if b}; early=set(fixed)-late
        while True:
            force=set(); reject=False
            for u in vertices:
                slack=k-1-len(out[u]); active=[(w,e) for w,e,g in extras[u] if (e is None or e not in late) and (g is None or g in late)]
                if len({w for w,e in active})<=slack:continue
                if u in inter: reject=True;break
                if slack==0:
                    needed={e for w,e in active}
                else:
                    assert len(out[u])==1
                    needed={out[u][0] if out[u][0]!=f else None}
                if None in needed or early&needed:reject=True;break
                force|=needed
            if reject:break
            if not force:
                assert acceptable(vertices,arcs,f,late,k)
                return late
            assert not force&late
            late|=force
    return None

def build(n,edges,r):
    assert edges and all(any(i in e for e in edges) for i in range(n))
    assert 1<=r<n
    k=n+r+2; core=set(); arcs=set(); fixed_late=set(); f=('t','s')
    def add(u,v,late=False):
        assert u!=v and (u,v) not in arcs
        core.update((u,v));arcs.add((u,v))
        if late:fixed_late.add((u,v))
    add(*f)
    for i in range(n):
        add('U',f'V{i}'); add(f'V{i}',f'X{i}',True); add(f'X{i}','t',True)
        add(f'F{i}','U')
        for j in range(n):
            if i!=j:add(f'F{i}',f'V{j}',True)
    W=[]
    for l,(i,j) in enumerate(edges):
        w,p=f'W{l}',f'P{l}';W.append(w);add(w,p)
        add(p,f'F{i}');add(p,f'F{j}')
        for a in range(n):add(p,f'V{a}',True)
        for d in range(r-1):
            z=f'D{l}_{d}';add(p,z,True);add(z,'t',True)
    def signal(u, leaves):
        if len(leaves)==1:add(u,leaves[0]);return
        for i,ls in enumerate((leaves[:len(leaves)//2],leaves[len(leaves)//2:])):
            if len(ls)==1:add(u,ls[0]);continue
            v=f'{u}_child{i}';add(u,v);signal(v,ls)
    signal('s',W)
    vertices=set(core); pads=set()
    for u in sorted(core):
        d=sum(a==u for a,b in arcs)
        p=1 if u=='U' else 0 if u in W else k-1-d
        assert p>=0
        for j in range(p):
            v=f'pad_{u}_{j}';assert v not in vertices;vertices.add(v);pads.add((u,v))
    arcs|=pads
    deg=defaultdict(int)
    for u,v in arcs:deg[u]+=1
    assert [u for u in vertices if 2<=deg[u]<=k-2]==['U']
    assert max(deg.values())==k-1
    topo(vertices,[e for e in arcs if e!=f])
    return sorted(vertices), sorted(arcs), f, fixed_late,k

def witness(n,edges,r,C):
    vertices,arcs,f,late,k=build(n,edges,r)
    for i in range(n):
        if i not in C:late.update((('U',f'V{i}'),(f'F{i}','U')))
    for l,(i,j) in enumerate(edges):
        for a in (i,j):
            if a not in C:late.add((f'P{l}',f'F{a}'))
    assert acceptable(vertices,arcs,f,late,k)

def main():
    instances=0; covers=0; no=0
    for n in range(2,6):
        E=list(combinations(range(n),2))
        for b in range(1,1<<len(E)):
            edges=[e for i,e in enumerate(E) if b>>i&1]
            if not all(any(i in e for e in edges) for i in range(n)):continue
            for r in range(1,n):
                instances+=1; any_yes=False
                for c in range(1<<n):
                    C={i for i in range(n) if c>>i&1}
                    if len(C)<=r and all(C.intersection(e) for e in edges):
                        any_yes=True; covers+=1;witness(n,edges,r,C)
                if not any_yes:no+=1
    rng=random.Random(4501); tests=0; yes=0
    for _ in range(600):
        n=rng.randrange(3,8);vertices=list(range(n)); f=(n-1,0)
        arcs=[(i,j) for i in range(n) for j in range(i+1,n) if rng.random()<0.35]+[f]
        if len(arcs)>13:continue
        k=rng.randrange(1,n+1);ordinary=arcs[:-1]
        brute=any(acceptable(vertices,arcs,f,{e for i,e in enumerate(ordinary) if b>>i&1},k) for b in range(1<<len(ordinary)))
        ans=solve(vertices,arcs,f,k);assert (ans is not None)==brute
        tests+=1;yes+=brute
    print(f'PASS {instances} reduction instances; {no} no-instances; {covers} actual feasible cover timings; {tests} exact solver comparisons, {yes} yes')

if __name__=='__main__':main()

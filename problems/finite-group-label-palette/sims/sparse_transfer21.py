#!/usr/bin/env python3
"""Exact residue profiles and constructive Z/4 bundle restoration."""
from itertools import product, combinations
from collections import defaultdict

def reach(n, bundles):
    out={(0,)*n}
    for u,v,k in bundles:
        nxt=set()
        for r in out:
            for j in range(min(3,k)+1):
                s=list(r); s[u]=(s[u]+j)%4; s[v]=(s[v]+k-j)%4
                nxt.add(tuple(s))
        out=nxt
    return out

def two_stage(n,bundles):
    out=set()
    for p in product((0,1), repeat=len(bundles)):
        b=[0]*n; parent=list(range(n))
        def root(v):
            while parent[v]!=v: v=parent[v]
            return v
        for (u,v,k),j in zip(bundles,p):
            b[u]+=j; b[v]+=k-j
            if j+2<=k: parent[root(u)]=root(v)
        comps=defaultdict(list)
        for v in range(n): comps[root(v)].append(v)
        # A basis of even vectors in each component, supported at its first vertex.
        basis=[(vs[0],v) for vs in comps.values() for v in vs[1:]]
        for bits in product((0,1),repeat=len(basis)):
            s=[x%4 for x in b]
            for (u,v),bit in zip(basis,bits):
                if bit: s[u]^=2; s[v]^=2
            out.add(tuple(s))
    return out

def components(n,edges):
    adj=[[] for _ in range(n)]
    for u,v in edges: adj[u].append(v); adj[v].append(u)
    seen=set(); result=[]
    for v in range(n):
        if v in seen: continue
        seen.add(v); todo=[v]; comp=[]
        while todo:
            u=todo.pop(); comp.append(u)
            for w in adj[u]:
                if w not in seen: seen.add(w); todo.append(w)
        result.append(comp)
    return result

def join(n,edges,odd):
    """Return indices of an edge subset with prescribed odd vertex set, or None."""
    adj=[[] for _ in range(n)]
    for i,(u,v) in enumerate(edges): adj[u].append((v,i)); adj[v].append((u,i))
    p=list(odd); seen=set(); chosen=[]
    for r in range(n):
        if r in seen: continue
        seen.add(r); order=[r]; parent={r:None}
        for u in order:
            for v,i in adj[u]:
                if v not in seen:
                    seen.add(v); parent[v]=(u,i); order.append(v)
        for v in reversed(order[1:]):
            if p[v]:
                u,i=parent[v]; chosen.append(i); p[u]^=1
        if p[r]: return None
    return chosen

def restore(n,bundles,target,p):
    """Fixed-parity exact constructive lift; None iff that parity profile fails."""
    b=[0]*n; flexible=[]; ids=[]
    for i,((u,v,k),j) in enumerate(zip(bundles,p)):
        assert j in (0,1) and 0<=j<=k
        b[u]+=j; b[v]+=k-j
        if j+2<=k: flexible.append((u,v)); ids.append(i)
    if any((r-x)%2 for r,x in zip(target,b)): return None
    chosen=join(n,flexible,[((r-x)//2)%2 for r,x in zip(target,b)])
    if chosen is None: return None
    answer=list(p)
    for i in chosen: answer[ids[i]]+=2
    actual=[0]*n
    for (u,v,k),j in zip(bundles,answer):
        assert 0<=j<=k
        actual[u]+=j; actual[v]+=k-j
    assert tuple(x%4 for x in actual)==tuple(x%4 for x in target)
    return answer

def nonseparating_masks(n,edges):
    found={}
    for mask in range(1<<len(edges)):
        t=0; remain=[]
        for i,(u,v) in enumerate(edges):
            if mask>>i&1: t^=(1<<u)|(1<<v)
            else: remain.append((u,v))
        if len(components(n,remain))==1: found.setdefault(t,mask)
    return found

def check():
    count=0
    for n in range(1,5):
        edges=list(combinations(range(n),2))
        for mult in product(range(4),repeat=len(edges)):
            bundles=[(*uv,k) for uv,k in zip(edges,mult) if k]
            assert reach(n,bundles)==two_stage(n,bundles)
            count+=1
    print('all small multiplicity profiles:',count,flush=True)
    for missing in (False,True):
        edges=[(u,v) for u in range(3) for v in range(3,6) if not(missing and (u,v)==(0,3))]
        b=[(u,v,2) for u,v in edges]
        masks=nonseparating_masks(6,edges)
        assert len(masks)==32
        all_targets=reach(6,b)
        assert len(all_targets)==4**5
        assert all_targets==two_stage(6,b)
        for t in all_targets:
            p_mask=masks[sum((x%2)<<i for i,x in enumerate(t))]
            assert restore(6,b,t,[(p_mask>>i)&1 for i in range(len(b))]) is not None
        print('doubled K3,3' + (' minus edge' if missing else ''),len(all_targets),'constructive targets',flush=True)
    for b in range(1,7):
        edges=[(u,v,2) for u in range(2) for v in range(2,b+2)]
        target=(1,3)+(0,)*b
        assert target not in reach(b+2,edges)
    print('doubled K2,b obstructions b=1..6',flush=True)

if __name__=='__main__': check()

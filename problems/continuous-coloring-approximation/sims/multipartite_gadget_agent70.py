#!/usr/bin/env python3
"""Exact finite replay of the analytic all-c tight multipartite gadget.
No external packages. Integer distances in units 1/(8n). Not a proof of
all-c hardness; the manuscript proves the construction uniformly.
"""
from itertools import combinations


def construct(c):
    pairs=list(combinations(range(c),2))
    n=c+len(pairs); nxt=lambda i:(i+1)%c
    part=list(range(c,2*c))+[None]*len(pairs)
    trees=[[] for _ in range(c)]
    for a,(u,v) in enumerate(pairs,c):
        i=u if nxt(u)==v else v if nxt(v)==u else min(u,v)
        j=v if i==u else u
        p=nxt(i)
        part[a]=p
        trees[j].append((u,v))
        for w in range(c):
            k=i if w==i or w==j else j if w==p else w
            trees[k].append((w,a))
    terminal=next(a for a in range(c,n) if part[a]==0)
    balls=[(part[a],a,a,0) for a in range(c,n)]
    assert set(part[c:])==set(range(c))
    for k,F in enumerate(trees):
        adj=[[] for _ in range(n)]
        allowed={v for v in range(n) if part[v]!=k}
        for u,v in F:
            assert u in allowed and v in allowed
            adj[u].append(v);adj[v].append(u)
        mark=nxt(k)
        assert len(adj[mark])==1
        root=terminal if k!=0 else 0
        assert root in allowed and root!=mark
        stack=[(root,-1,0)];seen=set()
        while stack:
            v,p,d=stack.pop()
            assert v not in seen;seen.add(v)
            if p>=0:
                t=1 if v==mark else n+1-d
                assert 0<t<4*n
                balls.append((k,v,p,t))
            for w in adj[v]:
                if w!=p:stack.append((w,v,d+1))
        assert seen==allowed and len(F)==len(allowed)-1
    return n,part,terminal,balls


def verify(c):
    n,part,terminal,balls=construct(c)
    L=8*n;R=L//2
    edges=[(u,v) for u,v in combinations(range(n),2) if part[u]!=part[v]]
    supports=[(min(v,w),max(v,w)) for _,v,w,_ in balls if v!=w]
    assert sorted(supports)==[(u,v) for u,v in edges if u<c]
    def vd(u,v):return 0 if u==v else L if part[u]!=part[v] else 2*L
    def tovertex(p,u):
        _,v,w,t=p
        if v==w:return vd(v,u)
        return min(vd(v,u)+t,vd(w,u)+L-t)
    def dist(p,q):
        _,v,w,t=p;_,x,y,s=q
        if v==w:return tovertex(q,v)
        if x==y:return tovertex(p,x)
        ans=min(tovertex(p,x)+s,tovertex(p,y)+L-s)
        if (v,w)==(x,y):ans=min(ans,abs(t-s))
        if (v,w)==(y,x):ans=min(ans,abs(L-t-s))
        return ans
    sep=L+2*n
    for k in range(c):
        group=[p for p in balls if p[0]==k]
        for p,q in combinations(group,2):sep=min(sep,dist(p,q))
    assert sep>L
    vertex_dist=[min(tovertex(p,v) for p in balls) for v in range(n)]
    assert vertex_dist==[1]*c+[0]*(n-c)
    # Each edge with support has prefix R+t and suffix from nearest center
    # at its head. All other edges have two vertex balls.
    orient={(min(v,w),max(v,w)):(v,w,t) for _,v,w,t in balls if v!=w}
    for u,v in edges:
        if (u,v) in orient:
            x,y,t=orient[u,v];assert R+t+R-vertex_dist[y]>=L
        else:assert vertex_dist[u]==vertex_dist[v]==0
    for p in balls:
        if p[1:]==(terminal,terminal,0):assert p[0]==0
        else:
            assert tovertex(p,terminal)>R
            if p[0]==0:assert tovertex(p,terminal)>L
    assert len(supports)==c*(n-1)-(n-c)
    print(f'c={c:2d} n={n:3d} edges={len(edges):6d} centers={len(balls):5d} separation={sep}/{L}: PASS')

if __name__=='__main__':
    for c in range(3,17):verify(c)
    print('14 all-palette finite exact replays PASS')

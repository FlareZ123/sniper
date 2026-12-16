#!/usr/bin/env python3
"""Exact local table and explicit no-forbidden separator construction.

Only the finite local table and the explicit witness are used in the proof;
optional direct m=4/5 orbit scans are independent diagnostics of the reduction.
Standard library, no randomness.
"""
from itertools import combinations_with_replacement

ROWS = (94, 81, 17, 1, 39, 80, 35)
PORTS = (5, 49, 16)
A, B, D1, D2 = 27, 50, 38, 43
EXPECTED = {
    27:(0,11,27),31:(15,15,31),38:(38,38,38),43:(42,43,42),
    46:(46,46,46),47:(47,47,47),50:(0,50,34),54:(54,54,54),
    57:(57,57,57),58:(42,58,42),59:(59,59,59),61:(61,61,61),
    62:(62,62,62),63:(63,63,63),
}


def local(s,u):
    return all((s>>j)&1 or (r&s).bit_count()+sum((u>>b&1)*(PORTS[b]>>j&1) for b in range(2)) != 1 for j,r in enumerate(ROWS))


def local_max(s,u):
    w = [t for t in range(64) if t & ~s == 0 and local(t,u)]
    if not w:return None
    ans=0
    for t in w:ans|=t
    assert local(ans,u)
    return ans


def build(m):
    """Return bit adjacency rows, separator ids, copy maps, triangle maps."""
    g=[0]*3
    def vertex():
        g.append(0);return len(g)-1
    def edge(u,v):
        assert u!=v
        g[u]|=1<<v;g[v]|=1<<u
    def pair(neighbors):
        ns=set(neighbors);assert len(ns)>=2
        for _ in range(2):
            v=vertex()
            for w in ns:edge(v,w)
    copies=[]
    for _ in range(m):
        x=[(vertex(),vertex()) for _ in range(6)]
        f=[(vertex(),vertex()) for _ in range(2)]
        for group in x+f:pair(group)
        for b in range(2):pair((b,f[b][0]))
        for j,r in enumerate(ROWS):
            ns=[x[i][0] for i in range(6) if r>>i&1]
            if j<6:ns.extend(x[j])
            ns.extend(f[b][0] for b in range(2) if PORTS[b]>>j&1)
            pair(ns)
        for b in range(3):
            for j in range(6):
                if PORTS[b]>>j&1:
                    edge(b,x[j][0])
                    if b<2:
                        for v in x[j]:
                            for w in f[b]:edge(v,w)
        copies.append((x,f))
    tris=[]
    for _ in range(2):
        t=[vertex() for _ in range(3)]
        for i in range(3):edge(t[i],t[(i+1)%3])
        edge(2,t[0]);tris.append(t)
    assert len(g)==50*m+9
    assert min(r.bit_count() for r in g)>=2
    seen=1
    while 1:
        nxt=seen
        for i,r in enumerate(g):
            if seen>>i&1:nxt|=r
        if nxt==seen:break
        seen=nxt
    assert seen==(1<<len(g))-1
    return g,copies,tris


def lifted(copies,masks,u,tri=()):
    F=u
    for (x,f),s in zip(copies,masks):
        for j in range(6):
            if s>>j&1:
                for v in x[j]:F|=1<<v
        for b in range(2):
            if u>>b&1:
                for v in f[b]:F|=1<<v
    for v in tri:F|=1<<v
    return F


def is_fort(g,F):
    return bool(F) and all(F>>i&1 or (r&F).bit_count()!=1 for i,r in enumerate(g))


def closure(g,W):
    while True:
        old=W
        for i,r in enumerate(g):
            if not (W>>i&1):
                q=r&W
                if q and not(q&(q-1)):W^=q
        if W==old:return W


def minimal(g,F):
    if not is_fort(g,F):return False
    x=F
    while x:
        b=x&-x;x-=b
        if closure(g,F^b):return False
    return True


def abstract_minimal(masks,tri=False):
    """An independent finite exact test: maximal feasible subfort, then
    force every selected boundary coordinate with singleton selected neighbor.
    Exterior triangle is represented by its two selected vertices, always
    removed together.  It has exactly one selected neighbor at b.
    """
    def largest(u,allowed,triangle):
        ss=[local_max(s,u) for s in allowed]
        if None in ss:return False
        allowed=list(allowed)
        while True:
            counts=[sum((s&p).bit_count() for s in ss)+(triangle and i==2) for i,p in enumerate(PORTS)]
            bad=next((i for i in range(3) if not(u>>i&1) and counts[i]==1),None)
            if bad is None:return bool(u or triangle or any(ss))
            if bad==2 and triangle:triangle=False;continue
            j=next(j for j,s in enumerate(ss) if s&PORTS[bad])
            allowed[j]&=~(ss[j]&PORTS[bad]);ss[j]=local_max(allowed[j],u)
            if ss[j] is None:return False
    bc=sum((s&PORTS[2]).bit_count() for s in masks)+tri
    if bc==1:return False
    for i,s in enumerate(masks):
        for j in range(6):
            if s>>j&1 and largest(3,masks[:i]+(s^(1<<j),)+masks[i+1:],tri):return False
    if tri and largest(3,masks,False):return False
    return not any(largest(u,masks,tri) for u in (0,1,2))


def main():
    table={s:tuple(local_max(s,u) for u in range(3)) for s in range(64) if local(s,3)}
    assert table==EXPECTED
    print('local table PASS',len(table),'allowed T masks')
    g,copies,tris=build(4)
    F=lifted(copies,(A,B,D1,D2),3)
    assert minimal(g,F)
    print('explicit witness PASS',len(g),'vertices',F.bit_count(),'selected vertices, all one-deletion closures empty')
    # Compare abstract and direct on every finite orbit at m=4, and on all
    # abstract m=5 orbits. This is diagnostic only; the all-m theorem is analytic.
    for m in (4,5):
        g,copies,tris=build(m)
        counts=[0,0];tested=0
        for masks in combinations_with_replacement(table,m):
            for tri in (False,True):
                tested+=1
                ok=abstract_minimal(masks,tri)
                counts[tri]+=ok
                if m==4:
                    F=lifted(copies,masks,3,tris[0][:2] if tri else ())
                    assert minimal(g,F)==ok,(masks,tri)
        assert counts==([1,0] if m==4 else [0,0]),counts
        print('m',m,'orbits (including exterior triangle)',tested,'minimal by type',counts)


if __name__=='__main__':main()

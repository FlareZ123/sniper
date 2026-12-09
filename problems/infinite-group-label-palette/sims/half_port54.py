#!/usr/bin/env python3
"""Literal constructor and independently checked examples for the half-port theorem.
Python 3 standard library only.  Network paths (u,v,L) use v=None for private arms.
All hubs are numbered 0..n-1.  Path interiors and leaves are fresh.
"""
from collections import deque
from itertools import permutations, product
import random

C = range(3)
BG = 2
PAIRS = [(m,a,b) for m,a,b in permutations(C)]


def marker_profile(m):
    return tuple(int(c != m) for c in range(2))


def inward(m,a,b):
    return any(abs(int(c != m) - int(a == c) - int(b == c)) == 1 for c in range(2))


def leaf_ok(m,a):
    return m == BG or a == BG


def local_choices(s,f,g,bad):
    for m,a,b in PAIRS:
        if m in bad:
            continue
        if s == 0 or (
            s == 1 and leaf_ok(m,b) or
            s == 2 and a != f or
            s == 3 and a != f and leaf_ok(m,b) or
            s == 4 and a != f and b != g or
            s == 5 and a != BG and b == BG or
            s == 6 and a != BG and b == BG and a != f or
            s == 7 and leaf_ok(m,a) and leaf_ok(m,b)
        ):
            yield m,a,b


def make_word(L,a,b,m,n):
    """Fixed hub endpoint colors a,b (b=None on a pendant), two-state-memory DP."""
    if L == 1:
        assert b is None or a == b
        return [a]
    states = {(a,): [a]}
    for i in range(1,L):
        nxt = {}
        for last,w in states.items():
            for x in C if b is None or i != L-1 else (b,):
                if i == 1 and not inward(m,a,x):
                    continue
                if i >= 2 and x == last[-2]:
                    continue
                if i == L-1 and b is not None and not inward(n,x,last[-1]):
                    continue
                nxt[(last[-1],x)] = w+[x]
        states = nxt
    assert states, (L,a,b,m,n)
    return next(iter(states.values()))


def inventory(n,paths):
    deg=[0]*n
    eligible=[[] for _ in range(n)]
    direct_leaf=set()
    for e,(u,v,L) in enumerate(paths):
        assert 0<=u<n and (v is None or 0<=v<n)
        assert L>=1 and (u != v or L>=3)
        deg[u]+=1
        if v is not None:
            deg[v]+=1
        if v is None or L>=3:
            eligible[u].append((e,0))
            if v is not None:
                eligible[v].append((e,1))
            if v is None and L==1:
                direct_leaf.add((e,0))
    capacity=[]
    for u,ports in enumerate(eligible):
        if deg[u]<2:
            return None
        nonleaf=sum(p not in direct_leaf for p in ports)
        if len(ports)>=2 and nonleaf:
            capacity.append(2)
        elif len(ports)==1 and nonleaf:
            capacity.append(1)
        elif len(ports)>=2:
            capacity.append(0)
        else:
            return None
    direct=[[] for _ in range(n)]
    mult=[[] for _ in range(n)]
    loops=[[] for _ in range(n)]
    for e,(u,v,L) in enumerate(paths):
        if v is None:
            continue
        if L==1 and abs(deg[u]-deg[v])!=1:
            direct[u].append(v); direct[v].append(u)
            mult[u].append(v); mult[v].append(u)
        if L==3:
            if u==v:
                loops[u].append((e,0))
            else:
                mult[u].append(v); mult[v].append(u)
    return deg,eligible,direct_leaf,capacity,direct,mult,loops


def elimination(n,mult,loops,capacity):
    """Greedy deletion is exact because remaining degrees only decrease."""
    degree=[len(mult[u])+len(loops[u]) for u in range(n)]
    ready=deque(u for u in range(n) if degree[u]<=capacity[u])
    removed=[False]*n
    order=[]
    while ready:
        u=ready.popleft()
        if removed[u] or degree[u]>capacity[u]:
            continue
        removed[u]=True; order.append(u)
        for v in mult[u]:
            if not removed[v]:
                degree[v]-=1
                if degree[v]==capacity[v]:
                    ready.append(v)
    return order if len(order)==n else None


def construct(n,paths):
    inv=inventory(n,paths)
    if inv is None:
        return None
    deg,eligible,leaf,cap,direct,mult,loops=inv
    order=elimination(n,mult,loops,cap)
    if order is None:
        return None
    pos={u:i for i,u in enumerate(order)}
    outgoing=[list(loops[u]) for u in range(n)]
    for e,(u,v,L) in enumerate(paths):
        if v is not None and u!=v and L==3:
            if pos[u]<pos[v]:
                outgoing[u].append((e,0))
            else:
                outgoing[v].append((e,1))
    chosen=[[] for _ in range(n)]
    shape=[None]*n
    for u in range(n):
        r=len(outgoing[u])
        assert r+sum(pos[v]>pos[u] for v in direct[u])<=cap[u]
        if cap[u]==1:
            chosen[u]=eligible[u]+[None]
            shape[u]=5+r
        elif cap[u]==0:
            chosen[u]=eligible[u][:2]
            shape[u]=7
        else:
            chosen[u]=outgoing[u].copy()
            unused=[p for p in eligible[u] if p not in chosen[u]]
            unused.sort(key=lambda p: p in leaf)
            chosen[u]+=unused[:2-r]
            assert len(chosen[u])==2 and sum(p in leaf for p in chosen[u])<=1
            if r==0 and chosen[u][0] in leaf:
                chosen[u].reverse()
            shape[u]=2*r+int(chosen[u][1] in leaf) if r<2 else 4
    selected={p for pp in chosen for p in pp if p is not None}
    kinds={}
    colors={}
    for u in reversed(order):
        fs=[]
        for e,j in outgoing[u]:
            x,y,L=paths[e]
            if x==y:
                # Force first port a marker, even if the second is selected.
                fs.append(BG)
            else:
                opp=(e,1-j)
                fs.append(colors[opp] if opp in selected else BG)
        fs += [BG]*(2-len(fs))
        bad=[kinds[v] for v in direct[u] if pos[v]>pos[u]]
        m,a,b=next(local_choices(shape[u],*fs,bad))
        kinds[u]=m
        for p,c in zip(chosen[u],(a,b)):
            if p is not None:
                colors[p]=c
    words=[]
    for e,(u,v,L) in enumerate(paths):
        a=colors.get((e,0),BG)
        b=None if v is None else colors.get((e,1),BG)
        words.append(make_word(L,a,b,kinds[u],None if v is None else kinds[v]))
    return words,shape,order


def literal(n,paths,words):
    """Independent actual edge expansion and incident-coordinate unit test."""
    adj=[[] for _ in range(n)]
    edges=set()
    for (u,v,L),w in zip(paths,words):
        assert len(w)==L
        prev=u
        for i,c in enumerate(w):
            if i==L-1 and v is not None:
                nxt=v
            else:
                nxt=len(adj); adj.append([])
            e=tuple(sorted((prev,nxt)))
            assert prev!=nxt and e not in edges, (e,paths)
            edges.add(e)
            adj[prev].append(c); adj[nxt].append(c)
            prev=nxt
    counts=[tuple(a.count(c) for c in C) for a in adj]
    for u,v in edges:
        assert any(abs(x-y)==1 for x,y in zip(counts[u],counts[v])), (u,v,counts[u],counts[v],paths,words)
    return len(edges)


def regressions():
    # Finite local lemma, checked separately from Lean.
    caps=[2,2,1,1,0,1,0,0]
    local=0
    for s,f,g,x,y in product(range(8),C,C,range(4),range(4)):
        bad=[i for i in (x,y) if i!=3]
        if len(bad)<=caps[s]:
            assert list(local_choices(s,f,g,bad))
            local+=1
    # Noncactus fan: central hub has arbitrarily many mandatory L3 paths.
    cases=[]
    for t in (3,4,10,101,1000):
        paths=[(0,j,3) for j in range(1,t+1)]+[(j,j+1,1) for j in range(1,t)]+[(j,None,1) for j in range(1,t+1)]
        cases.append((t+1,paths))
    # No private arms at all; L3 skeleton cycle, plus direct chords.
    cases.append((6,[(i,(i+1)%6,3) for i in range(6)]+[(0,2,1),(2,4,1)]))
    # Thin endpoint, returning L3, leaf-only hub, both endpoints selected on long paths.
    cases.append((4,[(0,1,3),(0,2,2),(1,1,3),(1,3,4),(2,None,1),(2,None,1),(2,3,1),(3,None,1)]))
    # Leaf-only hub with no later bad neighbor, and one thin long port.
    cases.append((3,[(0,1,1),(1,2,1),(0,None,1),(0,None,1),(1,None,2),(1,None,3),(2,0,2),(2,None,4)]))
    # Two returning triangles are a legitimate two-obligation hub.
    cases.append((1,[(0,0,3),(0,0,3)]))
    total=0; shapes=set()
    for n,p in cases:
        z=construct(n,p)
        assert z is not None,(n,p)
        w,s,o=z; total+=literal(n,p,w); shapes.update(s)
    # Seeded general mixed networks, including repeated physical paths and loops.
    rng=random.Random(541203)
    accepted=0; rejected=0; brute=0
    for rep in range(2500):
        n=rng.randrange(1,35)
        p=[]
        for u in range(n):
            r=rng.randrange(3)
            for _ in range(r):
                if rng.randrange(7)==0:
                    p.append((u,u,3))
                elif u+1<n:
                    v=rng.randrange(u+1,n)
                    L=rng.choice((1,3,3))
                    if L==1 and (u,v,1) in p:
                        L=3
                    p.append((u,v,L))
            for _ in range(rng.randrange(3)):
                if u+1<n:
                    p.append((u,rng.randrange(u+1,n),rng.choice((2,4,5,6,9))))
            for _ in range(rng.randrange(4)):
                p.append((u,None,rng.choice((1,1,2,3,5))))
        inv=inventory(n,p)
        z=construct(n,p)
        if inv is not None and n<=7:
            deg,eligible,leaf,cap,direct,mult,loops=inv
            feasible=False
            for order in permutations(range(n)):
                pos={u:i for i,u in enumerate(order)}
                if all(len(loops[u])+sum(pos[v]>pos[u] for v in mult[u])<=cap[u] for u in range(n)):
                    feasible=True; break
            assert feasible==(z is not None)
            brute+=1
        if z is None:
            rejected+=1; continue
        w,s,o=z; total+=literal(n,p,w); shapes.update(s); accepted+=1
    assert shapes==set(range(8)),shapes
    print(f'PASS local={local}, targeted={len(cases)}, random={accepted}, rejected={rejected}, brute_orders={brute}, literal_edges={total}, shapes={sorted(shapes)}')


if __name__=='__main__':
    regressions()

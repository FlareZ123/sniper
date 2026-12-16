#!/usr/bin/env python3
"""Literal reciprocal-palette construction; standard library only.
A piece (u,v,L) joins hubs u,v by a private path of length L; v=None
means a private pendant path. u=v is a returning path (L>=3).
A distinct-hub L=1 is a direct edge. Hub order is reverse index order.
"""
from collections import Counter, defaultdict
from itertools import product
from math import gcd
from random import Random


def profile(b, d):
    a = 7
    c = 11 if d % 2 == 0 else 4 if d % 3 == 2 else 6
    p = [0]*3
    p[b], p[(b+1)%3], p[(b+2)%3] = d-a-c, a, c
    return tuple(p)


def primitive(p,q):
    return gcd(*(a-b for a,b in zip(p,q))) == 1


def pair(a,b):
    return tuple(int(i==a)+int(i==b) for i in range(3))


def single(a):
    return tuple(int(i==a) for i in range(3))


def fill(P,Q,L,a,b):
    """Literal first/last colors, all middle profiles checked."""
    if L == 2:
        return [a,b] if primitive(P,pair(a,b)) and primitive(Q,pair(a,b)) else None
    if L == 3 and a == b:
        return None
    states = {(a,x):[a,x] for x in range(3) if primitive(P,pair(a,x))}
    for i in range(2,L):
        nxt = {}
        for (x,y),w in states.items():
            for z in ([b] if i==L-1 else range(3)):
                if z!=x and (i<L-1 or primitive(Q,pair(y,z))):
                    nxt[y,z]=w+[z]
        states=nxt
    return next(iter(states.values()),None)


def construct(bulk,pieces):
    n=len(bulk)
    deg=[0]*n
    for u,v,L in pieces:
        assert L>=1 and (u!=v or L>=3)
        deg[u]+=1
        if v is not None: deg[v]+=1
    P=[profile(b,d) for b,d in zip(bulk,deg)]
    if any(min(p)<0 for p in P): return None
    fixed=[[0]*3 for _ in range(n)]
    ends=[]
    resources=[]
    def add(mand,choices):
        resources.append((mand,choices))
    def marks(u): return [c for c in range(3) if c!=bulk[u]]
    def opts(i,side,u): return [(i,side,u,c) for c in marks(u)]
    for i,(u,v,L) in enumerate(pieces):
        a=bulk[u]; b=None if v is None else bulk[v]
        ends.append([a,b])
        if L==1 and v is not None:
            if a==b: return None
            c=bulk[min(u,v)]
            ends[i]=[c,c]
            for w in (u,v):
                if c!=bulk[w]: fixed[w][c]+=1
        elif v is None:
            choices=opts(i,0,u)
            if L==1: choices=[o for o in choices if primitive(P[u],single(o[-1]))]
            add(False,choices)
        elif L==2 and a!=b:
            add(False,[(i,0,u,b)])
            add(False,[(i,1,v,a)])
        elif L==2:
            add(False,opts(i,0,u)+opts(i,1,v))
        elif L==3 and a!=b:
            c=3-a-b
            add(False,[(i,0,u,c),(i,1,v,c)])
        elif L==3:
            add(True,opts(i,0,u)+opts(i,1,v))
        else:
            add(False,opts(i,0,u));add(False,opts(i,1,v))
    slots={}
    for u in range(n):
        for c in marks(u):
            k=P[u][c]-fixed[u][c]
            if k<0: return None
            slots[u,c]=[(u,c,j) for j in range(k)]
    neighbors=[]
    for mand,choices in resources:
        d={}
        for choice in choices:
            i,side,u,c=choice
            for s in slots[u,c]: d.setdefault(s,choice)
        neighbors.append(d)
    match={}
    def augment(r,seen):
        for s in neighbors[r]:
            if s in seen: continue
            seen.add(s)
            if s not in match or augment(match[s],seen):
                match[s]=r
                return True
        return False
    order=sorted(range(len(resources)),key=lambda r:not resources[r][0])
    for r in order:
        ok=augment(r,set())
        if not ok and resources[r][0]: return None
    if len(match)!=sum(map(len,slots.values())): return None
    assert len(set(match.values()))==len(match)
    for s,r in match.items():
        i,side,u,c=neighbors[r][s]
        ends[i][side]=c
    # Expand all pieces into a literal simple graph, including every leaf.
    edges=[];nextv=n
    for i,(u,v,L) in enumerate(pieces):
        a,b=ends[i]
        if L==1:
            if v is None: v=nextv;nextv+=1
            edges.append((u,v,a));continue
        if v is None:
            for c in range(3):
                w=fill(P[u],single(c),L,a,c)
                if w is not None: break
            else: raise AssertionError('pendant fill')
            v=nextv;nextv+=1
        else:
            w=fill(P[u],P[v],L,a,b)
            assert w is not None,(u,v,L,P[u],P[v],a,b)
        vs=[u]+list(range(nextv,nextv+L-1))+[v]
        nextv+=L-1
        edges.extend(zip(vs,vs[1:],w))
    assert len({tuple(sorted((u,v))) for u,v,c in edges})==len(edges)
    assert all(u!=v for u,v,c in edges)
    counts=[[0]*3 for _ in range(nextv)]
    for u,v,c in edges:
        counts[u][c]+=1;counts[v][c]+=1
    assert list(map(tuple,counts[:n]))==P
    assert all(primitive(counts[u],counts[v]) for u,v,c in edges)
    return len(edges)


def twotree(n,rng):
    bulk=[0,1,2];es=[(0,1),(0,2),(1,2)]
    for u in range(3,n):
        v,w=rng.choice(es)
        bulk.append(3-bulk[v]-bulk[w])
        es.extend([(v,u),(w,u)])
    return bulk,es


def check_local():
    k=0
    for b,d,a,c in product(range(3),range(18,96),range(3),range(3)):
        if a==c or b in (a,c):
            assert primitive(profile(b,d),pair(a,c));k+=1
        assert primitive(profile(b,d),single(b))
    for b,c,d,e in product(range(3),range(3),range(18,54),range(18,54)):
        if b!=c: assert primitive(profile(b,d),profile(c,e));k+=1
    D=12252242
    for a,c in product(range(18),repeat=2):
        if a+c<=17 or max(a,c)<=10:
            p=(D-a-c,a,c)
            valid=all(primitive(p,pair(x,y)) for x,y in product(range(3),repeat=2) if x==y or 0 in (x,y))
            assert valid == ((a,c)==(1,1))
    return k


def main():
    rng=Random(5418);local=check_local();tested=total=0
    for n in [3,4,5,10,30,100,300,1000]:
        for _ in range(8 if n<100 else 2):
            b,es=twotree(n,rng);pieces=[]
            for u,v in es:
                pieces += [(u,v,2)]*rng.randint(11,15)
                if rng.randrange(2):pieces.append((u,v,1))
                pieces += [(u,v,rng.randint(3,8)) for _ in range(rng.randrange(4))]
            for u in range(n):
                pieces += [(u,None,rng.randint(1,8)) for _ in range(rng.randrange(4))]
                if rng.randrange(3)==0:pieces.append((u,u,rng.randint(4,8)))
                if rng.randrange(3)==0:pieces.append((u,u,3))
            z=construct(b,pieces);assert z is not None
            tested+=1;total+=z
    # Same-bulk optional length-two resources and mandatory length-three paths.
    for _ in range(60):
        b=[0,0,1,2];pieces=[(u,v,2) for u,v in [(0,2),(0,3),(1,2),(1,3),(2,3)] for _ in range(11)]
        pieces += [(0,1,2)]*rng.randint(1,20)+[(0,1,3)]*rng.randint(1,5)
        pieces += [(u,u,3) for u in range(4)]
        pieces += [(0,2,1),(0,3,1),(1,2,1),(1,3,1),(2,3,1)]
        z=construct(b,pieces);assert z is not None
        tested+=1;total+=z
    print(f'PASS local={local} literal_networks={tested} literal_edges={total}')

if __name__=='__main__':main()

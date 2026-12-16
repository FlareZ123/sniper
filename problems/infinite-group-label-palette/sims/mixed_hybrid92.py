#!/usr/bin/env python3
"""Exact local certificate + literal graph constructor for mixed zero/positive L2.
Python 3 stdlib. All finite closure cases, then deterministic graph diagnostics.
"""
from functools import lru_cache
from itertools import product, combinations_with_replacement
import random

C = range(3)
P = list(product(C,C,C))
T = list(product(C,range(2),range(2)))
L = list(product(range(2),range(4)))

def typ(p): return (p[0],p[1]%2,p[2]%2)
def mark(p,cs): return tuple(cs.count((p[0]+j)%3) for j in (1,2))
def safe(p,cs): return any((a-b)%2 for a,b in zip(p[1:],mark(p,cs)))
def unit(p,cs): return any(abs(a-b)==1 for a,b in zip(p[1:],mark(p,cs)))
def at(p,c): return p[(c-p[0])%3] if c!=p[0] else 0
def even(p): return p[1]%2==p[2]%2==0
def rel(p,q):
    if p[0]==q[0]: return even(p)==even(q)
    return even(p) or even(q) or (at(p,q[0])%2==at(q,p[0])%2==1)
def direct(p,q):
    return any((at(p,c)-at(q,c))%2 for c in C if c not in (p[0],q[0]))

@lru_cache(None)
def opts(p,k,label):
    d,l=label; a,b=p[0],k[0]
    if d and not direct(p,k): return {}
    good=[z for z in C if safe(p,[a,z]) and safe(k,[a,z])]
    if l==3 and b not in good: return {}
    out={}
    for e in C:
        if e==a: continue
        for zs in combinations_with_replacement(good,l):
            v=mark(k,[e,*zs]+[a]*d)
            if all(x<=y for x,y in zip(v,k[1:])): out[v]=(e,zs)
    return out

@lru_cache(None)
def leafopts(k,r):
    good=[z for z in C if safe(k,[z])]; out={}
    for zs in combinations_with_replacement(good,r):
        v=mark(k,list(zs))
        if all(x<=y for x,y in zip(v,k[1:])): out[v]=zs
    return out

@lru_cache(None)
def extension(p,q,l,m,r):
    for k in P:
        if not (rel(p,k) and rel(q,k)): continue
        for x,u in opts(p,k,l).items():
            for y,v in opts(q,k,m).items():
                z=tuple(a-b-c for a,b,c in zip(k[1:],x,y))
                if z in leafopts(k,r): return k,u,v,leafopts(k,r)[z]
    return None

def finite_checks():
    n=0
    for p,q in product(T,repeat=2):
        if not rel(p,q): continue
        for l,m,r in product(L,L,range(3)):
            assert extension(p,q,l,m,r) is not None, (p,q,l,m,r)
            n+=1
    assert n==18432, n
    local=0
    for p,a in product(P,C):
        assert len([z for z in C if unit(p,[a,z])])>=2
        for e in C:
            if a!=e:
                assert len([z for z in C if unit(p,[a,e,z])])>=2
                local+=1
    print('PASS',n,'ordered extension cases;',local,'decorated lists and 81 inward lists')

class Graph:
    def __init__(self,n): self.adj=[[] for _ in range(n)]
    def vertex(self): self.adj.append([]); return len(self.adj)-1
    def edge(self,u,v,c):
        assert u!=v and all(w!=v for w,_ in self.adj[u]); self.adj[u].append((v,c)); self.adj[v].append((u,c))
    def path(self,u,v,word):
        for c in word[:-1]:
            w=self.vertex(); self.edge(u,w,c); u=w
        self.edge(u,v,word[-1])
    def verify(self):
        cs=[[sum(c==i for _,c in row) for i in C] for row in self.adj]
        n=0
        for u,row in enumerate(self.adj):
            for v,_ in row:
                if u<v:
                    assert any(abs(a-b)==1 for a,b in zip(cs[u],cs[v])),(u,v,cs[u],cs[v]); n+=1
        return n

def piece(g,u,v,p,q,a,b,D,rng):
    assert a!=b
    if D:
        z=next(z for z in C if unit(p,[a,b,z]) and unit(q,[a,b,z]))
        w=g.vertex(); g.edge(u,w,a); g.edge(v,w,b)
        t=g.vertex(); g.edge(w,t,z)
        # Private leaf can be extended to an arbitrary rooted tree.
        j=next(j for j in (a,b) if j!=z); child=next(c for c in C if c not in (j,z))
        branch(g,t,z,child,rng,2)
    else:
        z=next(z for z in C if unit(p,[a,z]) and unit(q,[b,z])); g.path(u,v,[a,z,b])

def branch(g,v,inc,child,rng,depth):
    if depth<=0:return
    for _ in range(rng.randrange(3)):
        w=g.vertex(); g.edge(v,w,child)
        branch(g,w,child,next(c for c in C if c not in (inc,child)),rng,depth-1)

def neutral_tree(g,v,p,rng):
    # First private vertex has >=1 child, hence can be made safe without a marker at v.
    b=p[0]; a=(b+1)%3; c=(b+2)%3; w=g.vertex();g.edge(v,w,b)
    k=rng.randrange(1,5)
    cols=[c]*k if p[1]==1 else [a]+[c]*(k-1)
    for z in cols:
        t=g.vertex();g.edge(w,t,z);branch(g,t,z,next(x for x in C if x not in (b,z)),rng,2)

def long_word(p,q,n):
    # DP for arbitrary length; no exponential enumeration.
    a,b=p[0],q[0]
    cur={(a,z):[a,z] for z in C if unit(p,[a,z])}
    for i in range(2,n):
        nxt={}
        for (x,y),w in cur.items():
            for z in C:
                if z==x or (i==n-2 and not unit(q,[b,z])) or (i==n-1 and z!=b):continue
                nxt[y,z]=w+[z]
        cur=nxt
    assert cur
    return next(iter(cur.values()))

def trial(seed):
    rng=random.Random(seed); n=rng.randrange(3,25);g=Graph(n)
    leaves=[rng.randrange(3) for _ in range(n)]
    states=[(0,0,1),(0,1,0)]+[None]*(n-2)
    def bundle(u,v,lab,k,choice):
        d,l=lab; e,zs=choice; p,q=states[u],states[v]
        piece(g,u,v,p,q,p[0],e,rng.randrange(2),rng)
        if d:g.edge(u,v,p[0])
        for z in [*zs]+[q[0]]*(k-l):g.path(u,v,[p[0],z])
    piece(g,0,1,states[0],states[1],2,1,rng.randrange(2),rng)
    if rng.randrange(2):g.edge(0,1,0)
    for _ in range(rng.randrange(20)):g.path(0,1,[0,0])
    for u in (0,1):
        for _ in range(leaves[u]):g.edge(u,g.vertex(),0)
    edges=[(0,1)]
    for v in range(2,n):
        u,w=rng.choice(edges);k,j=rng.randrange(20),rng.randrange(20)
        l,m=(rng.randrange(2),min(3,k)),(rng.randrange(2),min(3,j))
        ans=extension(typ(states[u]),typ(states[w]),l,m,leaves[v]);assert ans
        states[v],a,b,cs=ans
        bundle(u,v,l,k,a);bundle(w,v,m,j,b)
        for z in cs:g.edge(v,g.vertex(),z)
        edges.extend([(u,v),(w,v)])
    for u in range(n):
        if rng.randrange(2):neutral_tree(g,u,states[u],rng)
        if rng.randrange(2):
            v=rng.randrange(n);g.path(u,v,long_word(states[u],states[v],rng.randrange(4,15)))
    for v,p in enumerate(states):assert mark(p,[c for _,c in g.adj[v]])==p[1:]
    return g.verify()

if __name__=='__main__':
    finite_checks(); print('PASS 1000 literal graphs,',sum(trial(920000+s) for s in range(1000)),'unit edges')

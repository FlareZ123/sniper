#!/usr/bin/env python3
"""Literal unit-palette constructor for sparse-hybrid 2-tree expansions.
Stdlib only; finite templates are exhaustive, random graphs diagnostic.
"""
from itertools import product
import random
from collections import Counter

P = ((1,1),(1,2),(2,1))
# tail type, head type, eligible tail/head, L2 tail/head, L3 middle, D1 leaf
ROOT = [(0,1,0,1,0,0,1,1),(1,2,2,0,2,2,0,1),(2,0,1,2,1,1,0,2)]
CHILD = [(1,0,0,1,0,0,0,1),(2,0,0,2,0,0,0,2),
         (0,1,0,1,0,2,1,1),(2,1,0,2,0,0,0,1),
         (0,2,0,1,0,1,0,0),(1,2,0,2,0,0,2,1)]
CT = {(r[0],r[1]):r for r in CHILD}

def pair(*cs): return (cs.count(1),cs.count(2))
def unit(p,q): return any(abs(a-b)==1 for a,b in zip(p,q))
def loads(rows,t):
    cs=[]
    for i,j,a,b,c,d,_,_ in rows:
        if i==t: cs += [a,c]
        if j==t: cs += [b,d]
    return pair(*cs)
def inward(t,a): return [c for c in range(3) if unit(P[t],pair(a,c))]

def check_templates():
    for i,j,a,b,c,d,e,l in ROOT+CHILD:
        assert a!=b and unit(P[i],P[j])
        assert all(unit(P[t],pair(c,d)) for t in (i,j))
        assert unit(P[i],pair(a,e)) and unit(P[j],pair(b,e))
        assert all(unit(P[t],pair(a,b,l)) for t in (i,j))
    assert len(CT)==6 and set(CT)=={(i,j) for i in range(3) for j in range(3) if i!=j}
    assert all(r[2]==r[4]==0 for r in CHILD)
    for t in range(3):
        assert loads(ROOT,t)==loads([r for r in CHILD if r[1]==t],t)==P[t]
        assert unit(P[t],(0,0))
        assert all(len(inward(t,a))>=2 for a in range(3))

class Graph:
    def __init__(self,n): self.n=n; self.edges={}
    def new(self): v=self.n; self.n+=1; return v
    def edge(self,u,v,c):
        k=tuple(sorted((u,v))); assert u!=v and k not in self.edges
        self.edges[k]=c
    def path(self,u,v,cs):
        for c in cs[:-1]:
            w=self.new(); self.edge(u,w,c); u=w
        self.edge(u,v,cs[-1])
    def tree(self,u,c,avoid,rng,depth):
        """Fresh root attached by c; choose every root child edge != c,avoid."""
        v=self.new(); self.edge(u,v,c)
        if depth:
            b=next(x for x in range(3) if x not in (c,avoid))
            for _ in range(rng.randrange(4)):
                self.tree(v,b,c,rng,depth-1)
    def bundle(self,u,v,row,kind,direct,rng):
        _,_,a,b,c,d,e,l=row
        if direct:self.edge(u,v,0)
        self.path(u,v,[c,d])
        if kind==0:self.path(u,v,[a,e,b])
        else:
            w=self.new();self.edge(u,w,a);self.edge(v,w,b)
            self.tree(w,l,next(x for x in (a,b) if x!=l),rng,rng.randrange(3))
    def verify(self,types):
        counts=[Counter() for _ in range(self.n)]
        for (u,v),c in self.edges.items():counts[u][c]+=1;counts[v][c]+=1
        for i,t in enumerate(types): assert (counts[i][1],counts[i][2])==P[t]
        for u,v in self.edges: assert unit([counts[u][c] for c in range(3)],[counts[v][c] for c in range(3)])
        return len(self.edges)

def long_word(t,s,L):
    # All endpoints are background.  Choose inward colors; interpolate the
    # two parity chains independently with 3 colors and fixed end values.
    A,B=inward(t,0),inward(s,0)
    if L==4: return [0,next(c for c in A if c),next(c for c in B if c),0]
    if L==5:
        a,b=next((a,b) for a,b in product(A,B) if a!=b)
        return [0,a,1,b,0]
    assert L>=6
    w=[None]*L;w[0]=w[-1]=0;w[1]=A[0];w[-2]=B[0]
    for parity in (0,1):
        xs=list(range(parity,L,2))
        for k in range(1,len(xs)-1):
            i=xs[k]; banned=[w[xs[k-1]]]
            if k==len(xs)-2:banned.append(w[xs[-1]])
            w[i]=next(c for c in range(3) if c not in banned)
    assert w[1] in A and w[-2] in B and all(w[i]!=w[i+2] for i in range(L-2))
    return w

def instance(n,rng):
    T=[0,1,2]; S=[(0,1),(1,2),(2,0)]; owned=[(u,v,r) for (u,v),r in zip(S,ROOT)]
    for v in range(3,n):
        a,b=rng.choice(S);t=3-T[a]-T[b];T.append(t)
        for u in (a,b):owned.append((u,v,CT[T[u],t]));S.append((u,v))
    g=Graph(n)
    for u,v,row in owned:g.bundle(u,v,row,rng.randrange(2),rng.randrange(2),rng)
    # Extra ordinary L2 paths can even join same-type hubs.
    for _ in range(rng.randrange(2*n)):
        u,v=rng.sample(range(n),2);g.path(u,v,[0,0])
    for _ in range(rng.randrange(n)):
        u,v=rng.randrange(n),rng.randrange(n);g.path(u,v,long_word(T[u],T[v],rng.randrange(4,17)))
    for u in range(n):
        witness=next(i for i in (1,2) if P[T[u]][i-1]==1)
        for _ in range(rng.randrange(3)):g.tree(u,0,witness,rng,rng.randrange(4))
    return g.verify(T)

if __name__=='__main__':
    check_templates()
    for t,s,L in product(range(3),range(3),range(4,100)):
        w=long_word(t,s,L);assert all(w[i]!=w[i+2] for i in range(L-2))
        assert w[1] in inward(t,0) and w[-2] in inward(s,0)
    rng=random.Random(9204211)
    ncases=1500; nedges=sum(instance(rng.randrange(3,80),rng) for _ in range(ncases))
    print(f'PASS 9 templates, 864 long-word checks, {ncases} literal graphs, {nedges} unit-edge checks')

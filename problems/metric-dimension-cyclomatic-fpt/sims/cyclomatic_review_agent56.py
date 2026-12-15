#!/usr/bin/env python3
"""Independent full-unit-graph distance-vector regression for the A2 reduction.
No A2 implementation is imported. Includes quadratic-width Sidon codes.
Finite regression only; the reduction theorem is analytic.
"""
from collections import deque
from itertools import product, combinations
from math import isqrt
from random import Random

def prime_after(n):
    p=max(3,n+1)
    while any(p%d==0 for d in range(2,isqrt(p)+1)):
        p+=1
    return p

def codes(n):
    p=prime_after(n)
    out=[2*p*t+t*t%p for t in range(1,n+1)]
    assert len({b-a for a,b in combinations(out,2)})==n*(n-1)//2
    assert out==sorted(set(out))
    return out

class Graph:
    def __init__(self): self.adj=[]
    def vertex(self):
        self.adj.append([])
        return len(self.adj)-1
    def edge(self,a,b):
        assert a!=b and b not in self.adj[a]
        self.adj[a].append(b)
        self.adj[b].append(a)
    def path(self,a,b,L):
        assert L>=1
        seq=[a]+[self.vertex() for _ in range(L-1)]+[b]
        for x,y in zip(seq,seq[1:]): self.edge(x,y)
        return seq
    def hair(self,a,L): self.path(a,self.vertex(),L)
    def fork(self,r):
        f,l1,l2=(self.vertex() for _ in range(3))
        for a,b in [(r,f),(f,l1),(f,l2)]: self.edge(a,b)
        return l1
    def bfs(self,s):
        d=[-1]*len(self.adj); d[s]=0; q=deque([s])
        while q:
            v=q.popleft()
            for u in self.adj[v]:
                if d[u]<0: d[u]=d[v]+1; q.append(u)
        assert min(d)>=0
        return d

def build(classes, edges):
    k=len(classes); W=max(max(c) for c in classes)+1
    K=2*W+4; M=10*K; A=M-K; T=2; U=W+3
    G=Graph(); O=G.vertex()
    terminals=[(G.vertex(),G.vertex()) for _ in range(k+1)]
    projections=[O]
    for pair in terminals:
        for t in pair:
            for _ in range(2): projections.append(G.path(O,t,M)[A])
    selectors=[]
    for i,(a,b) in enumerate(terminals):
        L=2*(W+(i==0))
        selectors.append([G.path(a,b,L),G.path(a,b,L)])
    projections.append(selectors[0][0][1])
    for i in range(1,k+1):
        a,b=terminals[i]; r=G.vertex(); G.edge(O,r)
        projections.append(r)
        G.path(r,a,M-1)
        arm=G.path(r,b,M-1)
        G.hair(arm[W+1],W)  # root has height 1, hair site height W+2
    def pair_gadget(i,j,bad):
        r,p,q=(G.vertex() for _ in range(3))
        G.edge(O,r); projections.append(r)
        G.path(r,p,T-1); G.path(r,q,U-1)
        arm=G.path(p,terminals[i][0],M-T)
        G.path(p,terminals[j][0],M-T)
        G.path(q,terminals[i][1],M-U)
        G.path(q,terminals[j][1],M-U)
        for d in sorted(set(bad)):
            assert 0<d<W
            G.hair(arm[d],W)
    for i,c in enumerate(classes,1):
        pair_gadget(i,0,[W-w for w in range(1,W) if w not in c])
    for i,j in combinations(range(1,k+1),2):
        pair_gadget(i,j,[v-u for u in classes[i-1] for v in classes[j-1] if (u,v) not in edges])
    mandatory=[G.fork(r) for r in projections]
    assert len(mandatory)==6+6*k+k*(k-1)//2
    assert sum(map(len,G.adj))//2-len(G.adj)+1==2*k*k+8*k+4
    h=G.bfs(O)
    assert all(abs(h[u]-h[v])==1 for u,adj in enumerate(G.adj) for v in adj)
    # Group by actual full-graph distances to compulsory landmarks. Only
    # non-singleton groups need be tested against the variable columns.
    groups={}
    for v,row in enumerate(zip(*(G.bfs(s) for s in mandatory))):
        groups.setdefault(row,[]).append(v)
    ambiguous=[vs for vs in groups.values() if len(vs)>1]
    cache={}
    def resolves(w, copies):
        cols=[]
        for i,(x,copy) in enumerate(zip(w,copies),1):
            key=(i,x,copy)
            if key not in cache:
                cache[key]=G.bfs(selectors[i][copy][W-x])
            cols.append(cache[key])
        return all(len({tuple(d[v] for d in cols) for v in vs})==len(vs) for vs in ambiguous)
    def expected(w):
        return all(x in c for x,c in zip(w,classes)) and all((a,b) in edges for a,b in combinations(w,2))
    return W,len(G.adj),resolves,expected

def main():
    for n in range(1,151): codes(n)
    rng=Random(5605692); tested=orders=0
    def trial(classes,edges,exhaustive):
        nonlocal tested,orders
        W,n,resolves,expected=build(classes,edges)
        k=len(classes)
        if exhaustive:
            choices=product(range(1-W,W),repeat=k)
        else:
            legal=list(product(*classes))
            choices=legal+[tuple(rng.randrange(1-W,W) for _ in classes) for _ in range(64)]
            choices+= [(0,)*k,(-1,)*k,(W-1,)*k]
            for w in legal:
                for i in range(k):
                    for bad in [0,-w[i],W-1]:
                        choices.append(w[:i]+(bad,)+w[i+1:])
        for w in choices:
            copies=tuple(rng.randrange(2) for _ in classes)
            actual=resolves(w,copies); exp=expected(w)
            assert actual==exp,(classes,edges,w,copies,actual,exp)
            tested+=1
        orders+=n
    # Small exact synthetic Sidon code instances (full position range).
    cls=[[1,3],[7]]
    for mask in range(4):
        pairs=list(product(*cls))
        trial(cls,{e for i,e in enumerate(pairs) if mask>>i&1},True)
    cls=[[1],[3],[7]]
    pairs=list(combinations([1,3,7],2))
    for mask in range(8):
        trial(cls,{e for i,e in enumerate(pairs) if mask>>i&1},True)
    # Production quadratic-width Sidon codes. All legal tuples plus
    # deterministic adversarial/random illegal coordinates, mixed copies.
    for sizes in [(1,1),(2,2),(1,2,1),(2,1,2)]:
        vals=codes(sum(sizes)); cls=[]; pos=0
        for size in sizes: cls.append(vals[pos:pos+size]); pos+=size
        pairs=[(u,v) for i,j in combinations(range(len(cls)),2) for u in cls[i] for v in cls[j]]
        for mode in range(3):
            edges=set(pairs) if mode==0 else set() if mode==1 else {e for e in pairs if rng.randrange(2)}
            trial(cls,edges,False)
    print(f"PASS: {tested} full graph distance-vector candidate tests; {orders} vertices across distinct graph builds; Sidon n=1..150")
if __name__=="__main__": main()

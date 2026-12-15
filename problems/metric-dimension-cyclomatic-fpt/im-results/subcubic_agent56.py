#!/usr/bin/env python3
"""Independent literal unit-graph checker for the subcubic reduction.
All vertices, including pendant paths and leaf forks, are included in BFS.
No normalized-profile formula is used to decide whether a set resolves.
"""
from array import array
from collections import deque
from itertools import product, combinations
from math import isqrt
from random import Random
import argparse


def sidon(n):
    p = max(3, n+1)
    while any(p % d == 0 for d in range(2, isqrt(p)+1)):
        p += 1
    w = [2*p*t + t*t % p for t in range(1, n+1)]
    assert w == sorted(set(w))
    assert len({b-a for a,b in combinations(w,2)}) == n*(n-1)//2
    return w


class Graph:
    def __init__(self): self.adj = []
    def vertex(self):
        self.adj.append([])
        return len(self.adj)-1
    def edge(self,a,b):
        assert a != b and b not in self.adj[a]
        self.adj[a].append(b); self.adj[b].append(a)
    def path(self,a,b,L):
        assert L >= 1
        seq = [a]+[self.vertex() for _ in range(L-1)]+[b]
        for x,y in zip(seq,seq[1:]): self.edge(x,y)
        return seq
    def hair(self,a,L): self.path(a,self.vertex(),L)
    def fork(self,r):
        f,l1,l2 = (self.vertex() for _ in range(3))
        for a,b in [(r,f),(f,l1),(f,l2)]: self.edge(a,b)
        return l1,l2
    def bfs(self,s):
        d = array('i',[-1])*len(self.adj)
        d[s]=0; q=deque([s])
        while q:
            v=q.popleft()
            for u in self.adj[v]:
                if d[u]<0:
                    d[u]=d[v]+1; q.append(u)
        assert min(d)>=0
        return d
    def ports(self,root,labels,stem=False):
        """Binary tree padded by unary tip paths to common leaf depth."""
        assert len(labels)>=2 and len(labels)==len(set(labels))
        start=root; depth=0
        if stem:
            start=self.vertex(); self.edge(root,start); depth=1
        leaves={}
        def split(v,ls,h):
            if len(ls)==1:
                leaves[ls[0]]=(v,h); return
            m=len(ls)//2
            for half in [ls[:m],ls[m:]]:
                u=self.vertex(); self.edge(v,u); split(u,half,h+1)
        split(start,labels,depth)
        D=max(h for _,h in leaves.values())
        out={}
        for label,(v,h) in leaves.items():
            if h<D:
                u=self.vertex(); self.path(v,u,D-h); v=u
            out[label]=v
        return out,D


def build(classes, edges):
    k=len(classes); assert k>=2
    W=max(map(max,classes))+1
    K=2*W+4; T=2; U=W+3
    G=Graph(); O=G.vertex()
    terminals={(i,s):G.vertex() for i in range(k+1) for s in ('A','B')}
    specs={}
    for i in range(1,k+1):
        specs[('sign',i)]=[(i,'A'),(i,'B')]
        specs[('pair',i,0)]=[(i,'A'),(0,'A'),(i,'B'),(0,'B')]
    for i,j in combinations(range(1,k+1),2):
        specs[('pair',i,j)]=[(i,'A'),(j,'A'),(i,'B'),(j,'B')]
    for t in terminals: specs[('base',)+t]=[t]
    ports,D=G.ports(O,list(specs))
    mergers={}; ds={}
    for t,v in terminals.items():
        incidences=[label for label,ts in specs.items() if t in ts]
        mergers[t],ds[t]=G.ports(v,incidences,stem=True)
    d=max(ds.values()); R=K+D+d+1; M=10*R; A=M-R
    projections=[O]+list(ports.values())
    selectors=[]
    for i in range(k+1):
        a,b=terminals[(i,'A')],terminals[(i,'B')]
        L=2*(W+(i==0))
        selectors.append([G.path(a,b,L),G.path(a,b,L)])
    projections.append(selectors[0][0][1])
    for label,ts in specs.items():
        p=ports[label]
        def arm(r,h,t):
            return G.path(r,mergers[t][label],M-ds[t]-h)
        if label[0]=='base':
            seq=arm(p,0,ts[0]); projections.append(seq[A]); continue
        r=G.vertex(); G.edge(p,r)
        if label[0]=='sign':
            arm(r,1,ts[0]); seq=arm(r,1,ts[1]); G.hair(seq[W+1],W)
            continue
        _,i,j=label
        P,Q=G.vertex(),G.vertex()
        G.path(r,P,T-1); G.path(r,Q,U-1)
        seq=arm(P,T,ts[0]); arm(P,T,ts[1]); arm(Q,U,ts[2]); arm(Q,U,ts[3])
        if j==0:
            bad=[W-w for w in range(1,W) if w not in classes[i-1]]
        else:
            bad=[v-u for u in classes[i-1] for v in classes[j-1] if (u,v) not in edges]
        assert len(bad)==len(set(bad))
        for gap in bad:
            assert 0<gap<W
            G.hair(seq[gap],W)
    forks=[G.fork(r) for r in projections]
    assert len(forks)==6+6*k+k*(k-1)//2
    assert max(map(len,G.adj))==3
    assert sum(map(len,G.adj))//2-len(G.adj)+1==2*k*k+6*k+2
    h=G.bfs(O)
    assert all(abs(h[u]-h[v])==1 for u,adj in enumerate(G.adj) for v in adj)
    assert all(h[v]==D+M for v in terminals.values())
    assert all(h[v]==D for v in ports.values())
    # Fix one leaf per fork; the other is equivalent by an automorphism.
    # The full actual distance vectors, not the proof's formulas, define ties.
    groups={}
    for v,row in enumerate(zip(*(G.bfs(pair[0]) for pair in forks))):
        groups.setdefault(row,[]).append(v)
    ambiguous=[vs for vs in groups.values() if len(vs)>1]
    cache={}
    def resolves(w,copies):
        cols=[]
        for i,(x,copy) in enumerate(zip(w,copies),1):
            key=(i,x,copy)
            if key not in cache: cache[key]=G.bfs(selectors[i][copy][W-x])
            cols.append(cache[key])
        return all(len({tuple(d[v] for d in cols) for v in vs})==len(vs) for vs in ambiguous)
    def expected(w):
        return all(x in c for x,c in zip(w,classes)) and all((a,b) in edges for a,b in combinations(w,2))
    return W,len(G.adj),resolves,expected


def main():
    ap=argparse.ArgumentParser(); ap.add_argument('--quick',action='store_true'); args=ap.parse_args()
    for n in range(1,151): sidon(n)
    rng=Random(5605692); tested=orders=instances=0
    def trial(classes,edges,exhaustive):
        nonlocal tested,orders,instances
        W,n,resolves,expected=build(classes,edges)
        k=len(classes)
        if exhaustive:
            choices=product(range(1-W,W),repeat=k)
        else:
            legal=list(product(*classes))
            choices=legal+[tuple(rng.randrange(1-W,W) for _ in classes) for _ in range(48)]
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
        orders+=n; instances+=1
    cls=[[1,3],[7]]; pairs=list(product(*cls))
    for mask in range(4):
        trial(cls,{e for i,e in enumerate(pairs) if mask>>i&1},True)
    cls=[[1],[3],[7]]; pairs=list(combinations([1,3,7],2))
    for mask in range(8):
        trial(cls,{e for i,e in enumerate(pairs) if mask>>i&1},not args.quick)
    for sizes in ([(1,1),(2,2)] if args.quick else [(1,1),(2,2),(1,2,1),(2,1,2),(1,1,1,1)]):
        vals=sidon(sum(sizes)); cls=[]; pos=0
        for size in sizes: cls.append(vals[pos:pos+size]); pos+=size
        pairs=[(u,v) for i,j in combinations(range(len(cls)),2) for u in cls[i] for v in cls[j]]
        for mode in range(3):
            edges=set(pairs) if mode==0 else set() if mode==1 else {e for e in pairs if rng.randrange(2)}
            trial(cls,edges,False)
    print(f'PASS: {tested} full graph distance-vector candidate tests; {orders} vertices across {instances} graph builds; max degree 3; Sidon n=1..150')
if __name__=='__main__': main()

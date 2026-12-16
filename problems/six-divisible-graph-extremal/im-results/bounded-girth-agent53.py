#!/usr/bin/env python3
"""Bounded-degree/high-girth witnesses; deterministic construction, no solver."""
from collections import Counter
from math import ceil
from argparse import ArgumentParser
from pathlib import Path
from runpy import run_path
_base = run_path(str(Path(__file__).with_name("construct-agent53.py")))
base_sequence, check_sequence = (_base[n] for n in ('base_sequence', 'check_sequence'))
K=6; D=11

def bounded_sequence():
    S=[{j:x for j,x in enumerate(a) if x} for a in base_sequence(False)]
    r=15;signs=0;splits=0
    # Sign splitting: replace selected residues a by -(6-a) in a new row,
    # using five copies of the compensating positive pair (j,new).
    for j in range(15):
        entries=[(i,a[j]) for i,a in enumerate(S) if j in a]
        dp={(0,0):()}
        for i,x in entries:
            nd={}
            for (p,q),sel in dp.items():
                nd[p+x,q]=sel+(False,);nd[p,q+6-x]=sel+(True,)
            dp=nd
        old=sum(x for _,x in entries)
        opts=[(2*max(0,old-D),old,0,(False,)*len(entries))]
        neg=sum(K-x for _,x in entries)
        opts.append((2*max(0,neg-D),neg,1,(True,)*len(entries)))
        for (p,q),sel in dp.items():
            if p and q:
                opts.append((1+2*(max(0,p-(D-K+1))+max(0,q-(D-K+1))),p+q+2*(K-1),2,sel))
        _,_,op,sel=min(opts)
        if op==1:
            for i,x in entries:S[i][j]=K-x
        elif op==2:
            for (i,x),b in zip(entries,sel):
                if b:del S[i][j];S[i][r]=K-x
            S.extend({j:1,r:1} for _ in range(K-1));r+=1;signs+=1
    j=0
    while j<r:
        load=sum(a.get(j,0) for a in S)
        if load<=D:j+=1;continue
        left=K
        for a in S:
            take=min(left,a.get(j,0))
            if not take:continue
            a[j]-=take
            if not a[j]:del a[j]
            a[r]=take;left-=take
            if not left:break
        assert left==0
        # Projection (j)+(r)-(r+1) maps original terms back, pair terms to 0.
        S.extend({j:1,r+1:1} for _ in range(K-1))
        S.extend({r:1,r+1:1} for _ in range(K-1))
        r+=2;splits+=1
    assert len(S)-5*r==1 and max(sum(a.get(j,0) for a in S) for j in range(r))<=D
    return S,r,signs,splits

class Blueprint:
    def __init__(self,r):self.side=[0]*r;self.edges=[];self.pads=[]
    def v(self,s):self.side.append(s);return len(self.side)-1
    def edge(self,u,v):assert self.side[u]!=self.side[v];self.edges.append((u,v))
    def term(self,a,girth):
        labs=[j for j,x in sorted(a.items()) for _ in range(x)];d=len(labs);m=max(a.values())
        if d==1:self.pads.append(labs[0]);return
        start=len(self.side);edge0=len(self.edges)
        if girth<=4 and m==1 and d<=K:
            b=self.v(1)
            for u in labs:self.edge(u,b)
        else:
            if girth<=4:
                n=max(m,ceil(d/(K-2)))
                at=[i%n for i in range(d)]
            else:
                q=ceil((girth-2)/2);n=1+(d-1)*q;at=[i*q for i in range(d)]
            B=[self.v(1) for _ in range(n)];A=[self.v(0) for _ in range(n-1)]
            for i,u in enumerate(A):self.edge(u,B[i]);self.edge(u,B[i+1])
            for u,i in zip(labs,at):self.edge(u,B[i])
        deg=Counter(v for e in self.edges[edge0:] for v in e)
        assert all(deg[j]==x for j,x in a.items())
        for u in range(start,len(self.side)):
            assert deg[u]<=K;self.pads.extend([u]*(K-deg[u]))
        assert len(self.edges)-edge0+sum(K-deg[u] for u in range(start,len(self.side)))==5*(len(self.side)-start)+1

class Graph:
    def __init__(self):self.side=[];self.adj=[];self.free=[set(),set()];self.cap=[0,0];self.e=0
    def v(self,s):self.side.append(s);self.adj.append(set());self.cap[s]+=D;return len(self.side)-1
    def enable(self,u):
        if len(self.adj[u])<D:self.free[self.side[u]].add(u)
    def edge(self,u,v):
        assert self.side[u]!=self.side[v] and v not in self.adj[u] and u!=v
        assert len(self.adj[u])<D and len(self.adj[v])<D
        self.adj[u].add(v);self.adj[v].add(u);self.e+=1
        for x in (u,v):
            self.cap[self.side[x]]-=1
            if len(self.adj[x])==D:self.free[self.side[x]].discard(x)
    def forbidden(self,u,girth):
        if girth<=4:return self.adj[u]
        seen={u};front={u}
        for _ in range(girth-2):
            front={v for x in front for v in self.adj[x]}-seen
            if not front:break
            seen.update(front)
        return seen
    def pad(self,u,girth):
        bad=self.forbidden(u,girth)
        v=next((v for v in self.free[1-self.side[u]] if v not in bad),None)
        assert v is not None,('no padding candidate',u,self.cap)
        self.edge(u,v)
    def layer_seed(self,target):
        prev=[self.v(0) for _ in range(K-1)]
        for u in prev:self.enable(u)
        s=1
        while min(self.cap)<target:
            cur=[self.v(s) for _ in range(K-1)]
            for u in cur:
                for v in prev:self.edge(u,v)
                self.enable(u)
            s^=1;prev=cur
        assert self.e-5*len(self.side)==-25
    def greedy_seed(self,target,girth):
        # Only vertices in the opposite part are forbidden; distances odd.
        B=sum(D*(D-1)**(d-1) for d in range(1,girth-1,2))
        L=B+2
        for s in (0,1):
            for _ in range(L):self.enable(self.v(s))
        while min(self.cap)<target:
            for s in (0,1):
                u=self.v(s)
                for _ in range(K-1):self.pad(u,girth)
                self.enable(u)
        assert self.e-5*len(self.side)==-10*L
    def block(self,B,flip,girth):
        n0=len(self.side);e0=self.e
        for s in B.side:self.v(s^flip)
        for a,b in B.edges:self.edge(n0+a,n0+b)
        for u in B.pads:self.pad(n0+u,girth)
        for u in range(n0,len(self.side)):self.enable(u)
        assert self.e-e0==5*(len(self.side)-n0)+1
    def check(self,girth):
        assert sum(map(len,self.adj))==2*self.e and max(map(len,self.adj))<=D
        assert all(self.side[u]!=self.side[v] for u,a in enumerate(self.adj) for v in a)
        assert self.cap==[sum(D-len(a) for a,s in zip(self.adj,self.side) if s==x) for x in (0,1)]
        if girth==6:
            pairs=set()
            for u,a in enumerate(self.adj):
                if self.side[u]:continue
                a=sorted(a)
                for i,v in enumerate(a):
                    for w in a[i+1:]:
                        p=(v,w);assert p not in pairs;pairs.add(p)

if __name__=='__main__':
    p=ArgumentParser();p.add_argument('--girth',type=int,default=4);p.add_argument('--pairs',type=int);p.add_argument('--edges',action='store_true');args=p.parse_args();girth=args.girth
    assert girth>=4;check_sequence();S,r,signs,splits=bounded_sequence();print('sequence',r,len(S),'sign splits',signs,'ordinary splits',splits)
    B=Blueprint(r)
    for a in S:B.term(a,girth)
    n=len(B.side);e=len(B.edges)+len(B.pads);assert e-5*n==1 and n>=2
    deg=Counter(u for e in B.edges for u in e);deg.update(B.pads);assert max(deg.values())<=D
    ban=sum(D*(D-1)**(d-1) for d in range(1,girth-1,2));target=len(B.pads)+D*ban+1
    G=Graph()
    if girth==4:G.layer_seed(target)
    else:G.greedy_seed(target,girth)
    deficit=5*len(G.side)-G.e;pairs=deficit//2+1 if args.pairs is None else args.pairs
    print('block',n,e,'padding',len(B.pads),'seed',len(G.side),G.e,'deficit',deficit,'pairs',pairs,flush=True)
    for i in range(pairs):
        for flip in (0,1):G.block(B,flip,girth)
        assert min(G.cap)>=target
    G.check(girth);print('witness',len(G.side),G.e,'excess',G.e-5*len(G.side),'max degree',max(map(len,G.adj)))
    if args.edges:
        for u,a in enumerate(G.adj):
            for v in sorted(a):
                if u<v:print(u,v)

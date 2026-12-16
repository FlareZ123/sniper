"""Small exact-rational replay of weighted rounded temporal profiles.
Uses a centroid/projection rebalancing of a supplied tree decomposition.
The implementation uses direct bit-set closure, not the normalized-profile code.
"""
from fractions import Fraction as F
from bisect import bisect_right
from itertools import product,combinations
from functools import lru_cache
from random import Random
import networkx as nx

@lru_cache(None)
def suffixes(b,tau):
    z=tau+1;full=(1<<z)-1
    return tuple(sum((full^((1<<t)-1))<<(i*z) for i,t in enumerate(ts))
                 for ts in product(range(z+1),repeat=b))
def closure(R):
    R=list(R)
    for i,ri in enumerate(R):
        for j,rj in enumerate(R):
            if rj>>i&1:R[j]|=ri
    return tuple(R)
def reach(R,P):
    a=0
    while P:
        l=P&-P;P-=l;a|=R[l.bit_length()-1]
    return a

def insert(x,a,z):
    lo=(1<<(a*z))-1
    return (x&lo)|((x&~lo)<<z)
def delete(x,a,z):
    j=a*z;lo=(1<<j)-1
    return (x&lo)|((x>>(j+z))<<j)

def balance(T,bags):
    """Rebalance to at most triple bag size; a heavy branch shrinks next step."""
    U=nx.Graph();new={};root=None
    def rec(C,parent):
        nonlocal root
        outside={x for y in C for x in T[y] if x not in C}
        assert len(outside)<=2
        sub=T.subgraph(C)
        q=min(C,key=lambda v:max((len(D) for D in nx.connected_components(sub.subgraph(C-{v}))),default=0))
        if len(outside)==2:
            a,b=(next(x for x in T[z] if x in C) for z in outside)
            path=nx.shortest_path(sub,a,b)
            p=min(path,key=lambda v:nx.shortest_path_length(sub,q,v))
        else:p=q
        U.add_node(p);new[p]=set(bags[p]).union(*(bags[z] for z in outside))
        if parent is None:root=p
        else:U.add_edge(parent,p)
        for D in nx.connected_components(T.subgraph(C-{p})):rec(set(D),p)
    rec(set(T),None)
    return U,new,root

def elimination(n,edges):
    G=nx.Graph();G.add_nodes_from(range(n));G.add_edges_from(edges)
    T=nx.Graph();T.add_node(n);B={n:set()};order=[]
    while G:
        v=min(G,key=lambda v:(G.degree(v),v));N=set(G[v]);B[v]=N|{v};order.append(v)
        G.add_edges_from(combinations(N,2));G.remove_node(v)
    rank={v:i for i,v in enumerate(order)}
    for v in order:
        N=B[v]-{v};T.add_edge(v,min(N,key=rank.get) if N else n)
    return T,B

def nice(n,edges,T,bags,root):
    """Tuple tree with explicit vertex/edge introductions and binary joins."""
    local={v:[] for v in T}
    for e in edges:local[next(x for x in T if set(e)<=bags[x])].append(e)
    def adapt(tree,bag,target):
        for v in sorted(set(bag)-set(target)):
            bag=tuple(x for x in bag if x!=v);tree=('f',bag,v,tree)
        for v in sorted(set(target)-set(bag)):
            bag=tuple(sorted(bag+(v,)));tree=('i',bag,v,tree)
        return tree
    def rec(v,parent):
        bag=tuple(sorted(bags[v]));children=[adapt(rec(u,v),tuple(sorted(bags[u])),bag) for u in T[v] if u!=parent]
        if not children:children=[adapt(('l',()),(),bag)]
        while len(children)>1:
            children=[('j',bag,children[i],children[i+1]) if i+1<len(children) else children[i] for i in range(0,len(children),2)]
        tree=children[0]
        for e in local[v]:tree=('e',bag,e,tree)
        return tree
    return adapt(rec(root,None),tuple(sorted(bags[root])),())
def depth(t):
    if t[0]=='l':return 1
    if t[0]=='j':return 1+max(depth(t[2]),depth(t[3]))
    return 1+depth(t[3])

class Grid:
    def __init__(self,L,r,H):
        self.L=F(L);self.q=1+F(1,r*H);g=[F(0),F(1)]
        while g[-1]*self.q<L:g.append(g[-1]*self.q)
        if g[-1]!=L:g.append(F(L))
        self.g=g
    def __call__(self,x):
        x=min(x,self.L)
        return self.g[bisect_right(self.g,x)-1]

def run_dp(tree,tau,variant,lists,weights,grid):
    z=tau+1
    # Signature is exact relation, exact proper masks, rounded raw table.
    # Keep one attaining label witness for each identical signature.
    def put(out,R,used,f,witness):
        sig=(R,tuple(used),tuple(sorted((p,q,grid(c)) for (p,q),c in f.items())))
        out.setdefault(sig,witness)
    def read(key):
        R,u,f=key;return R,u,{(p,q):c for p,q,c in f}
    def add(f,p,q,c):
        if (p,q) not in f or c<f[p,q]:f[p,q]=c
    def rec(t):
        op,B=t[:2];b=len(B);out={};Q=suffixes(b,tau)
        if op=='l':return {((),(),((0,0,F(0)),)):()}
        if op=='j':
            for k1,w1 in rec(t[2]).items():
                R1,u1,f1=read(k1);P1={p for p,q in f1}
                for k2,w2 in rec(t[3]).items():
                    R2,u2,f2=read(k2)
                    if variant=='happy' and any(a&b for a,b in zip(u1,u2)):continue
                    R=closure(a|b for a,b in zip(R1,R2));raw={};P2={p for p,q in f2}
                    for p1 in P1:
                        for p2 in P2:
                            p=reach(R,p1|p2)
                            for q in Q:
                                v=reach(R,p|q)
                                if (p1,v) in f1 and (p2,v) in f2:add(raw,p,q,f1[p1,v]+f2[p2,v])
                    put(out,R,[a|b for a,b in zip(u1,u2)],raw,w1+w2)
            return out
        x,child=t[2:];old=child[1]
        for k,w in rec(child).items():
            R,u,f=read(k);P={p for p,q in f}
            if op=='i':
                a=B.index(x);raw={};mask=((1<<z)-1)<<(a*z)
                Rn=[insert(r,a,z) for r in R];Rn[a*z:a*z]=[mask&~((1<<(a*z+j))-1) for j in range(z)]
                for (p,q),c in f.items():
                    for j in range(z+1):raw[insert(p,a,z),insert(q,a,z)|(mask&~((1<<(a*z+j))-1))]=c
                put(out,tuple(Rn),u[:a]+(0,)+u[a:],raw,w)
            elif op=='f':
                a=old.index(x);raw={}
                for p in P:
                    for s in (0,1):
                        pfull=reach(R,p|((1<<(a*z)) if s else 0));pout=delete(pfull,a,z)
                        for q in Q:
                            v=reach(R,pfull|insert(q,a,z))
                            if v>>(a*z+tau)&1 and (p,v) in f:add(raw,pout,q,f[p,v]+s*weights[x])
                put(out,tuple(delete(r,a,z) for i,r in enumerate(R) if i//z!=a),u[:a]+u[a+1:],raw,w)
            elif op=='e':
                a,c=map(B.index,x)
                for j in lists[x]:
                    bit=1<<j
                    if variant=='happy' and (u[a]|u[c])&bit:continue
                    Rn=list(R);un=list(u);shift=0 if variant=='nonstrict' else 1
                    if variant=='happy':un[a]|=bit;un[c]|=bit
                    Rn[a*z+j-shift]|=1<<(c*z+j);Rn[c*z+j-shift]|=1<<(a*z+j);Rn=closure(Rn);raw={}
                    for p in P:
                        pout=reach(Rn,p)
                        for q in Q:
                            v=reach(Rn,p|q)
                            if (p,v) in f:add(raw,pout,q,f[p,v])
                    put(out,Rn,un,raw,w+((x,j),))
        return out
    tab=rec(tree)
    if not tab:return None
    sig,w=max(tab.items(),key=lambda kv:kv[0][2][0][2]);return sig[2][0][2],w

def oracle(n,edges,labels,weights,tau,variant):
    rr=[1<<i for i in range(n)];used=set()
    for (a,b),t in zip(edges,labels):
        if variant=='happy' and ((a,t) in used or (b,t) in used):return None
        used.add((a,t));used.add((b,t))
    for t in range(1,tau+1):
        es=[e for e,l in zip(edges,labels) if l==t]
        if variant=='nonstrict':
            G=nx.Graph(es)
            for C in nx.connected_components(G):
                r=0
                for v in C:r|=rr[v]
                for v in C:rr[v]=r
        else:
            nxt=rr.copy()
            for a,b in es:nxt[a]|=rr[b];nxt[b]|=rr[a]
            rr=nxt
    return min(sum(weights[i] for i in range(n) if S>>i&1) for S in range(1<<n) if all(S&r for r in rr))

def check():
    rng=Random(3112026);count=0
    for _ in range(100):
        n=rng.randrange(1,6);tau=rng.randrange(1,4);variant=rng.choice(('strict','nonstrict','happy'))
        edges=[e for e in combinations(range(n),2) if rng.random()<.30]
        ls={e:tuple(t for t in range(1,tau+1) if rng.random()<.8) or (rng.randrange(1,tau+1),) for e in edges}
        weights=[rng.randrange(0,2**rng.randrange(1,150)) for v in range(n)]
        vals=[oracle(n,edges,labels,weights,tau,variant) for labels in product(*(ls[e] for e in edges))]
        vals=[v for v in vals if v is not None];opt=max(vals) if vals else None
        T,B=elimination(n,edges);U,C,r=balance(T,B)
        assert max(map(len,C.values()))<=3*max(map(len,B.values()))
        for v in range(n):assert nx.is_connected(U.subgraph([x for x in U if v in C[x]]))
        tree=nice(n,edges,U,C,r);H=depth(tree);R=16
        if opt is None:guess=1
        else:guess=1<<max(0,(max(1,opt)-1).bit_length())
        L=R*n;grid=Grid(L,R,H);scaled=[min(L,L*w//guess) for w in weights]
        ans=run_dp(tree,tau,variant,ls,scaled,grid)
        if opt is None:assert ans is None
        else:
            value,wit=ans;real=oracle(n,edges,[dict(wit)[e] for e in edges],weights,tau,variant)
            cert=value*F(guess,L)
            assert real>=cert>=F(1,2)*opt,(n,edges,tau,variant,real,cert,opt)
            assert cert>=F(R-3,R)*opt
        count+=1
    # Stress rebalancing of arbitrary trees with width <=3 made from connected bags.
    for n in (10,30,100,300):
        for _ in range(15):
            T=nx.random_labeled_tree(n,seed=rng.randrange(2**32));B={v:set() for v in T}
            # Original tree itself plus one global vertex is a width-two graph decomposition.
            for v in T:B[v]={v,n};B[v].update(u for u in T[v] if u<v)
            # Use generic original bags; even high degree allowed for this check.
            U,C,r=balance(T,B)
            assert max(map(len,C.values()))<=3*max(map(len,B.values()))
            assert max(nx.single_source_shortest_path_length(U,r).values())<=2*n.bit_length()
            for v in range(n+1):assert nx.is_connected(U.subgraph([x for x in U if v in C[x]]))
    print('PASS: weighted profile approximation',count,'balanced-decomposition stress',60)

if __name__=='__main__':check()

#!/usr/bin/env python3
"""Literal PSD-closure replay for nullity-two orthogonal-label identities.
Requires networkx. Exhausts connected atlas graphs with <=7 vertices; no
assumption of representability or prescribed dual matroid.
"""
import itertools
from collections import Counter
import networkx as nx

def bits(s):
    while s:
        t=s&-s; yield t.bit_length()-1; s^=t

def comp(adj,s,i):
    c=1<<i; q=c
    while q:
        t=q&-q; q^=t
        z=adj[t.bit_length()-1]&s&~c
        q|=z; c|=z
    return c

def data(G):
    n=len(G); V=(1<<n)-1; adj=[sum(1<<j for j in G[i]) for i in range(n)]
    def cyc(s):
        while s:
            todo=s; force=0
            while todo:
                C=comp(adj,todo,(todo&-todo).bit_length()-1); todo^=C
                for v in bits(V^s):
                    z=adj[v]&C
                    if z and not z&(z-1): force|=z
            if not force: return s
            s&=~force
        return 0
    cy=[cyc(s) for s in range(V+1)]
    r=[0]*(V+1)
    for s in range(1,V+1):
        if not cy[s]: r[s]=s.bit_count()
        else: r[s]=r[s^(cy[s]&-cy[s])]
    for s in range(V+1):
        rem=list(bits(V^s))
        if any(not 0<=r[s|1<<i]-r[s]<=1 for i in rem): return None
        if any(r[s|1<<i]+r[s|1<<j]<r[s|1<<i|1<<j]+r[s] for i,j in itertools.combinations(rem,2)): return None
        if sum(1<<i for i in bits(s) if r[s^1<<i]==r[s])!=cy[s]: return None
    def H(s):
        z=s
        for i in bits(s): z|=adj[i]
        return V^z
    def cl(s): return sum(1<<i for i in range(n) if r[s|1<<i]==r[s])
    return adj,cy,r,H,cl

def is_circ(c,cy): return c!=0 and cy[c]==c and all(cy[c^1<<i]==0 for i in bits(c))
def mask(xs): return sum(1<<x for x in xs)

def check(G,counts):
    D0=data(G)
    if D0 is None: return
    counts['positive graphs']+=1
    adj,cy,r,H,cl=D0; n=len(G); full=(1<<n)-1; d=r[full]
    for A in range(1,full+1):
        a=r[A]
        if A.bit_count()-a!=2 or cy[A]!=A or comp(adj,A,next(bits(A)))!=A: continue
        parts=[A^c for c in range(1,A+1) if c&A==c and is_circ(c,cy)]
        if len(parts)<3 or sum(p.bit_count() for p in parts)!=A.bit_count() or mask(i for p in parts for i in bits(p))!=A: continue
        counts['connected nullity-two restrictions']+=1
        R=H(A)
        for P0 in parts:
            D=A^P0; h=r[D]
            if not is_circ(D,cy): continue
            other=[p for p in parts if p!=P0]
            for Pi in other:
                C=A^Pi; m=Pi.bit_count()
                assert r[H(D&~Pi)]==d-h+m-1
                assert H(H(D&~Pi))==cl(D&~Pi)
                assert cl(H(D)|H(C))==H(D&~Pi)
                counts['individual identities']+=1
                if m==2:
                    L=H(C)&cl(D)
                    assert r[L]<=1
                    counts['pair label intersection checks']+=1
                    for y in bits(L&~A):
                        for b in bits(Pi):
                            Y=1<<y; B=(A^(1<<b))|Y; W1=(D^(1<<b))|Y; E=cy[W1]; q=next(bits(Pi^(1<<b)))
                            assert cy[B]==B and r[B]==a and is_circ(E,cy) and E&Y and E&(1<<q)
                            counts['general pair replacements']+=1
                            if r[E]<h: counts['general strict reductions']+=1
                            else: counts['general full replacements']+=1
            for J in range(1,1<<len(other)):
                selected=[p for i,p in enumerate(other) if J>>i&1]
                Q=0; L=H(D)
                for Pi in selected: Q|=Pi; L|=H(D&~Pi)
                assert r[L]==d-h+sum(p.bit_count()-1 for p in selected)
                delta=d-r[D&~Q]-r[H(D&~Q)]
                assert 0<=delta<=len(selected)-1
                counts['multi-class identities']+=1
            for u,v in itertools.combinations(bits(P0),2):
                if not G.has_edge(u,v): continue
                X=(1<<u)|(1<<v); W=A^X
                if r[A]-r[W]!=1: continue
                g=G.subgraph(list(bits(A))).copy(); g.remove_edge(u,v)
                if not nx.has_path(g,u,v): continue
                counts['nullity-two singleton witnesses']+=1
                Q=mask(nx.shortest_path(g,u,v))
                for Pi in other:
                    if Pi.bit_count()!=2 or (Pi&Q).bit_count()!=1: continue
                    b=next(bits(Pi&~Q)); q=next(bits(Pi&Q)); C=A^Pi
                    for y in bits(H(C)&cl(D)&~A):
                        Y=1<<y; B=(A^(1<<b))|Y; W1=B^X; E=cy[W1]
                        assert G.has_edge(y,b) and G.has_edge(y,q)
                        assert cy[B]==B and r[B]==a and r[W1]==r[W] and Q&B==Q
                        assert is_circ(E,cy) and E&Y and E&(1<<q) and E&~((D^(1<<b))|Y)==0
                        counts['literal pair replacements']+=1
                        if r[E]<h: counts['strict core reductions']+=1
                        else:
                            assert E==(D^(1<<b))|Y
                            counts['full leaf replacements']+=1
                        for p in bits(P0):
                            if adj[p]&(1<<b) and (adj[p]&D).bit_count()==2:
                                assert r[E]<h
                                counts['degree-two reductions']+=1

def main():
    counts=Counter()
    for G in nx.graph_atlas_g():
        if len(G)>=2 and nx.is_connected(G): check(G,counts)
    for sizes in [(4,4),(4,5)]:
        G=nx.Graph(); off=0; labels=[]
        for m in sizes:
            G.add_edges_from((off+i,off+(i+1)%m) for i in range(m)); pair=[off+m,off+m+1]; labels.append(pair)
            G.add_edges_from((b,off+i) for b in pair for i in [0,1,m-1]); off+=m+2
        G.add_edges_from(itertools.product(*labels)); check(G,counts)
    for k in sorted(counts): print(k,counts[k])
    print('PASS')
if __name__=='__main__': main()

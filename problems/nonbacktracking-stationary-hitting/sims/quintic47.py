#!/usr/bin/env python3
"""Exact finite certificate for sharp 5-regular four-edge-connected bridge blocks."""
from fractions import Fraction as F
from itertools import combinations
import networkx as nx
import sympy as sp

C=F(105253,637560)
L=F(80959,382536)

def budget(s,k):
    return (C+F(1,5))*s+L*(k-2)-1

def complement_graphs(s,k):
    # Ports 0,...,k-1 have internal degree four; all others five.
    deg=[s-5]*k+[s-6]*(s-k)
    adj=[0]*s
    if k==1:
        # All other labels have identical degree; fix the port's neighbors.
        for j in range(1,deg[0]+1):
            adj[0]|=1<<j; adj[j]|=1
            deg[j]-=1
        deg[0]=0
    def rec():
        u=next((i for i,d in enumerate(deg) if d),None)
        if u is None:
            G=nx.complete_graph(s)
            G.remove_edges_from((i,j) for i in range(s) for j in range(i+1,s) if adj[i]>>j&1)
            nx.set_node_attributes(G,{i:int(i<k) for i in G},'port')
            yield G
            return
        d=deg[u]; cand=[v for v in range(u+1,s) if deg[v]>0]
        if len(cand)<d:return
        deg[u]=0
        for N in combinations(cand,d):
            for v in N:deg[v]-=1;adj[u]|=1<<v;adj[v]|=1<<u
            if nx.is_graphical(deg,method='eg'):
                yield from rec()
            for v in N:deg[v]+=1;adj[u]^=1<<v;adj[v]^=1<<u
        deg[u]=d
    if nx.is_graphical(deg,method='eg'):
        yield from rec()

def is_four_edge_connected(G):
    s=len(G)
    for mask in range(1,1<<(s-1)):
        if sum(((mask>>u)^(mask>>v))&1 for u,v in G.edges)<4:return False
    return True

def all_root_scores(G):
    s=len(G); scores=[sp.Rational(0)]*s
    for v in G:
        nodes=[u for u in G if u!=v];ix={u:i for i,u in enumerate(nodes)}
        P=[]
        for modified in (False,True):
            Lm=sp.zeros(s-1)
            for a,b in G.edges:
                w=sp.Rational(3,4) if modified and v in (a,b) else sp.Rational(1)
                if a!=v:Lm[ix[a],ix[a]]+=w
                if b!=v:Lm[ix[b],ix[b]]+=w
                if a!=v and b!=v:
                    Lm[ix[a],ix[b]]-=w;Lm[ix[b],ix[a]]-=w
            inv=Lm.inv()
            P.append([(sp.Rational(3,4) if modified else 1)*inv[ix[u],:] for u in G[v]])
        for r in nodes:
            scores[r]+=sum(a[ix[r]]*b[ix[r]] for a,b in zip(*P))
    return [F(int(x.p),int(x.q)) for x in scores]

def bound(s,k):
    m=(5*s-k)//2
    w0,w1=F(1,3),F(m-1,m+8)
    W=(w0+w1)*(s-1)-w0*w1*m
    FF=F(s-1,2)-F(s-k,20)
    return (W+FF)/3

def small_cut_reserve():
    n=0
    for s in range(1,7):
        for k in range(2):
            for r in range(1,5):
                for b in range(r+1):
                    a=r-b;u=2*a+3*b
                    if (s-k-b)%2:continue
                    low=max(2,s*(6-s)-k)
                    low+=(b-low)%2
                    if low>u or (s,k,r,a,b)==(1,0,2,1,1):continue
                    cross=(u-low)//2 if r>1 else 0
                    for h2 in range(a+1):
                        for h3 in range(b+1):
                            h=h2+h3
                            q=h2*max(0,2-s)+h3*max(0,3-s)
                            if max((q+1)//2,q-h*(h-1)//2)>cross:continue
                            assert 43*s+114*k+171*(r-2)>=75*a+40*b+12*h2+60*h3
                            n+=1
    assert n==320
    print('small-cut reserve',n,'PASS',flush=True)

def run():
    small_cut_reserve()
    bad=[]
    for s,k in [(7,1),(9,1),(11,1),(13,1),(6,2),(8,2),(10,2),(7,3)]:
        # (11,1): at most two four-cuts, including the only port's singleton.
        U=bound(s,k)
        if (s,k)==(11,1):U-=F(1,10)
        if budget(s,k)-U >= F(s,10000):continue
        bad.append((s,k))
    print('finite profiles',bad,flush=True)
    for s,k in bad:
        reps={};labelled=0;good=0
        for G in complement_graphs(s,k):
            labelled+=1
            if not is_four_edge_connected(G):continue
            good+=1
            h=nx.weisfeiler_lehman_graph_hash(G,node_attr='port')
            bucket=reps.setdefault(h,[])
            if not any(nx.is_isomorphic(G,H,node_match=lambda a,b:a['port']==b['port']) for H in bucket):bucket.append(G)
        all_reps=[G for b in reps.values() for G in b]
        scores=[all_root_scores(G) for G in all_reps]
        p=max(max(x[:k]) for x in scores);a=max(max(x) for x in scores)
        print(s,k,labelled,good,len(all_reps),p,a,'slack',budget(s,k)-p,flush=True)
        assert p<=budget(s,k) if (s,k)==(7,1) else p<=budget(s,k)-F(s,10000)
        assert a<=budget(s,k)+F(1,10)
    print('PASS',flush=True)
if __name__=='__main__':run()

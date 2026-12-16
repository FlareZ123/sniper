#!/usr/bin/env python3
"""Independent exact DP + sharp diameter constructions for WOWII 361/376.
Requires networkx for its nonisomorphic_trees generator only; theorem analytic.
"""
from collections import deque
import networkx as nx

INF=10**9


def total_dom(adj):
    n=len(adj); parent=[-2]*n; parent[0]=-1; order=[0]
    for v in order:
        for w in adj[v]:
            if w!=parent[v]: parent[w]=v; order.append(w)
    tab=[None]*n
    for v in reversed(order):
        children=[w for w in adj[v] if parent[w]==v]
        a=[[0]*2 for _ in range(2)]
        for x in (0,1):
            best=x; need=INF
            for w in children:
                no,yes=tab[w][0][x],tab[w][1][x]
                mn=min(no,yes); best+=mn
                need=min(need,yes-mn)
            a[x][1]=best
            a[x][0]=best+need
        tab[v]=a
    return min(tab[0][0][0],tab[0][1][0])


def invariants(adj):
    n=len(adj); deg=list(map(len,adj)); delta=max(deg)
    support={adj[i][0] for i,d in enumerate(deg) if d==1}
    iso_support=sum(not any(w in support for w in adj[v]) for v in support)
    Q={v for v in range(n) if deg[v]==delta and all(deg[w]!=delta for w in adj[v])}
    ecc=[]; trans=[]
    for s in range(n):
        d=[-1]*n; d[s]=0; order=[s]
        for v in order:
            for w in adj[v]:
                if d[w]<0: d[w]=d[v]+1; order.append(w)
        ecc.append(max(d)); trans.append(sum(d))
    return total_dom(adj),iso_support,len(Q),delta,max(ecc),ecc.count(min(ecc)),trans.count(min(trans))


def F(q,k):
    c=min(k,(q+k)//2)
    return min(2*k+3*c-1,q+k+2*c-1)


def M(q,k,delta):
    if delta==3 and q>=2*k:
        return 5*k-1+(q-2*k)//2
    if delta>=4 and q>(delta-1)*k:
        o=(q+delta-2)//(delta-1)-k
        return 5*k-1-(5*delta-16)*o
    return F(q,k)


def construct(q,k,delta):
    a=delta-2
    assert delta>=3 and q>=0 and k>=1 and q+k>=2
    assert q<=(delta-1)*(k+(k-1)//a)
    extra=0; o=0
    if delta>=4 and q>(delta-1)*k:
        o=(q+delta-2)//(delta-1)-k
        s=k-(a-1)*o
        extra=q-(2*s+(a+1)*o)
        blocks=['BWB']*s
    elif delta>=4 and q>=2*k:
        extra=q-2*k; blocks=['BWB']*k
    elif delta==3 and q>=2*k:
        o=(q-2*k+1)//2; loss=2*k+2*o-q
        blocks=['BWB']*k
        if loss: blocks[0]='BW'
    elif q>=k:
        blocks=['BWB']*(q-k)+['BW']*(2*k-q)
    else:
        p=k-q
        if p%2==0: blocks=['BW']*q+['WW']*(p//2)
        elif p>=3: blocks=['BW']*q+['WWW']+['WW']*((p-3)//2)
        elif q==1: blocks=['BWW']
        else: blocks=['BWB','WW']+['BW']*(q-2)
    adj=[]; B=[]; pure=[]; W=[]; side=[]
    def vtx(): adj.append([]); return len(adj)-1
    def edge(v,w): adj[v].append(w); adj[w].append(v)
    def leaf(v): edge(v,vtx())
    ends=[]
    for S in blocks:
        nodes=[]
        for ch in S:
            v=vtx(); nodes.append(v)
            if ch=='B': B.append(v)
            else: W.append(v)
            if 'B' not in S: pure.append(v)
        for v,w in zip(nodes,nodes[1:]): edge(v,w)
        ends.append((nodes[0],nodes[-1]))
    for j in range(len(ends)-1):
        left=ends[j][1]; right=ends[j+1][0]
        x,y=vtx(),vtx(); edge(left,x); edge(y,right)
        if j<o:
            z=vtx(); edge(x,z); edge(z,y); w=vtx(); v=vtx()
            edge(z,w); edge(w,v); W.append(w); B.append(v); side.append(z)
            for i in range(a-1):
                u,b,w=vtx(),vtx(),vtx()
                edge(z,u); edge(u,b); edge(b,w); B.append(b); W.append(w)
        else: edge(x,y)
    for j in range(extra):
        w=next(w for w in W if len(adj[w])<delta-1)
        v=vtx(); B.append(v); edge(w,v)
    for v in B+pure:
        while len(adj[v])<delta: leaf(v)
    for v in (ends[0][0],ends[-1][1]):
        if len(adj[v])==1: leaf(v)
    return adj,set(B+side),delta


def fast_diameter(adj):
    def sweep(s):
        d=[-1]*len(adj); d[s]=0; Q=[s]
        for v in Q:
            for w in adj[v]:
                if d[w]<0: d[w]=d[v]+1; Q.append(w)
        t=max(range(len(adj)),key=d.__getitem__)
        return t,d[t]
    return sweep(sweep(0)[0])[1]


def main():
    checked=eq361=eq376=0
    for n in range(3,16):
        for G in nx.nonisomorphic_trees(n):
            adj=[list(G[v]) for v in range(n)]
            g,i,q,delta,d,c,z=invariants(adj); k=g-q
            assert g>=i+c and g>=q+z,(n,i,q,g,c,z)
            assert d<=M(q,k,delta),(n,q,k,d,delta,M(q,k,delta))
            if delta>=3: assert q<=(delta-1)*(k+(k-1)//(delta-2))
            checked+=1; eq361+=g==i+c; eq376+=g==q+z
    print('trees',checked,'361 equality',eq361,'376 equality',eq376,'PASS')
    count=0
    for delta in range(3,10):
        for k in range(1,26):
            for q in range((delta-1)*(k+(k-1)//(delta-2))+1):
                if q+k<2: continue
                adj,Q,delta=construct(q,k,delta); deg=list(map(len,adj))
                mx=max(deg); actual={v for v in range(len(adj)) if deg[v]==mx and all(deg[w]!=mx for w in adj[v])}
                assert len(Q)==q and Q==actual and max(deg)==delta,(q,k,len(Q),len(actual),delta,max(deg))
                g=total_dom(adj); d=fast_diameter(adj)
                assert g==q+k and d==M(q,k,delta),(q,k,g,d,M(q,k,delta),delta)
                count+=1
    print('sharp constructions',count,'PASS')
if __name__=='__main__': main()

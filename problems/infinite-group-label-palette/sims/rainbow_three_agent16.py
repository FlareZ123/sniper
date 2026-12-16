#!/usr/bin/env python3
"""Constructive exact parity regimes and three robust factor architectures.
Requires networkx for spanning trees, matching, and diagnostics.
"""
from itertools import product, combinations
from math import gcd
from random import Random
import networkx as nx


def four_color(G, colors=(0,1,2,3)):
    p={}
    def go():
        if len(p)==len(G): return p.copy()
        v=max(set(G)-p.keys(),key=lambda x:(len({p[y] for y in G[x] if y in p}),G.degree(x)))
        for c in set(colors)-{p[y] for y in G[v] if y in p}:
            p[v]=c
            r=go()
            if r is not None:return r
            del p[v]
        return None
    return go()


def edge(u,v):return tuple(sorted((u,v)))


def tjoin(T, W, mark, labels):
    W=set(W)
    if not T:
        assert not W;return
    r=next(iter(T)); E=list(nx.bfs_edges(T,r))
    assert len(E)==len(T)-1
    for u,v in reversed(E):
        if v in W:
            labels[edge(u,v)]=mark
            W.symmetric_difference_update((u,v))
    assert not W


def s_values(G,labels):
    s=dict.fromkeys(G,0)
    for (u,v),m in labels.items():s[u]^=m;s[v]^=m
    return s


def port_types(d,k,s,p):
    if d%2==0 and p:
        T=[p]*k
    elif k==1:
        T=[s^p]
    else:
        r=(s^p)^((k-2)%2)
        a,b=next((a,b) for a,b in product((1,2,3),repeat=2) if a^b==r)
        T=[a,b]+[1]*(k-2)
    assert all(T)
    x=s
    for t in T:x^=t
    assert x==p and (d%2 or p==0 or all(t==p for t in T))
    return T


def verify(G,K,L,ports,robust):
    P={v:[0,0,0] for v in G}; E=[]; w=max(G,default=-1)+1
    def add(u,v,c):
        P.setdefault(u,[0,0,0])[c]+=1;P.setdefault(v,[0,0,0])[c]+=1;E.append((u,v))
    for u,v in G.edges():add(u,v,L.get(edge(u,v),2))
    for v in G:
        assert len(ports[v])==K[v]
        for a,b in ports[v]:
            c=3-a-b
            add(v,w,a);add(v,w+1,b);add(w,w+1,c);w+=2
    for u,v in E:
        a,b,c=(x-y for x,y in zip(P[u],P[v]))
        assert (gcd(a,b,c)==1 if robust else (a%2 or b%2 or c%2)),(u,v,P[u],P[v],L,ports)
    return len(E)


def verify_parity(G,K,p,labels):
    s=s_values(G,labels)
    types={v:port_types(G.degree(v),K[v],s[v],p[v]) for v in G}
    conv={1:(0,2),2:(1,2),3:(0,1)}
    return verify(G,K,{e:{0:2,1:0,2:1}[m] for e,m in labels.items()},
                  {v:[conv[t] for t in ts] for v,ts in types.items()},False)


def construct_many(G,K):
    """All even-degree hubs have multiplicity >=2; odd hubs arbitrary."""
    H=G.subgraph([v for v in G if G.degree(v)%2==0]); O=G.subgraph(set(G)-set(H))
    assert all(K[v]>=2 for v in H)
    p=four_color(H);labels={}
    if p is None:return None
    # Increase zero class by local moves, then shrink class 3 at fixed zeros.
    for v in H:
        if p[v] and not any(p[w]==0 for w in H[v]):p[v]=0
    for v in H:
        if p[v]==3:
            for c in (1,2):
                if not any(p[w]==c for w in H[v]):p[v]=c;break
    for v in H:
        if p[v]==3 and K[v]%2==0:
            z=next(w for w in H[v] if p[w]==0);a=next(w for w in H[v] if p[w]==1)
            labels[edge(v,z)]=2;labels[edge(v,a)]=1
    s=s_values(H,labels)
    for v in H:
        if p[v] in (1,2) and s[v]!=(p[v] if K[v]%2==0 else 0):
            z=next(w for w in H[v] if p[w]==0);labels[edge(v,z)]=p[v]
    for V in nx.connected_components(O):
        J=O.subgraph(V);q=four_color(J,(1,2,3))
        if q is None:q=four_color(J)
        if q is None:return None
        W={v for v in J if q[v]==0 and K[v]==1}
        if len(W)%2:W.add(next(v for v in J if q[v]==2))
        tjoin(nx.bfs_tree(J,next(iter(J))).to_undirected(),W,1,labels)
        p.update(q)
    return verify_parity(G,K,p,labels)


def construct_two_trees(G,K,T,U):
    assert set(T)==set(U)==set(G) and nx.is_tree(T) and nx.is_tree(U)
    assert not {edge(*e) for e in T.edges()}&{edge(*e) for e in U.edges()}
    H=G.subgraph([v for v in G if G.degree(v)%2==0]);O=G.subgraph(set(G)-set(H))
    p=four_color(H);q=four_color(O)
    if p is None or q is None:return None
    if not O:
        c=max(range(4),key=lambda c:sum(x==c for x in p.values()))
        p={v:(0 if x==c else c if x==0 else x) for v,x in p.items()}
    p.update(q)
    s={};F={};target=0
    for v in G:
        if v in H and p[v]:
            s[v]=p[v] if K[v]%2==0 else 0;target^=s[v]
        else:
            F[v]=set(range(4)) if K[v]>=2 else set(range(4))-{p[v] if v in O else 0}
    if not F:
        assert target==0
    elif any(len(x)==4 for x in F.values()):
        v=next(v for v in F if len(F[v])==4)
        for w in F:
            if w!=v:s[w]=min(F[w]);target^=s[w]
        s[v]=target
    else:
        a,b,*R=F
        for w in R:s[w]=min(F[w]);target^=s[w]
        s[a],s[b]=next((u,v) for u in F[a] for v in F[b] if u^v==target)
    labels={}
    tjoin(T,{v for v in G if s[v]&1},1,labels)
    tjoin(U,{v for v in G if s[v]&2},2,labels)
    assert s_values(G,labels)==s
    return verify_parity(G,K,p,labels)


def allowed_edge(p,u,v,mode):
    S={p[u],p[v]}
    return (S in ({0,1},{0,2}) if mode=='split' else S=={0,2} if mode=='single' else 3 not in S)


def allowed_degrees(G,p,F,mode):
    d=dict(F.degree())
    for v in G:
        k=d[v];c=p[v]
        if c==0:
            if k not in ((1,) if mode=='path' else (1,2)):return False
            if mode=='split' and len({p[w] for w in F[v]})!=k:return False
        elif c==3 or (mode=='single' and c==1):
            if k:return False
        elif k not in ((0,1,2) if c==2 and G.degree(v)%2 or mode=='split' and G.degree(v)%2 else (0,2)):return False
    return True


def factor(G,p,mode):
    assert all(p[u]!=p[v] for u,v in G.edges())
    Q=nx.Graph();required=set();slots={}
    def node(x,req=False):
        Q.add_node(x)
        if req:required.add(x)
        return x
    for v in G:
        c=p[v];S=[]
        if c==0:
            if mode=='split':
                S=[node(('v',v,i),True) for i in (0,1)];d=node(('d',v));Q.add_edges_from((d,s) for s in S)
            else:S=[node(('v',v,0),True)]+([node(('v',v,1))] if mode=='single' else [])
        elif c!=3 and not (mode=='single' and c==1):
            free=bool(G.degree(v)%2 and (c==2 or mode=='split'))
            S=[node(('v',v,i),not free) for i in (0,1)]
            if not free:Q.add_edge(*S)
        slots[v]=S
    orig=[]
    for u,v in G.edges():
        if not allowed_edge(p,u,v,mode):continue
        a,b=(node(('e',u,v,i),True) for i in (0,1));Q.add_edge(a,b)
        for h,x,y in ((a,u,v),(b,v,u)):
            S=slots[x]
            if mode=='split' and p[x]==0:S=[S[p[y]-1]]
            Q.add_edges_from((h,s) for s in S)
        orig.append((u,v,a,b))
    for u,v in Q.edges():Q[u][v]['weight']=int(u in required)+int(v in required)
    M=nx.max_weight_matching(Q);partner={x:y for a,b in M for x,y in ((a,b),(b,a))}
    if not required<=partner.keys():return None
    F=nx.Graph();F.add_nodes_from(G);F.add_edges_from((u,v) for u,v,a,b in orig if partner[a]!=b)
    assert allowed_degrees(G,p,F,mode)
    return F


def construct_factor(G,p,F,mode):
    assert allowed_degrees(G,p,F,mode)
    F=F.copy();L={}
    if mode=='split':
        for u,v in F.edges():L[edge(u,v)]=0 if 1 in (p[u],p[v]) else 1
    elif mode=='path':L={edge(u,v):1 for u,v in F.edges()}
    else:
        for V in list(nx.connected_components(F)):
            J=F.subgraph(V)
            if len(V)>1 and all(J.degree(v)==2 for v in V):
                u=next(v for v in V if p[v]==2);F.remove_edges_from(list(F.edges(u)))
        for u in list(F):
            if p[u]==2 and F.degree(u)==1:
                z=next(iter(F[u]))
                if F.degree(z)==2:F.remove_edge(u,z)
        for V in nx.connected_components(F):
            if len(V)==1:continue
            J=F.subgraph(V)
            if len(V)==2:
                L[edge(*V)]=1;continue
            r=next(v for v in V if J.degree(v)==1)
            assert p[r]==0
            path=list(nx.dfs_preorder_nodes(J,r))
            for j in range(1,len(path),2):
                u=path[j];a,b=path[j-1],path[j+1];c=((j-1)//2)%2
                L[edge(u,a)]=c;L[edge(u,b)]=c
    ports={}
    for v in G:
        c=p[v];S=[L[edge(v,w)] for w in F[v]]
        if c==0:
            T=(S[0],2) if len(S)==1 else (0,1)
        elif c==1:
            T=(0,1) if mode=='split' and len(S)==1 else (1,2)
        elif c==2:
            T=(0,1) if len(S)==1 else (0,2)
        else:T=(0,1)
        ports[v]=[T]
    return verify(G,dict.fromkeys(G,1),L,ports,True)


def brute_factor(G,p,mode):
    E=[(u,v) for u,v in G.edges() if allowed_edge(p,u,v,mode)]
    F=nx.Graph();F.add_nodes_from(G)
    for mask in range(1<<len(E)):
        F.clear_edges();F.add_edges_from(e for i,e in enumerate(E) if mask>>i&1)
        if allowed_degrees(G,p,F,mode):return True
    return False


def main():
    rng=Random(161603); parity_n=parity_edges=trees_n=trees_edges=0
    factors_n={m:0 for m in ('split','single','path')};factor_edges=0;brute=0
    for t in range(1500):
        n=rng.randrange(1,21);G=nx.Graph();G.add_nodes_from(range(n));p={v:rng.randrange(4) for v in G}
        G.add_edges_from((u,v) for u,v in combinations(G,2) if p[u]!=p[v] and rng.random()<.35)
        K={v:rng.randint(2 if G.degree(v)%2==0 else 1,10) for v in G}
        z=construct_many(G,K);assert z is not None;parity_n+=1;parity_edges+=z
        for mode in factors_n:
            F=factor(G,p,mode)
            if n<=7:
                assert (F is not None)==brute_factor(G,p,mode);brute+=1
            if F is not None:
                factors_n[mode]+=1;factor_edges+=construct_factor(G,p,F,mode)
        if n>=5:
            # Build two edge-disjoint trees inside a dense random core.
            J=nx.complete_graph(n);es=list(J.edges());rng.shuffle(es);T=nx.Graph();T.add_nodes_from(J)
            for e in es:
                if not nx.has_path(T,*e):T.add_edge(*e)
            J.remove_edges_from(T.edges())
            if nx.is_connected(J):
                U=nx.bfs_tree(J,0).to_undirected();D=nx.compose(T,U)
                K={v:rng.randint(1,9) for v in D}
                z=construct_two_trees(D,K,T,U)
                if z is not None:trees_n+=1;trees_edges+=z
    # All four color classes odd: no same-class disjoint pair cover of Z.
    G=nx.complete_multipartite_graph(3,3,3,3)
    G.remove_edges_from([(0,3),(1,4),(2,5),(6,9),(7,10),(8,11)])
    p={v:(0 if v<3 else 2 if v<6 else 1 if v<9 else 3) for v in G}
    F=factor(G,p,'single');assert F is not None
    witness=construct_factor(G,p,F,'single')
    print('many',parity_n,parity_edges,'two trees',trees_n,trees_edges)
    print('factor successes',factors_n,'literal edges',factor_edges,'matching brute comparisons',brute,'odd-class witness edges',witness)

if __name__=='__main__':main()

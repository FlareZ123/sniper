#!/usr/bin/env python3
"""Exact small-graph checks for the kernel-forest and support-count bounds.
Uses networkx only for graph generators, forests and graph matching.
All invariant values computed by exhaustive subsets independently of proofs.
"""
import networkx as nx
import random


def forest_rep(neigh):
    """Strict-Hall hyperedges -> distinct labelled forest edges.
    neigh maps label to a finite set of vertices. Vertices can be frozensets
    after contraction. Returns (label, u, v) for each hyperedge.
    """
    if not neigh:
        return []
    labels=list(neigh)
    m=len(labels)
    if m == 1:
        u,v=sorted(neigh[labels[0]])[:2]
        return [(labels[0],u,v)]
    # Find any nonempty proper tight family.
    tight=None
    for mask in range(1,(1<<m)-1):
        U={labels[i] for i in range(m) if mask>>i&1}
        T=set().union(*(neigh[b] for b in U))
        assert len(T)>=len(U)+1
        if len(T)==len(U)+1:
            tight=(U,T);break
    if tight is None:
        b=labels[0];u,v=sorted(neigh[b])[:2]
        U={b};T={u,v};left=[(b,u,v)]
    else:
        U,T=tight;left=forest_rep({b:neigh[b] for b in U})
    fresh=max(set().union(*neigh.values()))+1
    right_neigh={b:(neigh[b]-T)|({fresh} if neigh[b]&T else set()) for b in labels if b not in U}
    right=forest_rep(right_neigh)
    result=left+[(b,min(neigh[b]&T) if u==fresh else u,min(neigh[b]&T) if v==fresh else v) for b,u,v in right]
    F=nx.Graph(); F.add_edges_from((u,v) for b,u,v in result)
    assert len(result)==m and F.number_of_edges()==m and nx.is_forest(F)
    assert all(u!=v and {u,v}<=neigh[b] for b,u,v in result)
    return result


def analyze(G):
    G=nx.convert_node_labels_to_integers(G)
    n=len(G);N=[sum(1<<j for j in G[i]) for i in range(n)];U=(1<<n)-1
    nb=[0]*(1<<n);ind=[True]+[False]*((1<<n)-1)
    a=0;k=0;core=U;td=n;d=0;ker=0;crit_size=0;H=0
    for m in range(1,1<<n):
        x=m&-m;i=x.bit_length()-1;q=m^x;nb[m]=nb[q]|N[i];s=m.bit_count()
        if nb[m]==U:td=min(td,s)
        if ind[q] and not N[i]&q:
            ind[m]=True
            if s>a:a=s;k=core=m
            elif s==a:k|=m;core&=m
            diff=s-nb[m].bit_count()
            if diff>d:d=diff;ker=m;crit_size=s;H=m
            elif diff==d:
                ker&=m
                if s>crit_size:crit_size=s;H=m
                elif s==crit_size:H|=m
    assert ind[ker] and ker.bit_count()-nb[ker].bit_count()==d
    C={i for i in range(n) if ker>>i&1};B={i for i in range(n) if nb[ker]>>i&1}
    rem=U^(ker|nb[ker]);R={i for i in range(n) if rem>>i&1}
    assert all(N[i]&rem for i in R)
    assert a==len(C)+max((m.bit_count() for m in range(1<<n) if ind[m] and m&~rem==0),default=0)
    gR=min((m.bit_count() for m in range(1<<n) if m&~rem==0 and nb[m]&rem==rem),default=0)
    assert td<=len(C)+gR<=2*a-len(C)
    if C:
        rep=forest_rep({b:set(G[b])&C for b in B});F=nx.Graph();F.add_nodes_from(C);F.add_edges_from((u,v) for b,u,v in rep)
        assert len(rep)==len(B)
        # Compute minimum vertex cover of the forest independently by brute force.
        clist=sorted(C)
        X=min((set(clist[i] for i in range(len(C)) if mask>>i&1) for mask in range(1<<len(C)) if all((mask>>clist.index(u)&1) or (mask>>clist.index(v)&1) for u,v in F.edges())),key=len)
        noniso=F.subgraph([i for i in C if F.degree(i)])
        cover=nx.min_edge_cover(noniso) if len(noniso) else set()
        Y={b for b,u,v in rep if (u,v) in cover or (v,u) in cover}
        for c in C:
            if F.degree(c)==0:Y.add(next(iter(G[c])))
        assert len(X|Y)<=len(C)
        assert all(set(G[v])&(X|Y) for v in C|B)
    if n>=3 and H==k:
        P={v for v in G if G.degree(v)==1};S={next(iter(G[p])) for p in P}
        S0={s for s in S if not (set(G[s])&S)};S1=S-S0
        T=U
        for s in S:T&=~N[s]
        A2=sum(1<<v for v in G if G.degree(v)==2)
        aa=max(m.bit_count() for m in range(1<<n) if ind[m] and m&~T==0)
        ab=max(m.bit_count() for m in range(1<<n) if ind[m] and m&~A2==0)
        p0single=any(sum(p in P for p in G[s])==1 for s in S0)
        assert k.bit_count()>=aa+len(P)-len(S0)+p0single
        assert k.bit_count()>=ab+len(S1)+bool(S0)
        if n>3:
            assert k.bit_count()>=ab+len(P)-max(0,len(S0)-1)
        assert k.bit_count()>=aa+len(S1)+bool(S0)
    return bool(C), H==k


def main():
    count=ker_count=ke_count=0
    for G in nx.graph_atlas_g():
        if len(G)<2 or not nx.is_connected(G):continue
        c,h=analyze(G);count+=1;ker_count+=c;ke_count+=h
    print('atlas',count,'nonempty kernel',ker_count,'H=corona',ke_count,flush=True)
    rng=random.Random(41203);rc=rk=rh=0
    for i in range(1200):
        n=rng.randrange(8,14)
        G=nx.gnp_random_graph(n,rng.uniform(.09,.8),seed=rng.randrange(2**32))
        if any(d==0 for _,d in G.degree()):continue
        c,h=analyze(G);rc+=1;rk+=c;rh+=h
    print('random',rc,'nonempty kernel',rk,'H=corona',rh,flush=True)
    # Tree subdivisions, including high-support-component instances.
    for n in range(2,8):
        for T in nx.nonisomorphic_trees(n):
            G=nx.Graph();G.add_nodes_from(T);G.add_edges_from((v,n+i) for i,(u,v) in enumerate(T.edges()));G.add_edges_from((u,n+i) for i,(u,v) in enumerate(T.edges()));analyze(G)
    print('PASS kernel forest and strengthened 412a/b inequalities')
if __name__=='__main__':main()

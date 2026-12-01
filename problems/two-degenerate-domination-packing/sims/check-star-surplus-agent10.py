#!/usr/bin/env python3
"""Regression and constructive certificate for 8 gamma <= 43 rho - 8 c.
Requires networkx. All distances are in the original graph.
"""
import argparse
import random
import networkx as nx

def certificate(G, order):
    n = len(order)
    G = nx.relabel_nodes(G, {v:i for i,v in enumerate(order)})
    V = set(range(n))
    N = {v: set(G[v]) | {v} for v in V}
    out = {v: {w for w in G[v] if w > v} for v in V}
    assert all(len(s)<=2 for s in out.values())
    N2 = {v: set().union(*(N[w] for w in N[v])) for v in V}
    P = set()
    for v in range(n):
        if not (N2[v] & P):
            P.add(v)
    A = set().union(*(out[p] for p in P))
    D0 = P | A
    U = V - set().union(*(N[v] for v in D0))
    b = sum(1 for y in A for x in out[y]
            if not (len(out[x])==2 and len(out[x]&P)==1))
    c = nx.number_connected_components(G)
    assert len(U)+b <= 2*len(A)
    assert len(U) <= 4*(len(P)-c)
    S = set()
    while True:
        W = U & set().union(*(N[v] for v in S))
        R = U-W
        F = len(W)-2*len(S)
        private = {v: (N[v]&U)-set().union(*(N[w] for w in S-{v})) for v in S}
        add = next((v for v in V-S if len(N[v]&R)>=3), None)
        rem = next((v for v in S if len(private[v])<=2), None)
        swap = None
        if add is not None:
            new = S|{add}
        elif rem is not None:
            new = S-{rem}
        else:
            for v in S:
                if len(private[v])!=3:
                    continue
                X = [x for x in private[v] if x>v and x not in S and len(out[x]&R)==2]
                if len(X)==2 and not(out[X[0]]&out[X[1]]):
                    swap=(v,*X)
                    break
            if swap is None:
                break
            v,x,y=swap
            new=(S-{v})|{x,y}
        newW=U & set().union(*(N[v] for v in new))
        assert (len(newW)-2*len(new), -len(new))>(F,-len(S))
        S=new
    assert F>=len(S) and len(W)<=3*F
    assert all(len(N[v]&R)<=2 for v in V)
    H=nx.Graph(); H.add_nodes_from(R)
    H.add_edges_from((q,z) for q in R for z in N2[q]&R if q<z)
    good=nx.Graph();good.add_nodes_from(R)
    bad_witness={}
    for q,z in H.edges:
        q,z=sorted((q,z))
        if z in G[q] or any(x>q for x in N[q]&N[z]):
            good.add_edge(q,z)
        else:
            x=min(N[q]&N[z]); assert x<q and x not in R and out[x]=={q,z}
            assert x not in bad_witness
            bad_witness[x]=(q,z)
    assert all(sum(z>q for z in good[q])<=2 for q in R)
    delete=set()
    shared=[]; bycenter={v:[] for v in S}
    for x,e in bad_witness.items():
        if x not in U:
            assert not (N[x]&P)
            assert any(y<x for y in N[x]&A)
            delete.add(e[0])
        else:
            C=N[x]&S
            assert C and all(v<x for v in C)
            if len(C)>1:
                shared.append(x)
            else:
                bycenter[next(iter(C))].append(x)
    assert sum(x not in U for x in bad_witness)<=b
    for x in shared: delete.add(bad_witness[x][0])
    for v,X in bycenter.items():
        assert len(X)<=2
        if len(X)==2 and len(private[v])==3:
            joint=set(bad_witness[X[0]])&set(bad_witness[X[1]])
            assert joint
            delete.add(min(joint))
        else:
            delete.update(bad_witness[x][0] for x in X)
    assert len(delete)<=b+F
    assert all(q in delete or z in delete for q,z in bad_witness.values())
    color={}
    for v in sorted(R-delete,reverse=True):
        used={color[w] for w in H[v] if w in color}
        color[v]=next(j for j in range(3) if j not in used)
    C=max(({v for v,j in color.items() if j==i} for i in range(3)),key=len)
    assert 3*len(C)>=len(R)-b-F
    match=nx.maximal_matching(H)
    Q=R-{v for edge in match for v in edge}
    D=D0|S|Q|{min(N[q]&N[z]) for q,z in match}
    K=max((P,Q,C),key=len)
    assert all(not ((N2[v]-{v})&K) for v in K)
    assert V==set().union(*(N[v] for v in D))
    assert 8*len(D)<=43*len(K)-8*c,(G.edges,order,D,K)
    return len(D),len(K)

def random_order(G,rng):
    H=G.copy(); order=[]
    while H:
        C=[v for v,d in H.degree if d<=2]
        if not C:return None
        v=rng.choice(C);order.append(v);H.remove_node(v)
    return order

def run(seed, trials):
    rng=random.Random(seed)
    atlas=0;random_count=0;best=0
    for G in nx.graph_atlas_g():
        if not len(G):continue
        for _ in range(5):
            order=random_order(G,rng)
            if order is None:break
            d,k=certificate(G,order); atlas+=1;best=max(best,d/k)
    for _ in range(trials):
        n=rng.randrange(1,151);G=nx.Graph();G.add_nodes_from(range(n))
        for v in range(n):
            G.add_edges_from((v,w) for w in rng.sample(range(v+1,n),min(n-v-1,rng.choices([0,1,2],weights=[1,2,7])[0])))
        d,k=certificate(G,list(range(n)));random_count+=1;best=max(best,d/k)
    print(f'seed={seed} atlas_orders={atlas} random_orders={random_count} failures=0 max_certificate_ratio={best:.6f}')

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--seed',type=int,default=10);p.add_argument('--trials',type=int,default=5000)
    args=p.parse_args();run(args.seed,args.trials)

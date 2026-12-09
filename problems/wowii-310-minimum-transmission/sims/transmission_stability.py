"""Finite diagnostics for the BFS extremal-structure stability theorem.
Uses exact total-domination enumeration and independent distance checks.
"""
from itertools import combinations
import random
import networkx as nx
from transmission_equality import gamma_t


def f(n,s):
    return n-1 if s==2 else max(3*(s-1),n+s-2)


def verify_root(G,h,s):
    n=len(G)
    T=nx.bfs_tree(G,h)
    d=nx.single_source_shortest_path_length(G,h)
    r=sum(T.out_degree(v)>0 for v in G if v!=h)
    a=r-s+1
    delta=sum(d.values())-f(n,s)
    assert a>=0 and delta>=0
    sparse=n<2*s-1
    dirty=set(); clean=[]; cost=0; dirty_parent=False
    for x in T.successors(h):
        branch={x}|nx.descendants(T,x)
        N=len(branch)
        p=sum(T.out_degree(v)>0 for v in branch)
        w=sum(d[v] for v in branch)-3*p if sparse else sum(d[v]-1 for v in branch)-p
        allowed=(2,3) if sparse else (1,2)
        is_path=N in allowed and all(T.out_degree(v)<=1 for v in branch)
        assert (w==0)==is_path and w>=0
        cost+=w
        if is_path:
            clean.append(branch)
        else:
            assert N<=(4 if sparse else 3)*w
            dirty|=branch
            dirty_parent |= T.out_degree(x)>0
    assert delta==cost+(3 if sparse else 1)*a
    targets={v for B in clean for v in B if d[v]>=2}
    unmatched=set(targets); matched=set(); pairs=0
    for x in G:
        N=sorted(set(G[x])&unmatched)
        while len(N)>=2:
            u,v=N.pop(),N.pop();unmatched.remove(u);unmatched.remove(v)
            matched.update((u,v));pairs+=1
    assert all(len(set(G[x])&unmatched)<=1 for x in G)
    assert pairs<=a+int(not dirty_parent)
    removed=dirty|set().union(*(B for B in clean if B&matched))
    if sparse:
        assert len(removed)<=max(4*delta,2*delta+6)
        if dirty_parent:assert len(removed)<=4*delta
    else:
        assert len(removed)<=4*delta+4
        if dirty_parent:assert len(removed)<=4*delta
    H=G.subgraph(set(G)-removed).copy()
    assert nx.is_connected(H)
    dh=nx.single_source_shortest_path_length(H,h)
    assert all(d[v]==dh[v] for v in H)
    Z={v for v in H if dh[v]>=2}
    assert all(len(set(H[x])&Z)<=1 for x in H)
    # Complete to an exact equality instance with at most 4 new vertices.
    nxt=max(G)+1
    def add_arm(length):
        nonlocal nxt
        prev=h
        for _ in range(length):
            H.add_edge(prev,nxt);prev=nxt;nxt+=1
    m=len(Z)
    if sparse:
        for _ in range(1 if m>=1 else 2):add_arm(2)
    elif m==0:
        if len(H)==1:add_arm(1);add_arm(1)
        elif len(H)==2:add_arm(1)
    else:
        if m==1:add_arm(2)
        add_arm(1)
    assert len(H)<=n-len(removed)+4
    # gamma_t expects consecutive labels.
    HH=nx.convert_node_labels_to_integers(H)
    sh=gamma_t(HH)
    tau=min(sum(v.values()) for _,v in nx.all_pairs_shortest_path_length(H))
    assert tau==f(len(H),sh),(G.edges(),h,s,delta,H.edges(),sh,tau)
    return delta,len(removed),pairs


def atlas():
    graphs=roots=0
    for G in nx.graph_atlas_g():
        if len(G)<3 or not nx.is_connected(G):continue
        s=gamma_t(G)
        if s<3:continue
        graphs+=1
        for h in G:verify_root(G,h,s);roots+=1
    return graphs,roots


def randomized():
    rng=random.Random(5103);graphs=roots=0
    for n in range(6,13):
        for j in range(100):
            G=nx.random_labeled_tree(n,seed=rng.randrange(2**32)) if hasattr(nx,'random_labeled_tree') else nx.random_tree(n,seed=rng.randrange(2**32))
            for i,k in combinations(range(n),2):
                if rng.random()<j/500:G.add_edge(i,k)
            s=gamma_t(G)
            if s<3:continue
            graphs+=1
            for h in rng.sample(list(G),min(3,n)):
                verify_root(G,h,s);roots+=1
    return graphs,roots


if __name__=='__main__':
    print('atlas',atlas(),flush=True)
    print('random',randomized(),flush=True)

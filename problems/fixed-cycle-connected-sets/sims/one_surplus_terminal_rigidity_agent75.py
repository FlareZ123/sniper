#!/usr/bin/env python3
"""Independent small-network diagnostic for Agent75's terminal-path equality/branch theorem.

Requires NetworkX. Atlas graphs have at most seven vertices. This is a finite
corroborating test, not a premise of the analytic theorem.
"""
import networkx as nx
from itertools import combinations

def paths(G,u,v):
    return [frozenset(tuple(sorted((a,b))) for a,b in zip(p,p[1:]))
            for p in nx.all_simple_paths(G,u,v)]

def cycles(G):
    out=set()
    for u,v in G.edges:
        H=G.copy()
        H.remove_edge(u,v)
        for p in paths(H,u,v):
            out.add(p|{tuple(sorted((u,v)))})
    return out

def branch_bad(G,u,v):
    ints=[i for i in G if i not in (u,v)]
    bad=[0,0,0]
    for mask in range(1<<len(ints)):
        S=[z for j,z in enumerate(ints) if mask>>j&1]
        for j,marks in enumerate(({u},{v},{u,v})):
            if any(not c&marks for c in nx.connected_components(G.subgraph(S+list(marks)))):
                bad[j]+=1
    return bad

def parallel_parts(G,u,v):
    H=G.copy()
    H.remove_nodes_from([u,v])
    B=[]
    if G.has_edge(u,v):
        B.append(G.edge_subgraph([(u,v)]).copy())
    for cc in nx.connected_components(H):
        b=G.subgraph(cc|{u,v}).copy()
        if b.has_edge(u,v):
            b.remove_edge(u,v)
        B.append(b)
    return B

def is_restricted_sp(G,u,v):
    if G.number_of_edges()==len(G)-1:
        return nx.is_connected(G) and len(paths(G,u,v)[0])==G.number_of_edges()
    # Peel terminal bridges, which necessarily form path tails.
    for a,b in [(u,v),(v,u)]:
        if G.degree(a)==1:
            c=next(iter(G[a]))
            H=G.copy()
            H.remove_node(a)
            return is_restricted_sp(H,c,b)
    B=parallel_parts(G,u,v)
    if len(B)<2:
        return False
    return all(is_restricted_sp(b,u,v) for b in B)

def main():
    networks=equal=loss_checks=loss_equal=0
    for G in nx.graph_atlas_g():
        if len(G)<3 or not nx.is_connected(G):
            continue
        cyc=cycles(G)
        for u,v in combinations(G,2):
            H=G.copy()
            H.add_edge(u,v)
            if not nx.is_biconnected(H):
                continue
            pp=paths(G,u,v)
            p=len(pp)
            networks+=1
            assert len(cyc)<=p*(p-1)//2
            eq=len(cyc)==p*(p-1)//2
            assert is_restricted_sp(G,u,v)==eq,(G.edges,u,v,p,len(cyc))
            if not eq:
                continue
            equal+=1
            assert G.number_of_edges()-len(G)+1==p-1
            for B in parallel_parts(G,u,v):
                if len(B)<=2:
                    continue
                r=len(B)-2
                q=len(paths(B,u,v))
                delta=r-q
                assert delta>=0
                if delta<1:
                    continue
                loss_checks+=1
                ds=sum(branch_bad(B,u,v))
                assert ds>=2**(r-1),(B.edges,u,v,ds)
                if ds==2**(r-1):
                    loss_equal+=1
                    assert delta==1
                    found=False
                    for a,b in [(u,v),(v,u)]:
                        for c in set(B)-{a,b}:
                            Z=set(B)-{a,b,c}
                            es={tuple(sorted((a,c)))}|{tuple(sorted((z,h))) for z in Z for h in (c,b)}
                            if es=={tuple(sorted(e)) for e in B.edges}:
                                found=True
                    assert found,(B.edges,u,v)
    print(f'PASS: {networks} terminal networks, {equal} equality networks, {loss_checks} positive-defect branches, {loss_equal} equality branches')

if __name__=="__main__":
    main()

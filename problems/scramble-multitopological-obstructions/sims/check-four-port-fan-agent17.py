"""Finite diagnostics for the two-gate fan lemma (not a proof of the theorem)."""
import itertools as it
import networkx as nx


def inspect(G, P):
    n=len(G); V=set(G); E=list(G.edges(keys=True))
    assert nx.node_connectivity(nx.Graph(G))>=2
    shores={r:[] for r in P}
    for mask in range(1,(1<<n)-1):
        U={v for v in V if mask>>v&1}
        crossing={i for i,(u,v,k) in enumerate(E) if (u in U)!=(v in U)}
        assert len(crossing)>=3
        if len(crossing)==3 and len(U&P)==1:
            shores[next(iter(U&P))].append((U,crossing))
    stats=[0,0,0,0,0]
    for Xtuple in it.combinations(V,2):
        X=set(Xtuple); live=P-X
        if len(live)<3: continue
        H=G.subgraph(V-X)
        comps=list(nx.connected_components(H))
        if any(len(C&live)>1 for C in comps): continue
        stats[0]+=1
        for r in live:
            C=next(C for C in comps if r in C)
            trapped=[(U,F) for U,F in shores[r] if C<=U]
            escaped=[(U,F) for U,F in shores[r] if not C<=U]
            assert len(trapped)<=2, (G.edges(),P,X,r,trapped)
            for U,F in trapped:
                assert not X<=U
                if not X&U: assert U==C
                if X&U:
                    assert len(live)==3 and len(X&P)==1
                    assert not (X&P)&U
                    stats[2]+=1
            stats[1]+=len(trapped)
            protected=set().union(*(F for U,F in trapped)) if trapped else set()
            if escaped:
                U,F=max(escaped,key=lambda t:len(t[0]))
                assert all(W<=U for W,_ in escaped)
                w=next(iter(C-U)); path=nx.shortest_path(H,r,w)
                for u,v in zip(path,path[1:]):
                    protected.add(next(i for i,(a,b,k) in enumerate(E) if {a,b}=={u,v}))
                stats[3]+=1
            for U,F in shores[r]:
                for i in F-protected:
                    H2=H.copy(); u,v,k=E[i]
                    if H2.has_edge(u,v,k): H2.remove_edge(u,v,k)
                    C2=nx.node_connected_component(H2,r)
                    assert C2-U, (P,X,r,U,i)
                    stats[4]+=1
    return stats


def main():
    totals=[0]*5; graphs=roots=0
    candidates=[]
    for g in nx.graph_atlas_g():
        if len(g)>=4 and nx.node_connectivity(g)>=2 and nx.edge_connectivity(g)>=3:
            candidates.append(nx.MultiGraph(g))
    # Genuine multigraph fans with both gates nonports or one gate a port.
    for k in (3,4,5):
        for counts in it.product((1,2),repeat=k):
            g=nx.MultiGraph(); g.add_nodes_from(range(k+2))
            for r,t in enumerate(counts,2):
                g.add_edges_from([(0,r)]*t+[(1,r)]*(3-t))
            if nx.edge_connectivity(nx.Graph(g))>=2:
                # With every leaf-side boundary 3, total internal cut >=3 for k>=3.
                candidates.append(g)
    # Nontrivial root component: the small singleton-r minimum cut can escape
    # through its two neighbours without using either deleted gate.
    for k in (3,4,5):
        g=nx.MultiGraph(); g.add_nodes_from(range(k+4))
        for r in range(2,k+1):
            g.add_edges_from([(0,r),(0,r),(1,r)])
        r,u,v=k+1,k+2,k+3
        g.add_edges_from([(r,u),(r,u),(r,v),(u,v),(u,0),(u,0),(v,1),(v,1)])
        candidates.append(g)
    for g in candidates:
        graphs+=1
        for Ptuple in it.combinations(g,4):
            P=set(Ptuple); roots+=1
            s=inspect(g,P); totals=[a+b for a,b in zip(totals,s)]
    print('PASS graphs=%d root_sets=%d fan_separators=%d trapped_shores=%d split_gate_traps=%d escape_demands=%d tested_unprotected_occurrences=%d' % (graphs,roots,*totals))

if __name__=='__main__': main()

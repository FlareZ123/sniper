#!/usr/bin/env python3
"""Finite diagnostics for the endpoint pair-deletion lemmas, not proof premises."""
import itertools as it
import networkx as nx


def pairgraph(g):
    d=nx.Graph(); d.add_nodes_from(g)
    d.add_edges_from((u,v) for u,v in it.combinations(g,2)
                     if nx.is_connected(g.subgraph(set(g)-{u,v})))
    return d


def connected(g):
    return len(g)<=1 or nx.is_connected(g)


def has_spanning_path(g, cycle=False):
    vertices=set(g)
    def extend(path, left):
        if not left:
            return not cycle or g.has_edge(path[-1],path[0])
        return any(extend(path+[x],left-{x}) for x in left if g.has_edge(path[-1],x))
    return any(extend([v],vertices-{v}) for v in g)


def two_terminal_pattern(g,s,t):
    """Independent literal cycle/chord characterization, with arcs s->t."""
    if g.has_edge(s,t) or g.degree(s)!=2 or g.degree(t)!=2:
        return False
    vertices=set(g)-{s,t}
    edges={frozenset(e) for e in g.edges()}
    for p in it.permutations(vertices):
        for k in range(1,len(p)):
            a,b=p[:k],p[k:]
            required={frozenset(e) for seq in ((s,*a,t),(s,*b,t)) for e in zip(seq,seq[1:])}
            if not required<=edges: continue
            extra=edges-required
            if len(a)==1 or len(b)==1:
                allowed={frozenset((u,v)) for u in a for v in b}
            else:
                allowed={frozenset((a[0],b[0])),frozenset((a[-1],b[-1]))}
            if extra<=allowed: return True
    return False


def main():
    n_b=n_root=n_two=n_bridge=n_L=n_R=0
    for g in nx.graph_atlas_g():
        if len(g)<3 or not nx.is_connected(g): continue
        d=pairgraph(g)
        cuts=set(nx.articulation_points(g)); noncuts=set(g)-cuts
        if len(g)>=4:
            for v in cuts: assert d.degree(v)<=1
        if nx.is_biconnected(g):
            n_b+=1
            for s in g:
                n_root+=1
                a=d.subgraph(set(g)-{s})
                assert has_spanning_path(a)
                if g.degree(s)>=3: assert has_spanning_path(a,cycle=True)
                for t in a:
                    n_two+=1
                    assert (not connected(a.subgraph(set(a)-{t})))==two_terminal_pattern(g,s,t)
                for u,v in it.combinations(a,2):
                    q=nx.Graph(a)
                    if q.has_edge(u,v): q.remove_edge(u,v)
                    n_bridge+=1
                    if not connected(q) and len(a)>=3:
                        assert g.degree(s)==2
                        assert any(g.degree(z)==2 and z in set(nx.articulation_points(a)) for z in (u,v))
        if len(g)<4: continue
        blocks=list(nx.biconnected_components(g))
        block_of={v:next(i for i,b in enumerate(blocks) if v in b) for v in noncuts}
        for w in noncuts:
            n_L+=1
            for k in (1,2):
                for rr in it.combinations(set(g)-{w},k):
                    R=set(rr); U=noncuts-{w}-(R if k==1 else set())
                    p=nx.Graph(d.subgraph(set(g)-{w}-(R if k==1 else set())))
                    if k==2 and p.has_edge(*rr): p.remove_edge(*rr)
                    predicted=nx.Graph(); predicted.add_nodes_from(U)
                    for u,v in it.combinations(U,2):
                        if k==2 and {u,v}==R: continue
                        i,j=block_of[u],block_of[v]
                        if i!=j or nx.is_connected(g.subgraph(blocks[i]-{u,v})):
                            predicted.add_edge(u,v)
                    n_R+=1
                    assert set(map(frozenset,p.subgraph(U).edges()))==set(map(frozenset,predicted.edges()))
                    if len(U)<=1: continue
                    cc={frozenset(c&U) for c in nx.connected_components(p) if c&U}
                    assert cc=={frozenset(c) for c in nx.connected_components(predicted)}
                    occupied={block_of[u] for u in U}
                    for i in occupied:
                        b=blocks[i]; ub={u for u in U if block_of[u]==i}
                        # Each removed noncut in B or off-block branch accounts for one omitted vertex.
                        assert len(b-ub)<=len(noncuts-ub)
    print(f'PASS atlas <=7: biconnected={n_b}, rooted Hamiltonian={n_root}, ordered two-terminal={n_two}, edge-removal={n_bridge}, rooted connected={n_L}, permitted-pair tests={n_R}')


if __name__=='__main__': main()

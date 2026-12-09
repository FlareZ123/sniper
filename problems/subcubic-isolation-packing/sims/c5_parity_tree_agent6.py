"""Seeded exact checks of parity-tree test (Python 3 + NetworkX)."""
import itertools as it
import random
import networkx as nx

def brute(core,blue,pairs,col,forced):
    for bits in it.product([0,1],repeat=len(pairs)):
        kept={pair[b] for pair,b in zip(pairs,bits)}
        if kept&forced:
            continue
        J=nx.Graph()
        J.add_nodes_from(core.nodes)
        J.add_edges_from(core.edges)
        J.add_nodes_from(kept)
        J.add_edges_from((u,v) for u,v in blue.edges if (u in core or u in kept) and (v in core or v in kept))
        anchor="anchor"
        J.add_node(anchor)
        for q,c in col.items():
            if c:
                J.add_edge(anchor,q)
            else:
                J.add_edge(anchor,("pin",q))
                J.add_edge(("pin",q),q)
        if nx.is_bipartite(J):
            return True
    return False

def tree(core,blue,pairs,col,forced=frozenset()):
    groups=[];good=[]
    for C in nx.connected_components(blue):
        q=set(C)&set(core);d=set(C)-set(core)
        if len(q)==2:
            a,b=q
            assert d
            groups.append(d);good.append((col[a]^col[b])==(len(d)+1)%2)
        elif not q and len(d)%2 and all(blue.degree(v)==2 for v in C):
            groups.append(d);good.append(False)
    ids={v:i for i,g in enumerate(groups) for v in g}
    G=nx.MultiGraph();G.add_nodes_from(range(len(groups)));half=set()
    for a,b in pairs:
        if a in forced and b in forced:
            return False
        if a in forced or b in forced:
            assert (a if a in forced else b) not in ids
            continue
        if a in ids and b in ids:
            G.add_edge(ids[a],ids[b])
        elif a in ids or b in ids:
            half.add(ids[a] if a in ids else ids[b])
    return all(G.subgraph(C).number_of_edges()>=len(C) or bool(C&half) or any(good[i] for i in C) for C in nx.connected_components(G))

def diagnostic(n=2500):
    rng=random.Random(741)
    feasible=forced_feasible=0
    for _ in range(n):
        k,d=rng.randrange(1,9),rng.randrange(1,8)
        Q=list(range(k)); ports=list(range(k,k+2*d))
        col={q:rng.randrange(2) for q in Q}
        core=nx.Graph();core.add_nodes_from(Q)
        core.add_edges_from((i,j) for i in Q for j in Q if i<j and col[i]!=col[j] and rng.random()<.25)
        rng.shuffle(ports);pairs=list(zip(ports[::2],ports[1::2]))
        blue=nx.Graph();blue.add_nodes_from(Q+ports)
        edges=[(u,v) for u in Q+ports for v in ports if u<v or u in Q]
        rng.shuffle(edges)
        for u,v in edges:
            if u!=v and blue.degree(u)<(1 if u in Q else 2) and blue.degree(v)<2 and rng.random()<.45:
                blue.add_edge(u,v)
        forced={v for v in ports if blue.degree(v)<=1 and rng.random()<.3}
        a=brute(core,blue,pairs,col,set())
        b=tree(core,blue,pairs,col)
        assert a==b
        feasible+=a
        a=brute(core,blue,pairs,col,forced)
        b=tree(core,blue,pairs,col,forced)
        assert a==b,(core.edges,blue.edges,pairs,col,forced)
        forced_feasible+=a
    return n,feasible,forced_feasible

if __name__=="__main__":
    result=diagnostic()
    print(result)
    assert result==(2500,2464,2364)
    print("PASS")

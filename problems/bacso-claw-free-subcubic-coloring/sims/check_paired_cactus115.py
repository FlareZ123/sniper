#!/usr/bin/env python3
"""Independent brute checker and structural criterion for paired domatic partitions.
Requires networkx. Exhausts graph_atlas (<=7 vertices), and deterministic random
cactus contractions expanded to claw-free degree-2/3 simple graphs.
The brute solver enumerates perfect matchings then the colors of their pairs;
it does not use blocks or parity. Cactus classifier handles multigraph loops
and parallel edges by subdivision into a simple auxiliary graph.
"""
import itertools as I
import random
import networkx as nx


def clawfree(g):
    return all(not all(not g.has_edge(a,b) for a,b in I.combinations(ns,2))
               for v in g for ns in I.combinations(g[v],3))


def brute(g):
    if len(g)%2: return False
    def rec(unused, pairs):
        if not unused:
            # First pair can be assigned red by color symmetry.
            for bits in I.product((0,1), repeat=max(0,len(pairs)-1)):
                c={v:b for p,b in zip(pairs,(0,)+bits) for v in p}
                if all(any(c[v]!=c[w] for w in g[v]) for v in g): return True
            return False
        v=min(unused, key=lambda v: len(set(g[v])&unused))
        return any(rec(unused-{v,w},pairs+[(v,w)]) for w in g[v] if w in unused)
    return rec(set(g),[])


def criterion(g):
    assert nx.is_connected(g) and all(2<=d<=3 for _,d in g.degree) and clawfree(g)
    te=nx.Graph(); te.add_edges_from((u,v) for u,v in g.edges if set(g[u])&set(g[v]))
    if not te: return len(g)%4==0
    blocks=[set(b) for b in nx.connected_components(te)]
    bid={v:i for i,b in enumerate(blocks) for v in b}
    q=nx.MultiGraph(); q.add_nodes_from(range(len(blocks)))
    seen=set()
    paths={}
    for u in bid:
        for v in g[u]:
            if te.has_edge(u,v) or frozenset((u,v)) in seen: continue
            p=[u,v]; seen.add(frozenset((u,v)))
            while p[-1] not in bid:
                w,=set(g[p[-1]])-{p[-2]}
                seen.add(frozenset((p[-1],w))); p.append(w)
            eid=len(paths);paths[eid]=p; q.add_edge(bid[u],bid[p[-1]],key=eid)
    # Auxiliary simple graph: subdivide every Q edge twice so loops are 3-cycles.
    a=nx.Graph();a.add_nodes_from(('b',i) for i in q)
    for u,v,e in q.edges(keys=True):
        a.add_edges_from([(('b',u),('e',e,0)),(('e',e,0),('e',e,1)),(('e',e,1),('b',v))])
    # In a cactus, every biconnected component of auxiliary graph is an edge or a cycle.
    chunks=list(nx.biconnected_components(a))
    if any(len(bc)>2 and not all(a.subgraph(bc).degree(v)==2 for v in bc) for bc in chunks): return None
    if len(g)%2: return False
    for bc in chunks:
        if len(bc)==2: continue
        bset={v[1] for v in bc if v[0]=='b'}
        eset={v[1] for v in bc if v[0]=='e'}
        if any(len(paths[e])==2 for e in eset): continue
        # Any matched bridge flag at a cycle-block endpoint makes it flexible.
        free=False
        for e,p in paths.items():
            if e in eset: continue
            if bid[p[0]] in bset or bid[p[-1]] in bset:
                assert not (bid[p[0]] in bset and bid[p[-1]] in bset)
                u,v=(p[0],p[1]) if bid[p[0]] in bset else (p[-1],p[-2])
                g.remove_edge(u,v)
                side=len(nx.node_connected_component(g,v))
                g.add_edge(u,v)
                if side%2: free=True
        if not free and (sum(len(blocks[b]) for b in bset)+sum(len(paths[e])-2 for e in eset))%4:
            return False
    return True


def expanded(q,rng):
    g=nx.Graph(); ports={}
    # Use triangle or diamond blocks whenever degree allows; distinct ports.
    for v in q:
        d=q.degree(v)
        n=4 if d<=2 and rng.randrange(3)==0 else 3
        b=[(v,i) for i in range(n)]
        g.add_edges_from((a,c) for a,c in I.combinations(b,2) if n==3 or {a[1],c[1]}!={0,1})
        ports[v]=iter(b[:2] if n==4 else b)
    for k,(u,v) in enumerate(q.edges(keys=False)):
        a,b=next(ports[u]),next(ports[v]); ell=rng.randint(1,4)
        if u==v: ell=max(3,ell)  # prevents new triangle-edge blocks
        p=[a]+[('p',k,j) for j in range(ell-1)]+[b]
        nx.add_path(g,p)
    return nx.convert_node_labels_to_integers(g)


def main():
    nchecked=0; pos=0; neg=0
    for g in nx.graph_atlas_g():
        if not g or not nx.is_connected(g) or not all(2<=d<=3 for _,d in g.degree) or not clawfree(g): continue
        k=criterion(g)
        if k is None: continue
        assert k==brute(g),(g.edges,k)
        nchecked+=1;pos+=int(k);neg+=int(not k)
    print('atlas',nchecked,'yes',pos,'no',neg)
    rng=random.Random(115)
    nchecked=pos=neg=0
    for _ in range(2000):
        n=rng.randrange(1,5)
        q=nx.MultiGraph(); q.add_nodes_from(range(n))
        for v in range(1,n):
            u=rng.choice([w for w in range(v) if q.degree(w)<3]);q.add_edge(u,v)
        # Add at most two edges, including loops or parallel cycles, only if ports fit.
        for _ in range(rng.randrange(3)):
            cand=[(u,v) for u in q for v in q if u<=v and q.degree(u)+(2 if u==v else 1)<=3 and q.degree(v)+1<=3]
            if cand:q.add_edge(*rng.choice(cand))
        g=expanded(q,rng)
        if len(g)>18:continue
        k=criterion(g)
        if k is None:continue
        assert k==brute(g),(q.edges,g.edges,k)
        nchecked+=1;pos+=int(k);neg+=int(not k)
    print('generated',nchecked,'yes',pos,'no',neg)

if __name__=='__main__':main()

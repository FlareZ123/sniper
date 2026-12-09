"""Finite diagnostics for class-star localization and monochromatic-boundary profiles.
Uses the independently exhaustive solver in block_scramble_agent10.py.
"""
from collections import defaultdict
from itertools import combinations
import random
import networkx as nx
from block_scramble_agent10 import Graph, bits


def quotient(G, r):
    groups = defaultdict(int)
    cuts = G.cheap(r)
    for u in bits(G.V):
        groups[tuple(bool(S & u) for S in cuts)] |= u
    C = list(groups.values())
    q = nx.Graph()
    q.add_nodes_from(C)
    cls = {u: S for S in C for u in bits(S)}
    q.add_edges_from((cls[u], cls[v]) for u, v, w in G.edges if cls[u] != cls[v])
    return q


def class_star(G, h, r, C, roots):
    return all(any(E & C or all(E & ~S or S & C for S in G.cheap(r)) for E in ds)
               for ds in G.domains(h, roots))


def block_localization(G, h, r, roots):
    q = quotient(G, r)
    if len(q) == 1:
        return G.exact(h, r, roots)
    if any(class_star(G, h, r, C, roots) for C in nx.articulation_points(q)):
        return True
    return any(G.exact(h, r, roots + (sum(B),)) for B in nx.biconnected_components(q))


def profile(G, T, r, roots=()):
    """Terminal cut table and all exact deletion-type tuples, including root colours."""
    ts = list(bits(T))
    subsets = [sum(S) for j in range(len(ts)+1) for S in combinations(ts,j)]
    mu = [r] * len(subsets)
    S = G.V
    while True:
        c = min(r, sum(w for u,v,w in G.edges if bool(u&S) != bool(v&S)))
        i = subsets.index(S&T)
        mu[i] = min(mu[i],c)
        if not S:break
        S=(S-1)&G.V
    deletion = []
    for j in range(len(ts)):
        types = set()
        for H in combinations(bits(G.V^T),j):
            sig=[]
            for S in subsets:
                C=[E for E in G.components(G.V & ~(sum(H)|(T^S))) if E&S]
                sig.append((tuple(sorted(E&S for E in C)),tuple(any(E&R for E in C) for R in roots)))
            types.add(tuple(sig))
        deletion.append(frozenset(types))
    return tuple(mu),tuple(deletion)


def make_local(rng, n, r):
    # Terminals 0,1. Every component touches at least one terminal.
    G=nx.gnp_random_graph(n,rng.uniform(0.25,0.8),seed=rng)
    G.remove_edge(0,1) if G.has_edge(0,1) else None
    if any(not ({0,1}&C) for C in nx.connected_components(G)):
        return None
    return Graph((1<<n)-1,[(1<<u,1<<v,rng.randint(1,r)) for u,v in G.edges])


def main():
    rng=random.Random(1015402); checks=0; stars=0; nontrivial=0
    for X in nx.graph_atlas_g():
        n=len(X)
        if n<3 or not nx.is_connected(X):continue
        V=(1<<n)-1
        for weighted in (False,True):
            G=Graph(V,[(1<<u,1<<v,rng.randint(1,4) if weighted else 1) for u,v in X.edges()])
            for h,r in ((3,2),(4,3),(3,3),(4,4),(5,5)):
                q=quotient(G,r)
                if len(q)<3 or not list(nx.articulation_points(q)):continue
                # Nontrivial means a class with more than one original vertex.
                nontrivial += any(C.bit_count()>1 for C in q)
                for roots in ((),(rng.randint(1,V),),(rng.randint(1,V),rng.randint(1,V))):
                    direct=G.exact(h,r,roots)
                    assert direct==block_localization(G,h,r,roots),(X.edges(),h,r,roots)
                    checks+=1
                    stars+=any(class_star(G,h,r,C,roots) for C in nx.articulation_points(q))
            for f in (Graph.components,Graph.cheap,Graph.robust,Graph.compatible):f.cache_clear()
    print('PASS quotient localization',checks,'star successes',stars,'nontrivial class cases',nontrivial)
    # Realized local profile matches, with distinct region sizes and a root label.
    # Exterior vertices are terminals plus up to three other vertices. A heavy
    # terminal edge guarantees monochromaticity in both tested contexts.
    groups={}; pairs=[]
    r=4;T=3
    for i in range(1200):
        n=rng.randrange(3,7);W=make_local(rng,n,r)
        if W is None:continue
        R=rng.randint(1,W.V)
        key=profile(W,T,r,(R,))
        if key in groups and groups[key][0].V!=W.V:
            pairs.append((groups[key],(W,R)))
        else:groups[key]=(W,R)
    tests=0;yes=0
    for (W,R),(Z,S) in pairs[:100]:
        # Shared exterior root labels on terminals and vertices 6..8.
        extV=T|(7<<6)
        extE=[(1,2,r)]
        for u,v in combinations(bits(extV),2):
            if (u,v)!=(1,2) and rng.random()<0.5:extE.append((u,v,rng.randint(1,3)))
        U=Graph(extV|W.V,extE+list(W.edges));Y=Graph(extV|Z.V,extE+list(Z.edges))
        extR=rng.choice([0,1,2,64,128,256])
        # Root labels on shared terminals must agree globally.
        # Equal maximal trace signatures imply equal terminal-only colour only
        # if a deletion isolates them; retain only exact terminal labels.
        if R&T != S&T:continue
        for h in (2,3,4,5):
            a=U.exact(h,r,(extV,R|extR));b=Y.exact(h,r,(extV,S|extR))
            assert a==b,(W.edges,Z.edges,R,S,extE,extR,h)
            tests+=1;yes+=a
        for f in (Graph.components,Graph.cheap,Graph.robust,Graph.compatible):f.cache_clear()
    print('PASS profile substitutions',tests,'YES',yes,'different-size matched pairs',len(pairs))


if __name__=='__main__':main()

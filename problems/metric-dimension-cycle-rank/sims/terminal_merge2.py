"""Exact endpoint construction for rooted trees with terminal merges.
Requires networkx==3.6.1. No randomized search for a valid orientation.
"""
import argparse
import itertools as it
import random
import networkx as nx


def construct(tree, sinks, horizontal, gate, parent, root=0):
    """Return G, cotree endpoint selections, marks, and certificate counters.

    tree: rooted tree; sinks: {new vertex: list of >=2 equal-depth parents}.
    horizontal: distinct edges between equal-height vertices.
    parent: chosen BFS parent for each sink. Return None if a module lacks an anchor.
    """
    h = nx.single_source_shortest_path_length(tree, root)
    G = tree.copy()
    I = nx.Graph()
    for z, ps in sinks.items():
        assert z not in h and len(set(ps)) == len(ps) >= 2 and parent[z] in ps
        assert len({h[p] for p in ps}) == 1
        h[z] = h[ps[0]] + 1
        G.add_edges_from((p, z) for p in ps)
        I.add_edges_from((p, z) for p in ps)
    for u, v in horizontal:
        assert u != v and h[u] == h[v] and not G.has_edge(u, v)
        G.add_edge(u, v)
    assert nx.is_tree(tree) and gate in G and gate != root and min(dict(G.degree()).values()) >= 2
    assert h == nx.single_source_shortest_path_length(G, root)
    H = nx.Graph(horizontal)
    selected = {}
    def key(u, v): return tuple(sorted((u, v)))
    def cover_component(F, C, omit=None):
        # Tree: select all but omit. Cyclic: select every vertex.
        if omit is not None:
            R = nx.bfs_tree(F.subgraph(C), omit)
            for u, v in R.edges(): selected[key(u, v)] = v
        else:
            cycle = nx.cycle_basis(F.subgraph(C))[0]
            for u, v in zip(cycle, cycle[1:] + cycle[:1]): selected[key(u, v)] = v
            seen = set(cycle); queue = list(cycle)
            for u in queue:
                for v in F[u]:
                    if v not in seen:
                        seen.add(v); queue.append(v); selected[key(u, v)] = v
        for u, v in F.subgraph(C).edges(): selected.setdefault(key(u, v), u)
    for C in nx.connected_components(H):
        # All but at most one marked, even for an acyclic horizontal component.
        cover_component(H, C, min(C) if H.subgraph(C).number_of_edges() == len(C)-1 else None)
    A = {root, gate} | set(selected.values())
    F = nx.Graph(); F.add_nodes_from(I)
    F.add_edges_from((p, z) for z, ps in sinks.items() for p in ps if p != parent[z])
    comps = [set(C) for C in nx.connected_components(F)]
    idx = {v: i for i, C in enumerate(comps) for v in C}
    full = {i for i,C in enumerate(comps) if F.subgraph(C).number_of_edges() >= len(C) or C & A}
    rt = nx.bfs_tree(tree, root)
    descendants = {g: nx.descendants(rt, g) | {g} for g in A if g in tree}
    omit = {}; counts = dict(full=0, cross=0, private=0, modules=0)
    for module in nx.connected_components(I):
        ids = {idx[v] for v in module}
        Q = nx.Graph(); Q.add_nodes_from(ids)
        P = module & set(tree); Z = module & set(sinks)
        for z in sorted(Z):
            c, d = idx[z], idx[parent[z]]
            if c != d: Q.add_edge(c, d, sink=z)
        assert nx.is_connected(Q)
        roots = ids & full
        anchor = None
        if roots:
            counts['full'] += 1
        else:
            g = next((g for g, R in descendants.items() if P & R and P - R), None)
            if g is None: return None
            R = descendants[g]
            z = next(z for z in sorted(Z) if set(sinks[z]) & R and set(sinks[z]) - R)
            p = parent[z]
            q = next(q for q in sinks[z] if (q in R) != (p in R))
            c, d = idx[z], idx[p]
            omit[c] = q; roots = {c, d}
            if c != d:
                omit[d] = p; counts['cross'] += 1; anchor = (p, q, g)
            else:
                counts['private'] += 1
        # Multi-source BFS in quotient. Choose a representative that activates the parent edge.
        seen = set(roots); queue = sorted(roots)
        for c in queue:
            for d, e in sorted(Q[c].items()):
                if d in seen: continue
                seen.add(d); queue.append(d)
                if d in full: continue
                z = e['sink']
                if idx[parent[z]] == d: omit[d] = parent[z]
                else:
                    assert idx[z] == d
                    omit[d] = min(F[z])
        assert seen == ids
        # Directly check the closed-component assertion used in the proof.
        U = {omit[i] for i in ids if i in omit}
        J = nx.Graph(); J.add_nodes_from(U); private = set()
        for z in Z:
            ns = U & set(sinks[z]); assert len(ns) <= 2
            if len(ns) == 1: private |= ns
            elif len(ns) == 2: J.add_edge(*ns)
        for C in nx.connected_components(J):
            if C & private: continue
            assert anchor is not None and set(anchor[:2]) <= C
        counts['modules'] += 1
    for i, C in enumerate(comps):
        if i not in full: cover_component(F, C, omit[i])
        elif F.subgraph(C).number_of_edges() == len(C)-1:
            cover_component(F, C, min(C & A))
        else: cover_component(F, C)
    M = {root, gate} | set(selected.values())
    T = {key(u,v) for u,v in tree.edges()} | {key(z,p) for z,p in parent.items()}
    assert set(selected) == {key(u,v) for u,v in G.edges()} - T
    assert len(selected) == G.number_of_edges() - len(G) + 1
    assert all(v in e for e,v in selected.items()) and set(sinks) <= M
    D = dict(nx.all_pairs_shortest_path_length(G))
    codes = {tuple(D[x][s] - h[x] for s in sorted(M)) for x in G}
    assert len(codes) == len(G), (list(G.edges()), gate, parent, sorted(M))
    assert all(any(D[x][s]+h[x] <= h[s]+1 for s in M if s != root) for x in G)
    return G, selected, M, counts


def cases(seed, trials):
    rng = random.Random(seed)
    # Fixed all-small incidence families on 2-4 leaves of a depth-two branching tree.
    for n in range(2, 4):
        # Vary branch shapes (all leaves at depth 2).
        for split in range(1, n):
            leaves = list(range(3, n+3))
            tree = nx.Graph([(0,1),(0,2)] + [(1 if i<split else 2,p) for i,p in enumerate(leaves)])
            hyper = [x for k in range(2,n+1) for x in it.combinations(leaves,k)]
            for m in range(1, min(3,len(hyper))+1):
                for fam in it.combinations_with_replacement(hyper,m):
                    Z = {n+3+i:list(ps) for i,ps in enumerate(fam)}
                    I = nx.Graph((p,z) for z,ps in Z.items() for p in ps)
                    if set(leaves)-set(I) or not nx.is_connected(I): continue
                    for par in it.product(*Z.values()):
                        p = dict(zip(Z, par))
                        for b in list(tree)+list(Z):
                            if b: yield tree,Z,[],b,p,True
    for _ in range(trials):
        # Arbitrary branching, equal-depth terminal incidence; arbitrary horizontal shortcuts.
        tree = nx.Graph(); tree.add_node(0); layer=[0]; n=1
        for depth in range(rng.randint(1,5)):
            nextlayer=[]
            for u in layer:
                k=rng.randint(2,4) if depth==0 else rng.randint(1,3)
                for _ in range(k): tree.add_edge(u,n); nextlayer.append(n); n+=1
            layer=nextlayer
        if len(tree)>120: continue
        rng.shuffle(layer); Z={}
        # A chain of 2-parent sinks ensures connected incidence. Add random hyperedges.
        for p,q in zip(layer,layer[1:]): Z[n]=[p,q];n+=1
        for _ in range(rng.randrange(len(layer)+1)):
            Z[n]=rng.sample(layer,rng.randint(2,min(len(layer),5)));n+=1
        p={z:rng.choice(ps) for z,ps in Z.items()}
        h=nx.single_source_shortest_path_length(tree,0);h.update({z:h[ps[0]]+1 for z,ps in Z.items()})
        H=[(u,v) for u,v in it.combinations(h,2) if h[u]==h[v] and rng.random()<.05]
        b=rng.choice(list(set(h)-{0}));yield tree,Z,H,b,p,True
    # Additional variable-depth and disconnected incidence cases, only with certified anchors.
    for _ in range(trials):
        tree=nx.Graph();tree.add_node(0);layers=[[0]];n=1
        for depth in range(rng.randrange(1,5)):
            nxt=[]
            for u in layers[-1]:
                for _ in range(rng.randint(2,4) if depth==0 else rng.randint(0,2)):
                    tree.add_edge(u,n);nxt.append(n);n+=1
            if not nxt:break
            layers.append(nxt)
        Z={};h=nx.single_source_shortest_path_length(tree,0)
        for layer in layers[1:]:
            if len(layer)<2:continue
            for _ in range(rng.randrange(1,len(layer)+1)):
                Z[n]=rng.sample(layer,rng.randint(2,min(4,len(layer))));h[n]=h[layer[0]]+1;n+=1
        H=[(u,v) for u,v in it.combinations(h,2) if h[u]==h[v] and rng.random()<.18]
        g=tree.copy();g.add_edges_from((p,z) for z,ps in Z.items() for p in ps);g.add_edges_from(H)
        if min(dict(g.degree()).values())<2:continue
        p={z:rng.choice(ps) for z,ps in Z.items()};b=rng.choice(list(set(h)-{0}));yield tree,Z,H,b,p,False


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--seed',type=int,default=20261215);ap.add_argument('--trials',type=int,default=2000);ap.add_argument('--skip-small',action='store_true');args=ap.parse_args()
    totals=dict(full=0,cross=0,private=0,modules=0);n=vertices=skipped=general=0
    for tree,Z,H,b,p,must in cases(args.seed,args.trials):
        if args.skip_small and len(tree)<=7 and not H:continue
        result=construct(tree,Z,H,b,p)
        if result is None:
            assert not must;skipped+=1;continue
        G,_,_,stats=result;n+=1;vertices+=len(G);general+=not must
        for k,v in stats.items():totals[k]+=v
    print('PASS',n,'constructions;',vertices,'exact codes;',general,'general anchored;',skipped,'unanchored skipped;',totals)

if __name__=='__main__':main()

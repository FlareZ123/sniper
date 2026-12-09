#!/usr/bin/env python3
"""Exact construction diagnostic for the matched independent-Hall lemma."""
import itertools as it
import random
import networkx as nx


def forest_rep(labels, nbrs, vertices):
    labels = sorted(labels, key=lambda b: (len(nbrs[b]), b))
    def go(i, part, chosen):
        if i == len(labels):
            return chosen
        b = labels[i]
        for x, y in it.combinations(sorted(nbrs[b]), 2):
            p, q = part[x], part[y]
            if p == q:
                continue
            out = go(i+1, {v: p if a == q else a for v,a in part.items()},
                     {**chosen, b:(x,y)})
            if out is not None:
                return out
        return None
    out = go(0, {v:v for v in vertices}, {})
    assert out is not None
    return out


def det(rows):
    a = [list(r) for r in rows]
    n = len(a)
    if n == 0:
        return 1
    sign, prev = 1, 1
    for k in range(n-1):
        j = next((j for j in range(k,n) if a[j][k]), None)
        if j is None:
            return 0
        if j != k:
            a[k],a[j] = a[j],a[k]
            sign = -sign
        p = a[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                x = a[i][j]*p - a[i][k]*a[k][j]
                assert x % prev == 0
                a[i][j] = x//prev
            a[i][k] = 0
        prev = p
    return sign*a[-1][-1]


def cycle_rep(labels, nbrs, vertices, b0, b1):
    labels, vertices = sorted(labels), sorted(vertices)
    def vec(p):
        return tuple(int(v==p[0])-int(v==p[1]) for v in vertices[:-1])
    u = forest_rep(set(labels)-{b0},nbrs,vertices)
    w = forest_rep(set(labels)-{b1},nbrs,vertices)
    u[b0] = tuple(sorted(nbrs[b0])[:2])
    w[b1] = tuple(sorted(nbrs[b1])[:2])
    def good(v):
        return all(det([v[b] for b in labels if b != skip]) != 0
                   for skip in (b0,b1))
    for t in range(2*len(labels)-1):
        v = {b:tuple((1-t)*x+t*y for x,y in zip(vec(u[b]),vec(w[b])))
             for b in labels}
        if good(v):
            break
    else:
        raise AssertionError('interpolation')
    ans = {}
    for b in labels:
        for p in it.combinations(sorted(nbrs[b]),2):
            v2 = {**v,b:vec(p)}
            if good(v2):
                v, ans[b] = v2,p
                break
        else:
            raise AssertionError('pair replacement')
    return ans


def maxmatch(H):
    return set(nx.max_weight_matching(H,maxcardinality=True))


def bipcover(H):
    H = nx.Graph(H)
    side = {v for v,c in nx.bipartite.color(H).items() if c==0}
    M = nx.bipartite.maximum_matching(H,top_nodes=side)
    X = set(nx.bipartite.to_vertex_cover(H,M,top_nodes=side))
    pairs = {(v,M[v]) for v in side if v in M}
    assert len(X)==len(pairs)
    return X,pairs


def component_tds(F, special):
    H = nx.Graph(F)
    if nx.is_bipartite(H):
        X,M = bipcover(H)
        odd_hard = False
    else:
        b0,b1 = special
        edges = {k:(u,v) for u,v,k in F.edges(keys=True)}
        e0,e1 = edges[b0],edges[b1]
        T = H.copy(); T.remove_edge(*e0)
        path = nx.shortest_path(T,*e0)
        cyc = H.subgraph(path).copy()
        assert len(cyc)==len(path) and len(cyc)%2==1
        trees = H.copy(); trees.remove_edges_from(cyc.edges())
        TV = {v:trees.subgraph(nx.node_connected_component(trees,v)).copy()
              for v in path}
        assert sum(len(t) for t in TV.values())==len(H)
        root = next((v for v,t in TV.items()
                     if len(maxmatch(t))>len(maxmatch(t.subgraph(set(t)-{v})))),None)
        if root is not None:
            t = TV[root]
            X,_ = bipcover(t.subgraph(set(t)-{root})); X.add(root)
            M = maxmatch(t)
            xx,mm = bipcover(H.subgraph(set(H)-set(t)))
            X |= xx; M |= mm
            assert len(X)==len(M)
            odd_hard = False
        else:
            X,M = set(),set()
            for v,t in TV.items():
                xx,_ = bipcover(t); assert v not in xx
                X |= xx; M |= maxmatch(t.subgraph(set(t)-{v}))
            xx,_ = bipcover(T.subgraph(path)); X |= xx
            M |= maxmatch(cyc.subgraph(set(path)-set(e1))); M.add(e1)
            assert len(X)==len(M)
            odd_hard = True
    Y = {next(iter(F[u][v])) for u,v in M}
    covered = {v for e in M for v in e}
    for u in set(F)-covered:
        v = next(iter(F[u])); Y.add(next(iter(F[u][v])))
    assert len(X)+len(Y)<=len(F)
    if odd_hard:
        assert special[1] in Y
    return X,Y,odd_hard


def construct(G,C,B,W):
    C,B,W = set(C),set(B),set(W)
    J = nx.Graph(); J.add_nodes_from(C|B)
    nbrs = {b:set(G[b])&C for b in B}
    J.add_edges_from((b,c) for b in B for c in nbrs[b])
    match = nx.bipartite.maximum_matching(J,top_nodes=B)
    if any(b not in match for b in B):
        return None
    D = nx.DiGraph(); D.add_nodes_from(C)
    D.add_edges_from((match[b],c) for b in B for c in nbrs[b] if c != match[b])
    sinks = [S for S in nx.strongly_connected_components(D)
             if not any(v not in S for u in S for v in D[u])]
    F = nx.MultiGraph(); F.add_nodes_from(C)
    specials = []
    target = set().union(*sinks) if sinks else set()
    for S in sinks:
        labels = {match[c] for c in S if c in match}
        if not labels:
            assert len(S)==1
            continue
        assert len(labels)==len(S)
        b0,b1 = next((u,v) for u,v in G.subgraph(labels).edges())
        reps = cycle_rep(labels,nbrs,S,b0,b1)
        F.add_edges_from((x,y,b) for b,(x,y) in reps.items())
        specials.append((b0,b1))
    dist = nx.multi_source_dijkstra_path_length(D.reverse(copy=False),target) if target else {}
    for c in C-target:
        v = next(v for v in D[c] if dist[v]==dist[c]-1)
        F.add_edge(c,v,key=match[c])
    assert {k for u,v,k in F.edges(keys=True)}==B
    out = set(W); hard = 0
    for S in nx.connected_components(F):
        f = F.subgraph(S).copy()
        if len(f)==1:
            u = next(iter(f)); out.add(next(iter(G[u])))
            continue
        labs = {k for u,v,k in f.edges(keys=True)}
        spec = [s for s in specials if s[0] in labs]
        assert len(spec)==f.number_of_edges()-len(f)+1
        x,y,h = component_tds(f,spec[0] if spec else None)
        out |= x|y; hard += h
    assert len(out)<=len(C)+len(W)
    assert all(set(G[v])&out for v in C|B|W)
    return out,len(specials),hard


def indep_core(G):
    vs = list(G); n=len(vs); index={v:i for i,v in enumerate(vs)}
    adj=[sum(1<<index[w] for w in G[v]) for v in vs]
    a=0; core=union=0
    ok=bytearray(1<<n); ok[0]=1
    for s in range(1,1<<n):
        bit=s&-s; i=bit.bit_length()-1; r=s^bit
        ok[s]=ok[r] and not (adj[i]&r)
        if ok[s]:
            k=s.bit_count()
            if k>a:
                a=k; core=union=s
            elif k==a:
                core &= s; union |= s
    return a,{vs[i] for i in range(n) if core>>i&1},{vs[i] for i in range(n) if union>>i&1}


def main():
    rng=random.Random(471204)
    atlas=[g for g in nx.graph_atlas_g() if len(g)>=2 and min(dict(g.degree()).values())>0]
    samples=[nx.gnp_random_graph(rng.randint(3,14),rng.uniform(.08,.9),seed=rng.randrange(1<<30)) for _ in range(3000)]
    for name,gs in [('atlas',atlas),('random',samples)]:
        n=ke=matched=cyclic=hard=0
        for G in gs:
            if min(dict(G.degree()).values())==0: continue
            n+=1
            a,C,K=indep_core(G); W=K-C; R=set(G)-K
            B={b for b in R if not (set(G[b])&W)}
            iske=a+len(maxmatch(G))==len(G); ke+=iske
            ret=construct(G,C,B,W)
            if ret is None:
                assert not iske
                continue
            out,q,h=ret; matched+=1; cyclic+=q; hard+=h
            assert all(set(G[v])&out for v in G)
        print(name,n,'KE',ke,'matched',matched,'cyclic sinks',cyclic,'hard odd',hard)
    # Deliberately force the odd unicyclic branch with 3 core vertices,
    # 3 labels incident in a triangle, and one adjacency of two labels.
    G=nx.Graph([(0,3),(1,3),(1,4),(2,4),(2,5),(0,5),(3,4)])
    a,C,K=indep_core(G); assert C==K=={0,1,2}
    out,q,h=construct(G,C,set(G)-C,set()); assert q==h==1
    print('odd forced fixture',sorted(out),'PASS')

if __name__=='__main__': main()

#!/usr/bin/env python3
"""Finite diagnostics for the analytic clique-sum and prescribed-ball lemmas."""
import itertools as it
import random
import networkx as nx


def balls(g):
    n = {v: {v} | set(g[v]) for v in g}
    b = {v: set().union(*(n[w] for w in n[v])) for v in g}
    return n, b


def packing(x, b):
    h = nx.Graph()
    h.add_nodes_from(x)
    h.add_edges_from((u, v) for u, v in it.combinations(x, 2) if v not in b[u])
    return nx.graph_clique_number(h) if hasattr(nx, 'graph_clique_number') else max(map(len, nx.find_cliques(h)), default=0)


def glued_case(rng, virtual):
    s = rng.randrange(1, 4)
    k = rng.randrange(2, 5)
    S = set(range(s))
    base = [(a, b) for a, b in it.combinations(S, 2) if not virtual or rng.random() < .5]
    parts, strict = [], []
    z = s
    for _ in range(k):
        I = set(range(z, z + rng.randrange(1, 7)))
        z += len(I)
        H = nx.Graph()
        H.add_nodes_from(S | I)
        H.add_edges_from(base)
        H.add_edges_from((a, b) for a, b in it.combinations(sorted(S | I), 2)
                         if not (a in S and b in S) and rng.random() < .32)
        parts.append(H)
        strict.append(I)
    G = nx.compose_all(parts)
    X = {v for v in G if rng.random() < .65}
    T = X & S
    N, B = balls(G)
    pb = [balls(H)[1] for H in parts]
    Xi = [X & I for I in strict]
    F = [{x for x in A if not N[x] & S} for A in Xi]
    q = [packing(A, b) for A, b in zip(F, pb)]
    Q = sum(q)
    if virtual:
        if any(packing(T, b) > 1 for b in pb):
            return False
        for t in T:
            used = set()
            for A, b in zip(Xi, pb):
                bad = set().union(*(N[x] & S for x in A if x not in b[t]))
                if bad & used:
                    return False
                used |= bad
    p = packing(X, B)
    assert p >= Q
    if p == Q:
        assert all(packing(A, b) == v for A, b, v in zip(Xi, pb, q))
        assigned = [set() for _ in Xi]
        for t in T:
            i = next((i for i in range(k) if packing(Xi[i] | {t}, pb[i]) == q[i]), None)
            assert i is not None, (G.edges(), X, t, q)
            assigned[i].add(t)
        assert all(packing(A | U, b) == v for A, U, b, v in zip(Xi, assigned, pb, q))
    return True


def refine(G, t):
    ok, emb = nx.check_planarity(G)
    assert ok
    seen, fs = set(), []
    for u, v in emb.edges():
        if (u, v) not in seen:
            f = emb.traverse_face(u, v, seen)
            assert len(f) == 3
            fs.append(f)
    H = nx.Graph()
    for f in fs:
        P = {(a,b): tuple(sorted((v,w) for v,w in zip(f,(a,b,t-a-b)) if w))
             for a in range(t+1) for b in range(t-a+1)}
        H.add_nodes_from(P.values())
        for a,b in P:
            for da,db in ((1,0),(0,1),(1,-1)):
                if (a+da,b+db) in P:
                    H.add_edge(P[a,b], P[a+da,b+db])
    return nx.convert_node_labels_to_integers(H)


def check_local(G):
    N, B = balls(G)
    assert max(map(len, N.values())) <= 7
    count = 0
    for x in G:
        U = sorted(B[x]); index = {v:i for i,v in enumerate(U)}
        full = (1 << len(U)) - 1
        m = [sum(1 << index[w] for w in N[v] & B[x]) for v in U]
        seen = 0
        for k in range(1, 5):
            for C in it.combinations(range(len(U)), k):
                union = 0
                for i in C:
                    union |= m[i]
                if union == full:
                    for i in C:
                        seen |= 1 << i
                    if seen | (1 << index[x]) == full:
                        break
            if seen | (1 << index[x]) == full:
                break
        assert seen | (1 << index[x]) == full, (G.edges(),x,U)
        count += len(U)-1
    return count


def obstruction(c):
    n = 2*c+1
    base = nx.complete_graph(n)
    base.remove_edge(0,1)
    G = nx.Graph(); X = {0}
    for j in (0,1):
        conv = {v: (0 if v==0 else (j,v)) for v in base}
        X.update(conv.values())
        for u,v in base.edges():
            z = ('e',j,u,v)
            G.add_edges_from([(conv[u],z),(z,conv[v])])
        G.add_edge('t',conv[1])
    N,B = balls(G)
    assert max(len(X & A) for A in N.values()) <= 2
    assert len(X)==4*c+1 and packing(X,B)==2
    C = {0} | {('e',j,i,i+1) for j in (0,1) for i in range(1,n,2)}
    assert len(C)==2*c+1 and X <= set().union(*(N[v] for v in C))


def lattice_check():
    dist = lambda p,q: max(abs(p[0]-q[0]),abs(p[1]-q[1]),abs(sum(p)-sum(q)))
    ball = lambda x,r: {(x[0]+a,x[1]+b) for a in range(-r,r+1) for b in range(-r,r+1) if dist((0,0),(a,b))<=r}
    F = {p for p in ball((0,0),2) if p >= (0,0)}
    assert F <= ball((1,-1),1) | ball((1,1),1)
    X = {(0,0),(2,0),(2,-2)}
    assert all(dist(u,v)<=2 for u,v in it.combinations(X,2))
    assert not set.intersection(*(ball(x,1) for x in X))
    for ps,k in [([(0,0)],4), ([(0,0),(4,0)],7)]:
        T = sorted(set.union(*(ball(x,2) for x in ps)))
        C = set.union(*(ball(x,1) for x in T))
        masks = {sum(1<<i for i,x in enumerate(T) if dist(c,x)<=1) for c in C}
        masks = [m for m in masks if not any(m!=q and m&q==m for q in masks)]
        by = [[m for m in masks if m>>i&1] for i in range(len(T))]
        from functools import lru_cache
        @lru_cache(None)
        def f(s):
            if not s: return 0
            i = min((i for i in range(len(T)) if s>>i&1), key=lambda i:len(by[i]))
            return 1+min(f(s&~m) for m in by[i])
        assert f((1<<len(T))-1)==k


def main():
    rng = random.Random(241213)
    n = sum(glued_case(rng,False) for _ in range(4000))
    m = sum(glued_case(rng,True) for _ in range(12000))
    print('actual clique cases',n,'admissible virtual cases',m,flush=True)
    for c in range(2,11): obstruction(c)
    print('9 sharp generic obstructions PASS',flush=True)
    graphs=[G for G in nx.graph_atlas_g() if len(G)>=3 and len(G.edges)==3*len(G)-6 and max(dict(G.degree()).values())<=6 and nx.check_planarity(G)[0]]
    for G in [nx.complete_graph(4),nx.octahedral_graph(),nx.icosahedral_graph()]:
        graphs.extend(refine(G,t) for t in range(2,6))
    total=0
    for G in graphs: total+=check_local(G)
    print('triangulations',len(graphs),'prescribed centers',total,'PASS',flush=True)
    lattice_check()
    print('lattice half-ball and exact local obstructions PASS',flush=True)

if __name__=='__main__': main()

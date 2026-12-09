#!/usr/bin/env python3
"""Diagnostic for clique-partition boundary matching. Python 3 + NetworkX."""
import itertools
import random
import networkx as nx

def construct(G, U, Y, Z, groups):
    U, Y, Z = map(set, (U, Y, Z))
    assert set().union(*groups) == Y and sum(map(len, groups)) == len(Y)
    H = nx.Graph()
    H.add_nodes_from(U)
    C = [('C', i) for i in range(len(groups))]
    H.add_nodes_from(C)
    reps = {}
    for i, group in enumerate(groups):
        assert all(G.has_edge(x, y) for x, y in itertools.combinations(group, 2))
        for u in U:
            cand = sorted(set(group) & set(G[u]))
            if cand:
                y = min(cand, key=lambda x: (not bool(set(G[x]) & Z), x))
                reps[u, C[i]] = y
                H.add_edge(u, C[i])
    M = nx.algorithms.bipartite.maximum_matching(H, top_nodes=U)
    K = nx.algorithms.bipartite.to_vertex_cover(H, M, top_nodes=U)
    S = set(K & U)
    bad = 0
    for c in K.intersection(C):
        u = M[c]
        assert u not in K
        y = reps[u, c]
        S.add(y)
        z = set(G[y]) & Z
        if z:
            S.add(min(z))
        else:
            S.add(u)
            bad += 1
    assert len(K) == len(M) // 2
    return S, len(K), bad

def cost(G, U, Y, Z, S):
    U, Y, Z = map(set, (U, Y, Z))
    dom = S | {v for u in S for v in G[u]}
    assert Y <= dom
    comps = list(nx.connected_components(G.subgraph(S)))
    assert all(c & (U | Z) for c in comps)
    return len(S) + sum(not(c & Z) for c in comps) + len(U-dom)

def exact_k(G, U, Y, Z):
    H = G.copy()
    H.add_edges_from([(-1, z) for z in Z])
    return max(len(T) for n in range(len(Y)+1)
               for T in itertools.combinations(Y, n)
               if nx.is_bipartite(H.subgraph(set(U) | set(Z) | set(T) | {-1})))

def trial(G, U, Y, Z, groups):
    S, nu, bad = construct(G, U, Y, Z, groups)
    c = cost(G, U, Y, Z, S)
    assert c <= len(U)+nu+bad
    k = exact_k(G, U, Y, Z)
    return int(nu+bad <= k), int(bad == 0), int(c <= len(U)+k)

def main():
    U, Y, Z = [0,1], [2,3,4], [5,6]
    totals = [0,0,0,0]
    partitions = [[{2},{3},{4}],[{2,3},{4}],[{2,4},{3}],[{3,4},{2}],[{2,3,4}]]
    for p in itertools.product(range(1,4), repeat=3):
        for q in itertools.product(range(4), repeat=3):
            for yy in range(8):
                G=nx.Graph(); G.add_nodes_from(U+Y+Z)
                G.add_edges_from((y,u) for y,m in zip(Y,p) for i,u in enumerate(U) if m>>i&1)
                G.add_edges_from((y,z) for y,m in zip(Y,q) for i,z in enumerate(Z) if m>>i&1)
                G.add_edges_from(e for i,e in enumerate(itertools.combinations(Y,2)) if yy>>i&1)
                for groups in partitions:
                    if not all(G.has_edge(x,y) for g in groups for x,y in itertools.combinations(g,2)):
                        continue
                    vals=trial(G,U,Y,Z,groups)
                    totals[0]+=1
                    for i,v in enumerate(vals,1):totals[i]+=v
    print('exhaustive partitions',totals)
    rng=random.Random(38180); totals=[0,0,0,0]; perfect=0
    for i in range(2500):
        m,n,z=rng.randint(1,8),rng.randint(1,9),rng.randint(1,6)
        U=list(range(m));Y=list(range(m,m+n));Z=list(range(m+n,m+n+z))
        G=nx.Graph();G.add_nodes_from(U+Y+Z)
        groups=[]
        for y in Y:
            if not groups or rng.random()<.45:groups.append({y})
            else:rng.choice(groups).add(y)
            N={u for u in U if rng.random()<.4} or {rng.choice(U)}
            G.add_edges_from((u,y) for u in N)
            N={a for a in Z if rng.random()<.3}
            if i%2==0 and not N:N={rng.choice(Z)}
            G.add_edges_from((a,y) for a in N)
        G.add_edges_from(e for g in groups for e in itertools.combinations(g,2))
        if i%3: G.add_edges_from(e for e in itertools.combinations(Y,2) if rng.random()<.15)
        vals=trial(G,U,Y,Z,groups)
        totals[0]+=1
        for j,v in enumerate(vals,1):totals[j]+=v
        if i%6==0:
            assert vals[0] and vals[2]
            perfect+=1
    print('seeded partitions',totals,'all-anchored cluster certificates',perfect)

if __name__=='__main__': main()

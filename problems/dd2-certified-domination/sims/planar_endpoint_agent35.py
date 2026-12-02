#!/usr/bin/env python3
"""Finite diagnostics for the planar, high-girth, degree-four exact endpoint reduction.
Requires Python 3, networkx, scipy. --milp additionally tests certified optima.
"""
import argparse
from functools import lru_cache
import itertools
import networkx as nx

def alpha(G):
    n = len(G)
    if n > 26:
        import numpy as np
        from scipy.optimize import milp, Bounds, LinearConstraint
        from scipy.sparse import lil_matrix
        idx = {v:i for i,v in enumerate(G)}
        M=lil_matrix((G.number_of_edges(),n))
        for i,(u,v) in enumerate(G.edges()): M[i,idx[u]]=M[i,idx[v]]=1
        R=milp(-np.ones(n),integrality=np.ones(n),bounds=Bounds(0,1),constraints=LinearConstraint(M.tocsr(),-np.inf,1),options={"mip_rel_gap":0})
        assert R.success and abs(R.fun-round(R.fun))<1e-5
        X={v for v in G if R.x[idx[v]]>0.5}
        assert len(X)==round(-R.fun) and not any(u in X and v in X for u,v in G.edges())
        return len(X)
    ind = {v: i for i, v in enumerate(G)}
    masks = [sum(1 << ind[w] for w in G[v]) for v in G]
    @lru_cache(None)
    def go(S):
        if not S:
            return 0
        v = max((i for i in range(n) if S >> i & 1), key=lambda i: (S & masks[i]).bit_count())
        if not (S & masks[v]):
            return 1 + go(S ^ (1 << v))
        return max(go(S ^ (1 << v)), 1 + go(S & ~(masks[v] | (1 << v))))
    return go((1 << n) - 1)

def add_path(G, u, v, length):
    assert length >= 2
    for _ in range(length-1):
        w = len(G)
        G.add_edge(u, w)
        u = w
    G.add_edge(u, v)

def odd_subdivision(P, h):
    Q = nx.convert_node_labels_to_integers(P)
    for u, v in list(Q.edges()):
        if h:
            Q.remove_edge(u, v)
            add_path(Q, u, v, 2*h+1)
    return Q, h*P.number_of_edges()

def split_degrees(P):
    ok, emb = nx.check_planarity(P)
    assert ok
    Q = nx.Graph()
    port = {}
    shift = 0
    for v in P:
        nbr = list(emb.neighbors_cw_order(v))
        d = len(nbr)
        path = list(range(len(Q), len(Q)+max(1,2*d-1)))
        Q.add_nodes_from(path)
        Q.add_edges_from(zip(path, path[1:]))
        for i, w in enumerate(nbr):
            port[v,w] = path[2*i]
        shift += max(0,d-1)
    Q.add_edges_from((port[v,w], port[w,v]) for v,w in P.edges())
    return Q, shift

def complete_degrees(P):
    J = nx.convert_node_labels_to_integers(P)
    leaves = []
    for v in list(J):
        for _ in range(3-J.degree(v)):
            w = len(J)
            J.add_edge(v, w)
            leaves.append(w)
    return J, leaves

def pad(sign, g):
    if sign == -1:
        return nx.star_graph(3), (1, 2)
    ell = max(3, g)
    if ell % 2 == 0:
        ell += 1
    G = nx.disjoint_union(nx.cycle_graph(ell), nx.cycle_graph(ell))
    length = max(2, g)
    add_path(G, 0, ell, length)
    add_path(G, 1, ell+1, length)
    ports = (len(G),len(G)+1)
    G.add_edge(2, ports[0]); G.add_edge(ell+2,ports[1])
    for off in (0,ell):
        for i in range(3,ell,2):
            add_path(G, off+i, off+i+1,length)
    return G, ports

def endpoint_core(P,k,g):
    assert nx.is_connected(P) and 1 <= k <= len(P)
    P, d = split_degrees(P)
    k += d
    P, d = odd_subdivision(P, max(1, (g+1)//2))
    k += d
    J, leaves = complete_degrees(P)
    assert leaves
    old_delta = J.number_of_edges()-len(J)
    shift = k-old_delta
    port = leaves[0]
    for _ in range(abs(shift)):
        Q, (u,v) = pad(1 if shift>0 else -1, g)
        old_n = len(J)
        J = nx.disjoint_union(J,Q)
        J.add_edge(port,old_n+u)
        port = old_n+v
    return J,k,len(P)

def corona_subdivision(J):
    Q = nx.convert_node_labels_to_integers(J)
    for v in list(Q):
        Q.add_edge(v,len(Q))
    r = len(Q)
    for u,v in list(Q.edges()):
        Q.remove_edge(u,v)
        add_path(Q,u,v,2)
    assert r == 2*len(J)
    return Q,r

def induced_cubic(J):
    return J.subgraph(v for v in J if J.degree(v)==3)

def girth_at_least(G,g):
    if g <= 3: return True
    for u,v in list(G.edges()):
        G.remove_edge(u,v)
        dist = nx.single_source_shortest_path_length(G,u,cutoff=g-2)
        G.add_edge(u,v)
        if v in dist: return False
    return True

def main():
    p=argparse.ArgumentParser(); p.add_argument('--milp',action='store_true'); a=p.parse_args()
    count=0; milp_count=0; yes=0; no=0
    for sign,g in itertools.product((-1,1),(3,4,5,8,11)):
        Q,ports=pad(sign,g)
        assert nx.check_planarity(Q)[0] and nx.is_connected(Q) and max(dict(Q.degree()).values()) <= 3
        assert all(Q.degree(v)==1 for v in ports)
        assert girth_at_least(Q,g)
        assert Q.number_of_edges()-len(Q)+1-alpha(induced_cubic(Q))==sign
    for Q in nx.graph_atlas_g():
        if not (2 <= len(Q)<=4) or not nx.is_connected(Q) or not nx.check_planarity(Q)[0]:continue
        base = alpha(Q)
        P,d = split_degrees(Q)
        assert nx.check_planarity(P)[0] and max(dict(P.degree()).values())<=3
        assert alpha(P)==base+d
        for k in range(1,len(Q)+1):
            J,_,_ = endpoint_core(Q,k,3 if count%2 else 5)
            H = induced_cubic(J)
            A = sum(alpha(H.subgraph(C)) for C in nx.connected_components(H))
            D = J.number_of_edges()-len(J)
            assert D-A == k-base and D>=0
            assert nx.is_connected(J) and nx.check_planarity(J)[0] and max(dict(J.degree()).values())<=3
            assert girth_at_least(J,3 if count%2 else 5)
            G,a0=corona_subdivision(J)
            assert nx.is_bipartite(G) and max(dict(G.degree()).values())<=4
            assert a0 <= len(G)-a0
            assert (len(G)-a0-A==a0)==(base==k)
            yes += base==k; no += base!=k
            count+=1
    if a.milp:
        import pathlib, sys
        sys.path.insert(0,str(pathlib.Path(__file__).resolve().parents[2]/"certified-domination-critical"/"sims"))
        from extremal_stable_gap_agent35 import optimum
        for J in [nx.path_graph(3), nx.cycle_graph(4), nx.star_graph(3), nx.complete_graph(4), pad(1,3)[0]]:
            G,a0=corona_subdivision(J)
            A=alpha(induced_cubic(J))
            assert optimum(G)==len(G)-a0-A
            milp_count+=1
    print('PASS padding, split path, endpoint reduction:',count,'instances,',yes,'yes,',no,'no; MILP:',milp_count)

if __name__=='__main__': main()

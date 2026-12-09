#!/usr/bin/env python3
"""Diagnostics for exact-cap edge-root exclusion and sim-width growth.
Python 3 + NetworkX; seed 5820261206. No diagnostic is a proof premise.
"""
from itertools import combinations
from random import Random
import networkx as nx

rng = Random(5820261206)

def multidegree_instances(H):
    edges = list(H.edges())
    deg = dict(H.degree())
    def rec(i, mult):
        if i == len(edges):
            yield dict(mult), dict(deg)
            return
        u,v = edges[i]
        for extra in range(1+min(3-deg[u],3-deg[v])):
            deg[u] += extra; deg[v] += extra
            mult[tuple(sorted((u,v)))] = 1+extra
            yield from rec(i+1,mult)
            deg[u] -= extra; deg[v] -= extra
        mult.pop(tuple(sorted((u,v))),None)
    yield from rec(0,{})

def layers(H,R):
    d=nx.multi_source_dijkstra_path_length(H,R)
    L={}
    for v,z in d.items():
        L.setdefault(z,[]).append(v)
    return L

def pure_horizontal_cycles(H, mult, deg, R):
    ans=[]
    for z,vs in layers(H,R).items():
        if z == 0: continue
        for C in nx.connected_components(H.subgraph(vs)):
            if len(C)<2: continue
            if all(deg[x] == 3 and
                   sum(mult[tuple(sorted((x,y)))] for y in H[x] if y in C)==2
                   for x in C):
                ans.append((z,C))
    return ans

def all_induced_matchings(H):
    edges=list(H.edges())
    def rec(i,U,chosen):
        yield tuple(chosen)
        for j in range(i,len(edges)):
            u,v=edges[j]
            if u in U or v in U or any(x in H[u] or x in H[v] for x in U):
                continue
            yield from rec(j+1,U|{u,v},chosen+[edges[j]])
    return list(rec(0,set(),[]))

def check_rank_three(H):
    if max(dict(H.degree()).values())>3: return 0,0
    roots=[{v} for v in H]+[set(e) for e in H.edges()]
    matchings=all_induced_matchings(H)
    total=survive=0
    for mult,deg in multidegree_instances(H):
        total+=1
        if not all(pure_horizontal_cycles(H,mult,deg,R) for R in roots):
            continue
        survive+=1
        assert any(len(M)>=2 and all(deg[u]==deg[v]==3 and
                   H.degree(u)>=2 and H.degree(v)>=2 for u,v in M)
                   for M in matchings)
    return total,survive

def random_leaf_tree(vertices):
    """Subcubic tree with leaves labeled by graph vertices (internal IDs <0)."""
    T=nx.Graph()
    v=list(vertices); rng.shuffle(v)
    T.add_edge(v[0],v[1])
    for i,x in enumerate(v[2:],1):
        a,b=rng.choice(list(T.edges()))
        z=-i
        T.remove_edge(a,b)
        T.add_edges_from([(a,z),(z,b),(z,x)])
    return T

def centroid_parts(T,weights):
    W=sum(weights.values())
    if W==0 or max(weights.values())*2>=W: return None
    for c in T:
        if c>=0: continue
        U=T.copy(); U.remove_node(c)
        parts=[{x for x in C if x in weights} for C in nx.connected_components(U)]
        if all(2*sum(weights[x] for x in P)<=W for P in parts):
            return parts
    raise AssertionError("weighted centroid absent")

def check_cut(H):
    if len(H)<3: return 0
    Mlist=all_induced_matchings(H)
    T=random_leaf_tree(H)
    # Include zeros while avoiding a heavy leaf.
    weights={x:rng.randrange(0,10) for x in H}
    parts=centroid_parts(T,weights)
    if parts is None: return 0
    part={x:i for i,P in enumerate(parts) for x in P}
    widths=[]
    for i,P in enumerate(parts):
        widths.append(max(len(M) for M in Mlist
                          if all((u in P)!=(v in P) for u,v in M)))
    s=max(widths)
    # Any global induced matching selected across these branches must
    # consume two of their separate cut charges.
    for M in Mlist:
        if all(part[u]!=part[v] for u,v in M):
            assert 2*len(M)<=sum(widths)<=3*s
    # Simulate nested arbitrary connected induced sets after closed
    # edge-neighborhood deletion. Exact high children obey this deletion.
    V=set(H); chosen=[]
    while V:
        opts=[(u,v) for u,v in H.subgraph(V).edges() if part[u]!=part[v]]
        if not opts: break
        u,v=rng.choice(opts); chosen.append((u,v))
        V-=({u,v}|set(H[u])|set(H[v]))
        if V:
            V=set(rng.choice(list(nx.connected_components(H.subgraph(V)))))
    assert len(chosen)<=3*s//2
    assert any(set(map(frozenset,M))==set(map(frozenset,chosen)) for M in Mlist)
    if V:
        assert len({part[x] for x in V})==1
        assert 2*sum(weights[x] for x in V)<=sum(weights.values())
    return 1

def girth(H):
    # For each edge, the shortest path between its endpoints after
    # deletion plus one is the shortest cycle containing it.
    g=float("inf")
    for u,v in list(H.edges()):
        H.remove_edge(u,v)
        if nx.has_path(H,u,v):
            g=min(g,nx.shortest_path_length(H,u,v)+1)
        H.add_edge(u,v)
    return g

def check_metric(H):
    D=nx.diameter(H); g=girth(H)
    if g<2*D: return 0
    c=0
    for u,v in H.edges():
        L=layers(H,{u,v})
        for d,S in L.items():
            if d==0: continue
            if d<D:
                assert nx.is_bipartite(H.subgraph(S))
                if g>2*D: assert H.subgraph(S).number_of_edges()==0
            else:
                assert d==D
                prev=set(L[d-1])
                assert all(len(set(H[x])&prev)>=2 for x in S)
            c+=1
    return c

def main():
    graphs=[H for H in nx.graph_atlas_g() if len(H)>=2 and nx.is_connected(H)]
    total=survive=cuts=metric=0
    for H in graphs:
        t,s=check_rank_three(H)
        total+=t;survive+=s
        for _ in range(4): cuts+=check_cut(H)
        metric+=check_metric(H)
    print(f"PASS {len(graphs)} connected atlas supports; {total} degree-three "
          f"multigraphs, {survive} all-root pure-cycle survivors; "
          f"{cuts} weighted three-cut checks; {metric} high-girth edge spheres.")

if __name__=="__main__":
    main()

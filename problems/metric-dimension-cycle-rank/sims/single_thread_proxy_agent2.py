#!/usr/bin/env python3
"""Exact graph-atlas regression of the single-thread proxy theorem.
Dependency: networkx. Exhaustive only within the stated atlas and lengths.
The relative-transversal search enumerates all perfect matchings/orientations
on the selected free graph; it is a check, not the universal existence proof.
"""
import argparse
import itertools as it
import networkx as nx

def matching_reserve(H, u, v):
    """H is the branch graph with the special (possibly parallel) edge removed."""
    n = len(H)
    E = list(H.edges()) + [(u,v)]
    special = len(E)-1
    inc = {x: [] for x in H}
    for i,(a,b) in enumerate(E):
        inc[a].append(i); inc[b].append(i)
    X = nx.MultiGraph(); ports = {}; vertex = {}
    for x, es in inc.items():
        d = len(es); assert d >= 3
        path = [(x,i) for i in range(d-2)]
        X.add_nodes_from(path)
        X.add_edges_from((a,b,{'kind':'internal','origin':x}) for a,b in zip(path,path[1:]))
        vertex.update({p:x for p in path})
        for j,e in enumerate(es):
            ports[x,e] = path[min(max(j-1,0),d-3)]
    for i,(a,b) in enumerate(E):
        X.add_edge(ports[a,i],ports[b,i],kind='external',origin=i)
    assert all(d==3 for _,d in X.degree())
    p,q = ports[u,special],ports[v,special]
    Y=nx.Graph(X); Y.remove_nodes_from([p,q])
    M=nx.max_weight_matching(Y,maxcardinality=True)
    assert 2*len(M)==len(Y)
    M=list(M)+[(p,q)]
    bad=set(); K=nx.MultiGraph(); K.add_nodes_from(H); I=0
    for a,b in M:
        data = X[a][b]
        if {a,b}=={p,q}:
            edge=next(e for e in data.values() if e['kind']=='external' and e['origin']==special)
        else:
            edge=next(iter(data.values()))
        if edge['kind']=='internal':
            I+=1;bad.add(edge['origin'])
        else:
            j=edge['origin'];K.add_edge(*E[j],origin=j)
    assert K.number_of_edges()+I==len(E)-n
    for x in H:
        if x not in bad: assert K.degree(x)==len(inc[x])-2
    free=set(); pairs=[]
    for C in nx.connected_components(K):
        if u in C or v in C or K.subgraph(C).number_of_edges()!=len(C)-1: continue
        for a,b in K.subgraph(C).edges():
            if a not in bad and b not in bad:
                free.update((a,b));pairs.append((a,b));break
    c=len(E)-n+1
    assert len(pairs)>=n-c
    A=set(H)-free
    assert {u,v}<=A
    for x in free:
        assert len(set(H[x])&free)<=3
    for i,(a,b) in enumerate(pairs):
        for x in (a,b):
            if len(set(H[x])&free)!=3:continue
            for (p,q) in pairs[i+1:]:
                for y in (p,q):
                    if len(set(H[y])&free)==3:
                        assert not ((set(H[x])&A)&(set(H[y])&A))
    return A,free,pairs,c


def perfect_matchings(C,free):
    if not free:
        yield [];return
    x=min(free)
    for y in C[x]:
        if y in free:
            for m in perfect_matchings(C,free-{x,y}): yield [(x,y)]+m


def norm_code(D,x,R):
    v=[D[x][r] for r in R];return tuple(t-v[0] for t in v)


def supported(D,x,R):
    return any(D[x][r]+D[x][s]<=D[r][s]+1 for r,s in it.combinations(R,2))


def exercise(H,u,v,L,reserve):
    A,B,pairs,c=reserve
    G=H.copy();path=[u]+list(range(len(H),len(H)+L-1))+[v]
    nx.add_path(G,path);assert nx.is_biconnected(G)
    D=dict(nx.all_pairs_shortest_path_length(G));d=nx.shortest_path_length(H,u,v)
    for M in it.chain([pairs],perfect_matchings(H,B)):
        for choices in it.product(*M):
            R=sorted(A|set(choices))
            if len({norm_code(D,x,R) for x in H})==len(H):break
        else:continue
        break
    else:raise AssertionError(('relative theorem',H.edges(),u,v,L))
    assert len(R)<=c
    assert all(x in R or any(D[x][r]==1 for r in R if r in B) for x in H)
    if L<=d+1:
        S=R
    else:
        a=(L-d)//2
        w,z=path[a],path[L-a]
        assert w!=z
        S=sorted((set(R)-{u,v})|{w,z})
        for x in H:
            assert D[w][x]==a+D[u][x]
            assert D[z][x]==a+D[v][x]
    assert len(S)==len(R)
    assert len({norm_code(D,x,S) for x in G})==len(G),(H.edges(),u,v,L,R,S)
    assert all(supported(D,x,S) for x in G),(H.edges(),u,v,L,S)
    return L<=d+1


def main(max_order):
    count=short=long=parallel=0
    for H0 in nx.graph_atlas_g():
        if not (4<=len(H0)<=max_order) or not nx.is_connected(H0):continue
        H=nx.convert_node_labels_to_integers(H0)
        for u,v in it.combinations(H,2):
            if any(H.degree(x)+(x in (u,v))<3 for x in H):continue
            K=H.copy();K.add_edge(u,v)
            if not nx.is_biconnected(K):continue
            reserve=matching_reserve(H,u,v)
            d=nx.shortest_path_length(H,u,v)
            for L in sorted({2,3,d,d+1,d+2,d+3,2*d+5}-{0,1}):
                s=exercise(H,u,v,L,reserve)
                count+=1;short+=s;long+=not s;parallel+=H.has_edge(u,v)
    print(f'PASS {count} atlas thread instances: {short} short/slack-one, {long} proxy, {parallel} parallel-edge cases')

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--max-order',type=int,default=7)
    main(p.parse_args().max_order)

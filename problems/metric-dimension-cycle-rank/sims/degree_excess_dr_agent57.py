#!/usr/bin/env python3
"""Regression for cubic expansion + relative matching-transversal DRS.

Every tested graph is unweighted, simple, 2-connected, min degree >=3.
Expansion matching is obtained by NetworkX; graph theoretic proof is in prose.
The relative transversal algorithm implements the local exchanges, not a
brute-force search for a resolving set.
"""
import argparse
from collections import Counter
from itertools import product
import random
import networkx as nx


def distances(G):
    return dict(nx.all_pairs_shortest_path_length(G))


def bad_pairs(d, D):
    groups = {}
    for u in d:
        v = tuple(d[u][r] for r in sorted(D))
        low = min(v)
        groups.setdefault(tuple(x-low for x in v), []).append(u)
    return {frozenset((u,v)) for group in groups.values()
            for i,u in enumerate(group) for v in group[i+1:]}


def collisions(G,D):
    groups = {}
    for u in G:
        if u not in D:
            groups.setdefault(frozenset(G[u])&D, []).append(u)
    return [(u,v) for group in groups.values()
            for i,u in enumerate(group) for v in group[i+1:]]


def mate_dict(edges):
    return {u:v for a,b in edges for u,v in [(a,b),(b,a)]}


def validate(B,A,M,D):
    assert A <= D and set(M)==set(B)
    assert all(M[M[u]]==u and M[u] in B[u] and (u in D)!=(M[u] in D) for u in B)


def expansion_pairs(G, rng):
    """Split each degree-d vertex into a path of d-2 cubic vertices.
    Count external matching edges K, internal matches I, and good vertices.
    Pick a good-good K-edge in each eligible tree component."""
    X = nx.Graph()
    port = {}
    for u in G:
        ns = list(G[u]); rng.shuffle(ns)
        d=len(ns); k=d-2
        X.add_nodes_from((u,i) for i in range(k))
        X.add_edges_from(((u,i),(u,i+1)) for i in range(k-1))
        # for d=3 all 3 ports at one vertex; otherwise two at each end
        ids=[0,0]+list(range(1,k-1))+[k-1,k-1] if k>1 else [0]*3
        assert len(ids)==d
        for v,i in zip(ns,ids): port[(u,v)]=(u,i)
    for u,v in G.edges: X.add_edge(port[(u,v)],port[(v,u)])
    assert all(d==3 for _,d in X.degree()) and nx.is_connected(X)
    assert not list(nx.bridges(X))
    MX=nx.max_weight_matching(X,maxcardinality=True)
    assert len(MX)*2==len(X)
    K=nx.empty_graph(list(G)); bad=set(); I=0
    for a,b in MX:
        if a[0]==b[0]:bad.add(a[0]);I+=1
        else:K.add_edge(a[0],b[0])
    assert K.number_of_edges()+I==len(X)//2
    for u in G:
        assert (u not in bad)==(K.degree(u)==G.degree(u)-2)
    chosen=[]
    for comp in nx.connected_components(K):
        C=K.subgraph(comp)
        if not nx.is_tree(C):continue
        good_edges=[e for e in C.edges if not (set(e)&bad)]
        if good_edges: chosen.append(rng.choice(good_edges))
        else: assert comp&bad
    c=G.number_of_edges()-len(G)+1
    assert len(chosen)>=len(G)-c+1
    return chosen


def relative_resolve(G, pairs, rng, stats, initial_D=None):
    M=mate_dict(pairs); B=G.subgraph(M).copy(); A=set(G)-set(B)
    assert all(B.degree(u)<=3 and G.degree(u)>=3 for u in B)
    for u in B:
        for v in B:
            if B.degree(u)==B.degree(v)==3 and v not in (u,M[u]):
                assert not ((set(G[u])&A)&(set(G[v])&A))
    D=A|{rng.choice(e) for e in pairs} if initial_D is None else set(initial_D)
    validate(B,A,M,D)
    dist=distances(G)
    if not B:
        stats['empty_free_cases']+=1
        return D
    for comp in nx.connected_components(B):
        C=B.subgraph(comp)
        if not (len(C)==4 and C.number_of_edges()==6 or
                len(C)==6 and C.number_of_edges()==9 and nx.is_bipartite(C)):
            continue
        # Connected G is not itself K4/K3,3 in this function.
        u=next(v for v in C if set(G[v])&A)
        D.difference_update(comp)
        if len(C)==4:
            v=next(v for v in C if v not in (u,M[u]))
            D.update(comp-{u,v})
        else:
            L,R=nx.bipartite.sets(C)
            if u not in L:L,R=R,L
            v=next(v for v in L if v!=u)
            x=next(x for x in L if x not in (u,v))
            w=M[x]
            D.update(comp-{u,v,w})
        stats['relative_exception_components']+=1
    validate(B,A,M,D)
    def potential(T):
        return len(collisions(G,T)),sum((u in T)!=(v in T) for u,v in B.edges)
    while collisions(G,D):
        u,v=collisions(G,D)[0];a,b=M[u],M[v];old=potential(D)
        assert a!=b and a in B[v] and b in B[u]
        for mark,ins in product((a,b),(u,v)):
            T=(D-{mark})|{ins};N=dict(M)
            other_m=b if mark==a else a;other_u=v if ins==u else u
            N.update({mark:ins,ins:mark,other_m:other_u,other_u:other_m})
            validate(B,A,N,T)
            if potential(T)<old:
                M,D=N,T;stats['locate_steps']+=1;break
        else:raise AssertionError(('locate stuck',list(G.edges),pairs,D,(u,v)))
    while True:
        old=bad_pairs(dist,D)
        if not old:break
        x,y=sorted(next(iter(old)),key=lambda u:u not in D)
        assert x in B and y in B and x in D and y not in D and M[y]==x
        assert all(dist[r][y]==dist[r][x]+1 for r in D)
        assert not(set(G[y])&A) and B.degree(y)==3
        z,q=sorted(set(B[y])-{x});p,w=M[z],M[q]
        assert set(B[x])=={y,p,w}
        if set(G[q])==set(G[x]):z,q,p,w=q,z,w,p
        if set(G[z])!=set(G[x]):
            N=dict(M);T=(D-{x})|{y};stats['single_swaps']+=1
        else:
            assert not(set(G[x])&A) and not(set(G[z])&A)
            assert set(B[w])=={x,z,q}
            assert len({x,y,z,p,q,w})==6 and not B.has_edge(p,q)
            N=dict(M)
            if set(G[w])&A:
                T=(D-{w})|{y};N.update({x:w,w:x,p:z,z:p,y:q,q:y})
                stats['fixed_port_swaps']+=1
            else:
                T=(D-{p})|{q};N.update({x:p,p:x,w:z,z:w,q:y,y:q})
                stats['two_port_swaps']+=1
        validate(B,A,N,T)
        new=bad_pairs(dist,T)
        assert new<old, ('shadow stuck',list(G.edges),pairs,D,(x,y),T,old,new)
        # A recovered pair has the same offset, so ordinary resolution persists.
        order=sorted(T);codes=[tuple(dist[u][r] for r in order) for u in G]
        assert len(set(codes))==len(G)
        M,D=N,T
    stats['starts']+=1
    return D


def run(G,rng,stats):
    if len(G)==4 or len(G)==6 and G.number_of_edges()==9 and nx.is_bipartite(G):
        return
    stats['instances']+=1
    pairs=expansion_pairs(G,rng)
    D=relative_resolve(G,pairs,rng,stats)
    c=G.number_of_edges()-len(G)+1
    assert len(D)<=c-1
    assert not bad_pairs(distances(G),D)


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--random',type=int,default=2000)
    args=ap.parse_args();rng=random.Random(572024);stats=Counter()
    atlas=[G for G in nx.graph_atlas_g() if len(G)>=4 and
           min(dict(G.degree()).values())>=3 and nx.is_biconnected(G)]
    for G in atlas:
        for _ in range(10):run(G,rng,stats)
    print('atlas graphs',len(atlas),'stats',dict(stats),flush=True)
    # Explicit graph exercising the one-sided fixed-port shadow exchange.
    x,z,y,w,p,q,r,t,a=range(9)
    G=nx.Graph([(x,y),(x,w),(z,y),(z,w),(p,x),(p,z),(q,y),(q,w),
                (p,r),(q,t),(r,t),(a,w),(a,r),(a,t)])
    pairs=[(x,y),(z,p),(q,w),(r,t)]
    D={x,p,w,r,a}
    assert frozenset((x,y)) in bad_pairs(distances(G),D)
    relative_resolve(G,pairs,rng,stats,D)
    assert stats['fixed_port_swaps']>0
    print('targeted fixed-port case passed',dict(stats),flush=True)
    # Free exceptional components with a fixed neighbor.
    for C,pairs in [(nx.complete_graph(4),[(0,1),(2,3)]),
                    (nx.complete_bipartite_graph(3,3),[(0,3),(1,4),(2,5)])]:
        C.add_edge(0,len(C))
        T=relative_resolve(C,pairs,rng,stats)
        assert not bad_pairs(distances(C),T)
    for i in range(args.random):
        n=rng.randrange(8,66)
        if n%2:n+=1
        G=nx.random_regular_graph(3,n,seed=rng.randrange(2**32))
        # add random edges; retain sparse mixed 3/4+ degree instances
        for _ in range(rng.randrange(n//2+1)):
            u,v=rng.sample(list(G),2);G.add_edge(u,v)
        if nx.is_biconnected(G):run(G,rng,stats)
    # Unbalanced bipartite K_{3,k} has no spanning 2-factor; expansion still works.
    for k in range(4,16):
        for _ in range(10):run(nx.complete_bipartite_graph(3,k),rng,stats)
    print(dict(sorted(stats.items())),flush=True)

if __name__=='__main__':main()

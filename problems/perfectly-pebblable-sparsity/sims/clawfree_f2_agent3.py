#!/usr/bin/env python3
"""Check claw-free F2 reductions and terminal clique partitions.

Python 3 + NetworkX. Structural recursion is polynomial. The independent
exact support check is exponential and restricted to small original graphs.
"""
import argparse
import collections
import itertools
import random
import networkx as nx


def clawfree(G):
    return all(any(G.has_edge(a, b) for a, b in itertools.combinations(T, 2))
               for v in G for T in itertools.combinations(G[v], 3))


def potential(G):
    return 5*len(G)-G.number_of_edges()  # 3 times target


def score(G, S):
    return len(S)+2*nx.number_connected_components(G.subgraph(S))


def exact(G):
    H=nx.convert_node_labels_to_integers(G, label_attribute='original')
    n=len(H)
    adj=[sum(1<<j for j in H[i]) for i in range(n)]
    val=0; best=0
    for mask in range(1<<n):
        U=mask; c=0
        while U:
            c+=1; front=U & -U; U ^= front
            while front:
                x=front & -front; front ^= x
                N=adj[x.bit_length()-1] & U
                front |= N; U ^= N
        z=mask.bit_count()+2*c
        if z>val: val=z; best=mask
    return val,{H.nodes[i]['original'] for i in range(n) if best>>i&1}


def terminal(G,stats):
    # Preconditions: connected, min degree>=2, max degree<=4,
    # no complete-delete reduction remains, and claw-free.
    typ={}
    for v in G:
        N=G.subgraph(G[v]); d=len(N); e=N.number_of_edges()
        seq=sorted(dict(N.degree()).values())
        if d==2 and e==0: typ[v]='two'
        elif d==3 and e==1: typ[v]='three'
        elif d==4 and seq==[1,1,1,1]: typ[v]='matching'
        elif d==4 and seq==[1,1,2,2]: typ[v]='path'
        elif d==4 and seq==[0,2,2,2]: typ[v]='clique'
        else: raise AssertionError((v,d,e,seq))
    M=nx.Graph(); M.add_nodes_from(G)
    M.add_edges_from((u,v) for u,v in G.edges if len(set(G[u])&set(G[v]))==2)
    cliques=[]; excluded=set(); used=set()
    for C in nx.connected_components(M):
        C=set(C)
        if len(C)==1:
            assert typ[next(iter(C))] not in {'path','clique'}
            continue
        K=M.subgraph(C)
        if all(typ[v]=='clique' for v in C):
            assert len(C)==4 and K.number_of_edges()==6
            cliques.append(C)
            excluded.update(frozenset(T) for T in itertools.combinations(C,3))
            continue
        assert all(typ[v]=='path' for v in C)
        assert all(d==2 for _,d in K.degree())
        if len(C)==3:
            excluded.add(frozenset(C)); stats['central_triangles']+=1
            for u,v in K.edges:
                outside=(set(G[u])&set(G[v]))-C
                assert len(outside)==1
                assert typ[next(iter(outside))] in {'three','matching'}
            continue
        assert len(C)>=7 and C==set(G)
        for v in C:
            dist=nx.single_source_shortest_path_length(K,v,cutoff=2)
            assert set(G[v])==set(dist)-{v}
        stats['cycle_squares']+=1
        return None
    # Include every triangle other than a central M-triangle or a K4 triangle.
    for u,v,w in itertools.combinations(G,3):
        if all(G.has_edge(a,b) for a,b in [(u,v),(v,w),(w,u)]):
            T=frozenset((u,v,w))
            if T not in excluded: cliques.append(set(T))
    for C in cliques:
        for u,v in itertools.combinations(C,2):
            E=frozenset((u,v)); assert E not in used
            used.add(E)
    for u,v in G.edges:
        E=frozenset((u,v))
        if E not in used:
            cliques.append({u,v}); used.add(E)
    memberships={v:[] for v in G}
    for i,C in enumerate(cliques):
        for v in C: memberships[v].append(i)
    root=nx.Graph(); root.add_nodes_from(range(len(cliques)))
    label={}; k=len(cliques)
    for v,L in memberships.items():
        assert 1<=len(L)<=2
        if len(L)==1: L=L+[k]; k+=1
        a,b=L; assert not root.has_edge(a,b)
        root.add_edge(a,b); label[v]=frozenset(L)
    # Check every adjacency under the actual constructed line-root map.
    assert root.number_of_edges()==len(G)
    assert all(G.has_edge(u,v)==bool(label[u]&label[v])
               for u,v in itertools.combinations(G,2))
    stats['line_terminals']+=1
    return root


def structural(G,stats,exact_cutoff=15):
    assert clawfree(G)
    stats['calls']+=1
    if not G: return
    if not nx.is_connected(G):
        for C in nx.connected_components(G): structural(G.subgraph(C).copy(),stats,exact_cutoff)
        return
    H=None; lift=None; gain=0
    if len(G)<=2:
        stats['tiny']+=1; assert 3*(len(G)+2)>=potential(G); return
    v=max(G,key=G.degree)
    if G.degree(v)>=5:
        H=G.copy(); H.remove_node(v); lift=lambda S:S; stats['high']+=1
    else:
        v=min(G,key=G.degree)
        if G.degree(v)==1:
            u=next(iter(G[v])); H=G.copy(); H.remove_nodes_from([v,u])
            lift=lambda S:S|{v}; gain=3; stats['leaf']+=1
        else:
            for v in G:
                N=set(G[v]); missing=[(a,b) for a,b in itertools.combinations(N,2) if not G.has_edge(a,b)]
                if len(N)-len(missing)>=2:
                    H=G.copy(); H.remove_node(v); H.add_edges_from(missing)
                    lift=lambda S:S|{v}; gain=1; stats['complete_delete']+=1
                    break
    if H is not None:
        assert potential(G)-potential(H)<=3*gain
        assert clawfree(H)
        if len(G)<=exact_cutoff:
            _,S=exact(H); assert score(G,lift(S))>=score(H,S)+gain
            stats['exact_lifts']+=1
        structural(H,stats,exact_cutoff)
    else:
        terminal(G,stats)


def cycle_square(k):
    return nx.power(nx.cycle_graph(k),2)


def main():
    p=argparse.ArgumentParser(); p.add_argument('--random',type=int,default=200); a=p.parse_args()
    R=random.Random(27463); stats=collections.Counter(); graphs=[]
    for G in nx.graph_atlas_g():
        if clawfree(G): graphs.append(G); stats['atlas']+=1
    for k in range(5,32): graphs.append(cycle_square(k)); stats['square']+=1
    for i in range(a.random):
        n=8+i%17
        H=nx.gnp_random_graph(n,0.10+0.03*(i%9),seed=R.randrange(1<<32))
        G=nx.convert_node_labels_to_integers(nx.line_graph(H))
        # Completing an arbitrary neighborhood preserves claw-freeness.
        for _ in range(i%4):
            if G:
                v=R.choice(list(G)); G.add_edges_from(itertools.combinations(G[v],2))
        if G and i%3==0: G.remove_nodes_from(R.sample(list(G),len(G)//3))
        graphs.append(G); stats['generated']+=1
    for G in graphs:
        assert clawfree(G)
        if len(G)<=15:
            z,_=exact(G); assert 3*z>=potential(G); stats['exact_originals']+=1
        structural(G,stats)
    print('PASS',dict(stats))

if __name__=='__main__': main()

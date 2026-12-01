#!/usr/bin/env python3
"""Deterministic finite checks of the structural lemmas (not the MSO solver).
Requires networkx.  Python 3.10+.
"""
import itertools as it
import random
import networkx as nx


def components(G, deleted):
    return [set(C) for C in nx.connected_components(G.subgraph(set(G) - set(deleted)))]


def check_leaf(G):
    """Exhaustive vertex deletions; require every three-edge cut trivial."""
    assert nx.edge_connectivity(G) == 3
    for z in G:
        T = set(G[z]); B = G.copy(); B.remove_node(z)
        forbidden = {frozenset(B[t]) for t in T}
        x, y = next(pair for pair in it.combinations(sorted(set(B)-T), 2)
                    if frozenset(pair) not in forbidden)
        W = T | {x, y}
        for h in range(3):
            for H in it.combinations(B, h):
                cs = components(B, H)
                if len(cs) > 1:
                    assert h == 2 and not (set(H) & T) and len(cs) == 2
                    C = next(c for c in cs if len(c & T) == 1)
                    assert len(C) == 1 and set(H) == set(B[next(iter(C))])
                assert any(len(c & W) >= 3 and len(c & T) >= 3-h for c in cs)
    return len(G) * sum(len(list(it.combinations(range(len(G)-1), h))) for h in range(3))


def edge_cut_list(G, sizes=(3, 4)):
    """All connected-side cheap cuts, via exhaustive unit-edge deletions.
    Edges of weight >=5 cannot cross. Requires global edge connectivity >=3.
    """
    vs = sorted(G); ix = {v:i for i,v in enumerate(vs)}; n = len(vs)
    adj = [0]*n; unit = []
    for u,v,d in G.edges(data=True):
        a,b = ix[u],ix[v]; adj[a] |= 1<<b; adj[b] |= 1<<a
        if d.get('weight',1) == 1: unit.append((a,b))
    allmask = (1<<n)-1; found = set()
    for k in sizes:
        for deleted in it.combinations(unit, k):
            a = adj.copy()
            for u,v in deleted:
                a[u] ^= 1<<v; a[v] ^= 1<<u
            reached = 1; todo = 1
            while todo:
                b = todo & -todo; todo ^= b; u = b.bit_length()-1
                new = a[u] & ~reached; reached |= new; todo |= new
            if reached != allmask:
                found.add(frozenset(vs[i] for i in range(n) if (reached>>i)&1))
    return found


def trivial_min(G):
    return nx.edge_connectivity(G)==3 and all(min(len(S),len(G)-len(S))==1 for S in edge_cut_list(G,(3,)))


def expand(G, types):
    """Replace each vertex by singleton, triangle, K2,3 or heavy triangle."""
    H=nx.Graph(); blocks={}; port={}
    for v in G:
        kind=types[v]; ns=sorted(G[v])
        V=[(v,i) for i in range(1 if kind==0 else (5 if kind==2 else 3))]
        blocks[v]=set(V); H.add_nodes_from(V)
        if kind==0:
            for u in ns: port[v,u]=V[0]
        else:
            for u,w in zip(ns,V):port[v,u]=w
            es=it.combinations(V,2) if kind in (1,3) else it.product(V[:3],V[3:])
            H.add_edges_from((u,w,{'weight':5 if kind==3 else 1}) for u,w in es)
    for u,v in G.edges():H.add_edge(port[u,v],port[v,u],weight=1)
    return H, blocks, port


def check_local(P, H, blocks):
    cuts=edge_cut_list(H); local=0; split_count=0; V=set(H)
    for S0 in cuts:
        S=set(S0); A={v for v,B in blocks.items() if B<=S}; D={v for v,B in blocks.items() if not (B&S)}
        M=set(P)-A-D
        if not M:continue
        split_count+=1; assert len(M)<=2
        for U in (S,V-S):
            supp={v for v,B in blocks.items() if B&U}
            if len(supp)==1 or (len(supp)==2 and P.has_edge(*supp)):
                local+=1;break
        else: raise AssertionError((S,A,D,M))
    return len(cuts), split_count, local


def check_transport(P, types, z):
    """Profile transfer through intact substituted blocks, with all deletions."""
    assert types[z]==0 and 3 not in types.values()
    H,blocks,ports=expand(P,types); Z=(z,0);H.remove_node(Z);T={ports[v,z] for v in P[z]}
    B=P.copy();B.remove_node(z);T0=set(P[z]);forbidden={frozenset(B[t]) for t in T0}
    x,y=next(pair for pair in it.combinations(sorted(set(B)-T0),2) if frozenset(pair) not in forbidden)
    W={ports[v,z] if v in T0 else min(blocks[v]) for v in T0|{x,y}}
    assert len(W)==5
    checks=0
    for h in range(3):
        for D in it.combinations(H,h):
            assert any(len(c&W)>=3 and len(c&T)>=3-h for c in components(H,D));checks+=1
    return checks


def main():
    rng=random.Random(916)
    bases=[nx.cubical_graph(),nx.petersen_graph()]+[nx.circular_ladder_graph(i) for i in range(4,8)]
    for n in (8,10,12,14,16,18):
        for _ in range(10):
            G=nx.random_regular_graph(3,n,seed=rng.randrange(1<<32))
            if nx.is_connected(G) and trivial_min(G):bases.append(G)
    assert all(trivial_min(G) for G in bases)
    leaf_checks=sum(check_leaf(G) for G in bases)
    print('cyclic4 bases',len(bases),'rooted deletion checks',leaf_checks,flush=True)
    trans=0
    for P in bases[:12]:
        for _ in range(3):
            z=min(P); types={v:(rng.randrange(3) if rng.random()<0.45 else 0) for v in P};types[z]=0
            trans+=check_transport(P,types,z)
    print('transport checks',trans,flush=True)
    c=s=l=0
    for P in bases[:6]:
        for _ in range(3):
            types={v:0 for v in P}
            for v in rng.sample(list(P),3):types[v]=rng.randrange(1,4)
            H,blocks,_=expand(P,types)
            a,b,d=check_local(P,H,blocks);c+=a;s+=b;l+=d
    print('decorated graphs',18,'cheap cuts',c,'split cuts',s,'local split cuts',l,flush=True)
    assert s==l
    print('PASS')

if __name__=='__main__':main()

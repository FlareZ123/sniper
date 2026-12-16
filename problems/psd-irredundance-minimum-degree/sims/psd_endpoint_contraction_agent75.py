"""Literal endpoint-contraction regression; Python 3 + NetworkX."""
import itertools as it
from collections import Counter
import networkx as nx


def terminal(g,W):
    W=set(W)
    while True:
        killed=set()
        for C in nx.connected_components(g.subgraph(W)):
            for b in set(g)-W:
                nb=set(g[b])&C
                if len(nb)==1:
                    killed|=nb
        if not killed:
            return frozenset(W)
        W-=killed


def model(g):
    V=list(g); n=len(V)
    sub=[frozenset(V[j] for j in range(n) if m>>j&1) for m in range(1<<n)]
    cyc={A:terminal(g,A) for A in sub}
    rk={}
    for A in sorted(sub,key=len):
        if not A:
            rk[A]=0
            continue
        ranks={rk[A-{x}]+(x not in cyc[A]) for x in A}
        if len(ranks)>1:
            return None,cyc
        rk[A]=ranks.pop()
    for A in sub:
        for x,y in it.combinations(set(V)-A,2):
            if rk[A|{x}]+rk[A|{y}]<rk[A]+rk[A|{x,y}]:
                return None,cyc
    return rk,cyc


def branch(ns):
    g=nx.Graph(); g.add_node(0); start=1; active=[]
    for n in ns:
        B=[0]+list(range(start,start+n-1)); start+=n-1
        g.add_edges_from(it.combinations(B,2))
        for i in range(0,n-1,2):
            g.remove_edge(B[i],B[i+1])
        active.append(set(B)-{0,B[1]})
    for A,B in it.combinations(active,2):
        g.add_edges_from(it.product(A,B))
    return g


def components(V,rank):
    V=set(V); B=set()
    for v in sorted(V):
        if rank(B|{v})>rank(B):
            B.add(v)
    g=nx.Graph()
    g.add_nodes_from(v for v in V if rank({v})>0)
    for x in V-B:
        if x not in g:
            continue
        for b in B:
            if rank(B-{b}|{x})==len(B):
                g.add_edge(x,b)
    return [set(C) for C in nx.connected_components(g)]


def obstructions(g,rk,cyc,u,v,domain=None):
    X={u,v}
    domain=set(g) if domain is None else set(domain)
    for A,r in rk.items():
        if not X<=A<=domain or cyc[A]!=A or r!=rk[A-X]+1:
            continue
        h=g.subgraph(A).copy()
        h.remove_edge(u,v)
        if nx.has_path(h,u,v):
            yield A


def scan(g,counts):
    if len(g)<2 or not nx.is_connected(g):
        return
    rk,cyc=model(g)
    if rk is None:
        return
    counts['positive']+=1
    V=set(g); r=lambda S:rk[frozenset(S)]
    assert len(components(V,r))==1
    for u in V:
        U={x for x in V if r({u,x})==1}
        parts=components(V,lambda S:r(set(S)|{u})-1)
        # Rich-line obstruction (all connected graphs, even nonsplit contractions).
        for v in set(g[u])-U:
            J=next(J for J in parts if v in J)
            classes=[]
            for w in J:
                if not any(r({w,z})==1 for z in classes):
                    classes.append(w)
            rich=False; wide=False
            for w in classes:
                line=[z for z in classes if r({u,w,z})==2]
                common=[z for z in line if z in g[u] and z in g[v] and r({v,z})>1]
                in_line=r({u,w,v})==2
                rich|=(len(common)>=(1 if in_line else 2))
                wide|=(len(line)>=4)
            if rich or wide:
                X={u,v}
                assert any(X<=A and cyc[A]==A and r(A)==len(A)-1
                           and all(r(A-{x})==r(A) for x in A)
                           for A in obstructions(g,rk,cyc,u,v))
                counts['rich_line_directions']+=1
                counts['wide_line_directions']+=wide
        if len(parts)<2:
            continue
        counts['split_vertices']+=1
        counts['branches']+=len(parts)
        H=[J-set(g[u]) for J in parts]
        B=[J&set(g[u]) for J in parts]
        P=[]
        for i,J in enumerate(parts):
            assert r(J|U)==r(H[i])+1 and r(J|U)==r(J)
            E=J|U; local=g.subgraph(E)
            for T in rk:
                if T<=E:
                    assert terminal(local,T)==cyc[T]
                    counts['local_white_sets']+=1
            for j,K in enumerate(parts):
                if i>=j:
                    continue
                for x,y in it.product(J,K):
                    assert g.has_edge(x,y)==(x in B[i] and y in B[j])
                    counts['cross_pairs']+=1
            cp=any(T and T<=J and cyc[T]==T and nx.is_connected(g.subgraph(T))
                   and r(T|{u})==r(T)+1 and T&B[i] for T in rk)
            poly=False
            for y in B[i]:
                D=J-set(g[y])-{y}
                K=cyc[frozenset(D)]
                poly|=bool(K&B[i])
            assert cp==poly
            P.append(cp); counts['connector_tests']+=1
        assert sum(P)<=1
        if any(P):
            counts['connector_vertices']+=1
            i=P.index(True)
            assert all(len(B[j])==1 for j in range(len(parts)) if j!=i)
            assert not nx.is_biconnected(g)
            print('connector example',len(g),sorted(g.edges()),'u',u,'branch',parts[i])
        for i,J in enumerate(parts):
            for v in B[i]:
                glob=bool(next(obstructions(g,rk,cyc,u,v),None))
                loc=bool(next(obstructions(g,rk,cyc,u,v,J|U),None))
                other=any(P[j] for j in range(len(parts)) if j!=i)
                assert glob==(loc or other)
                counts['edge_decompositions']+=1
                if other and not loc:
                    counts['external_only']+=1
                if nx.is_biconnected(g):
                    assert glob==loc
                    counts['biconnected_edge_decompositions']+=1


def main():
    counts=Counter()
    for g in nx.graph_atlas_g():
        scan(g,counts)
    for m in range(4,8):
        scan(branch((4,m)),counts)
    scan(branch((4,4,4)),counts)
    print(dict(counts),'PASS')


if __name__=='__main__':
    main()

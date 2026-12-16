"""Independent exact rook rank and finite diagnostic for the irregular line-graph theorem.
Python 3; NetworkX required only for graph generation/cut tests.
No finite computation is a premise of the all-order saturation proof.
"""
from itertools import combinations, product
from math import comb
import random
import networkx as nx


def matching_rows(edges, n, k=4):
    """Integer coefficient dictionaries, enumerating each k-matching once."""
    def walk(start, used, chosen):
        if len(chosen)==k:
            row={0:1}
            for i,j in chosen:
                row={m|(1<<i):c for m,c in row.items()} | {m|(1<<j):-c for m,c in row.items()}
            yield row
            return
        for t in range(start,len(edges)):
            i,j=edges[t]; mask=(1<<i)|(1<<j)
            if not used&mask:
                yield from walk(t+1,used|mask,chosen+[(i,j)])
    yield from walk(0,0,[])


def exact_rook():
    edges=[(i,j) for i in range(9) for j in range(i+1,9) if i//3==j//3 or i%3==j%3]
    rows=list(matching_rows(edges,9))
    masks=[sum(1<<j for j in c) for c in combinations(range(9),4)]
    A=[[r.get(m,0) for m in masks] for r in rows]
    # Full matrix unit-pivot row operations. If a nonzero nonunit residual
    # remains, the characteristic-free inference fails rather than guessing.
    rank=0
    for col in range(len(masks)):
        p=next((i for i in range(rank,len(A)) if abs(A[i][col])==1),None)
        if p is None: continue
        A[rank],A[p]=A[p],A[rank]
        if A[rank][col]<0: A[rank]=[-v for v in A[rank]]
        for i in range(rank+1,len(A)):
            c=A[i][col]
            if c: A[i]=[x-c*y for x,y in zip(A[i],A[rank])]
        rank+=1
    assert len(rows)==72 and rank==38 and not any(any(r) for r in A[rank:])
    print('rook: 72 matching rows, 126 columns, 38 unit pivots and zero residual')


def cuts(H):
    V=list(H); idx={v:i for i,v in enumerate(V)}; n=len(V)
    E=[(idx[a],idx[b]) for a,b in H.edges()]
    allmask=(1<<n)-1
    for mask in range(1,1<<(n-1)):
        a=[(i,j) for i,j in E if bool(mask>>i&1)!=bool(mask>>j&1)]
        if len(a)>4: continue
        inside=any((mask>>i&1) and (mask>>j&1) for i,j in E)
        outside=any(not(mask>>i&1) and not(mask>>j&1) for i,j in E)
        if inside and outside:
            yield mask, [frozenset((V[i],V[j])) for i,j in a]


def star_diagnostic(H):
    C=list(cuts(H))
    if any(len(c)<4 for _,c in C): return None
    # At high-degree centers, all essential four-cuts containing adjacent
    # edges are cyclic (the acyclic alternative is analytically impossible).
    good_edges=0; bad_edges=0; types=set()
    for a,d in H.degree:
        if d<4: continue
        J=H.copy();J.remove_node(a)
        typ='disconnected' if not nx.is_connected(J) else 'bridge' if nx.has_bridges(J) else 'bridgeless'
        types.add(typ)
        neighbors=list(H[a]); B=nx.Graph(); B.add_nodes_from(neighbors)
        for u,v in combinations(neighbors,2):
            eu=frozenset((a,u)); ev=frozenset((a,v))
            bad=any(eu in cut and ev in cut for _,cut in C)
            if bad: bad_edges+=1
            else:
                good_edges+=1; B.add_edge(u,v)
        assert nx.is_connected(B),(H.edges(),a,B.edges())
    return good_edges,bad_edges,types


def rank_gf2(H):
    G=nx.convert_node_labels_to_integers(nx.line_graph(H)); n=len(G)
    target=comb(n,4)-comb(n,3)
    cols={sum(1<<i for i in c):j for j,c in enumerate(combinations(range(n),4))}
    edges=sorted(tuple(sorted(e)) for e in G.edges())
    basis={}
    for row in matching_rows(edges,n):
        v=sum(1<<cols[m] for m in row)
        while v:
            p=v.bit_length()-1
            if p not in basis:
                basis[p]=v
                break
            v^=basis[p]
        if len(basis)==target: break
    return len(basis), target


def targeted():
    # Include connected irregular bases with J disconnected and with a bridge.
    # The complete bipartite pieces have high internal essential connectivity.
    # Central a joins 4 vertices of each piece (same bipartition side).
    a=16; H=nx.disjoint_union(nx.complete_bipartite_graph(4,4),nx.complete_bipartite_graph(4,4))
    H.add_edges_from((a,x) for x in [0,1,2,3,8,9,10,11])
    yield H
    J=nx.disjoint_union(nx.complete_bipartite_graph(4,4),nx.complete_bipartite_graph(4,4));J.add_edge(4,12)
    J.add_edges_from((a,x) for x in [0,1,2,8,9,10]); yield J
    # A cubic-cubic edge in an irregular graph; line graph is not 5-connected.
    K=nx.complete_bipartite_graph(5,5);K.add_edges_from([(10,11),(10,5),(10,6),(11,0),(11,1)]);yield K


def main():
    exact_rook()
    rng=random.Random(434304)
    tested=0;good=bad=0;types=set();ranks=0;seen=set()
    candidates=[]
    for H in nx.graph_atlas_g():
        if len(H)>=6 and nx.is_connected(H) and min(dict(H.degree()).values())>=3 and not any(nx.triangles(H).values()): candidates.append(H)
    for a,b in [(4,4),(4,5),(5,5),(5,6),(6,6)]:
        for _ in range(160):
            p=rng.uniform(.48,.91)
            H=nx.Graph();H.add_nodes_from(range(a+b));H.add_edges_from((i,a+j) for i in range(a) for j in range(b) if rng.random()<p)
            if nx.is_connected(H) and min(dict(H.degree()).values())>=3: candidates.append(H)
    candidates += list(targeted())
    for H in candidates:
        key=(len(H),frozenset(frozenset(e) for e in H.edges()))
        if key in seen:continue
        seen.add(key)
        diag=star_diagnostic(H)
        if diag is None:continue
        tested+=1;good+=diag[0];bad+=diag[1];types|=diag[2]
        if H.number_of_edges()<=17 and len(H)>6 and ranks<32:
            r,t=rank_gf2(H);assert r==t,(H.edges(),r,t);ranks+=1
    print(f'{tested} essential-4 base graphs; {good} good / {bad} bad star pairs; types={sorted(types)}; {ranks} exact GF2 rank checks')

if __name__=='__main__':main()

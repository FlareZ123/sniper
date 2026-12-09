"""Exact exceptional ranks and finite diagnostics of the multigraph line-graph theorem.
All graph edges are distinct incidences; parallel edges are retained.
"""
from itertools import combinations
from collections import Counter
from math import comb
import random
import networkx as nx
from check_line_graph_degree4_agent4 import matching_rows


def line(E):
    G=nx.Graph();G.add_nodes_from(range(len(E)))
    G.add_edges_from((i,j) for i,j in combinations(range(len(E)),2) if set(E[i])&set(E[j]))
    return G


def unit_rank(G,k=4):
    G=nx.convert_node_labels_to_integers(G,ordering='sorted');n=len(G)
    E=sorted(tuple(sorted(e)) for e in G.edges())
    rows=list(matching_rows(E,n,k));masks=[sum(1<<j for j in c) for c in combinations(range(n),k)]
    A=[[r.get(m,0) for m in masks] for r in rows];rank=0
    for col in range(len(masks)):
        p=next((i for i in range(rank,len(A)) if abs(A[i][col])==1),None)
        if p is None:continue
        A[rank],A[p]=A[p],A[rank]
        if A[rank][col]<0:A[rank]=[-v for v in A[rank]]
        for i in range(rank+1,len(A)):
            c=A[i][col]
            if c:A[i]=[x-c*y for x,y in zip(A[i],A[rank])]
        rank+=1
    assert not any(any(r) for r in A[rank:])
    return len(rows),rank,comb(n,k)-comb(n,k-1)


def gf2_rank(G,k=4,admissible=None):
    G=nx.convert_node_labels_to_integers(G,ordering='sorted');n=len(G)
    target=comb(n,k)-comb(n,k-1);cols={sum(1<<j for j in c):i for i,c in enumerate(combinations(range(n),k))}
    edges=sorted(tuple(sorted(e)) for e in G.edges());basis={}
    if admissible is None: rows=matching_rows(edges,n,k)
    else:
        def gen():
            for M in combinations(edges,k):
                v=set(sum((list(e) for e in M),[]))
                if len(v)!=2*k or not admissible(v):continue
                yield next(matching_rows(M,n,k))
        rows=gen()
    for r in rows:
        v=sum(1<<cols[m] for m in r)
        while v:
            p=v.bit_length()-1
            if p not in basis:basis[p]=v;break
            v^=basis[p]
        if len(basis)==target:break
    return len(basis),target


def cuts(E,N):
    for S in range(1,1<<(N-1)):
        cut=[];inside=outside=False
        for i,(u,v) in enumerate(E):
            x=(S>>u)&1;y=(S>>v)&1
            if x!=y:cut.append(i)
            elif x:inside=True
            else:outside=True
        if inside and outside and len(cut)<=4:yield frozenset(cut)


def check(E,N):
    C=list(cuts(E,N));n=len(E)
    if any(len(c)<4 for c in C):return None
    if min(dict(line(E).degree()).values())<4:return None
    stars=[set(i for i,e in enumerate(E) if a in e) for a in range(N)]
    deg=list(map(len,stars));out=Counter(graphs=1)
    G=line(E)
    if min(deg)>=3 and n>=9:
        out['min3']+=1
        for a in range(N):
            if deg[a]<4:continue
            Q=nx.Graph();Q.add_nodes_from(stars[a]);B=nx.Graph();B.add_nodes_from(stars[a])
            for e,f in combinations(stars[a],2):
                (B if any({e,f}<=c for c in C) else Q).add_edge(e,f)
            assert nx.is_connected(Q),(E,a,list(B.edges()))
            out['high_stars']+=1
            J=nx.MultiGraph();J.add_nodes_from(v for v in range(N) if v!=a);J.add_edges_from(e for e in E if a not in e)
            if nx.is_connected(J) and nx.has_bridges(J):out['bridge_stars']+=1
            for b in range(N):
                B0=stars[a]&stars[b] if a!=b else set()
                if deg[b]!=3 or not B0:continue
                for c in range(N):
                    if c in (a,b) or deg[c]!=3 or not stars[b]&stars[c]:continue
                    A0=stars[a]&stars[c]
                    assert any(Q.has_edge(e,f) for e in B0 for f in stars[a]-B0-A0),(E,a,b,c)
                    out['strong_partners']+=1
        for a in range(N):
            if deg[a]!=3:continue
            for e in stars[a]:
                b=next(v for v in E[e] if v!=a);m=len(stars[a]&stars[b]);
                assert deg[b]-m>=2 and (m==1 or deg[b]-m>=3)
                if m>1:out['cubic_parallel']+=1
    if n>=9:
        for v in range(N):
            if deg[v]!=2:continue
            e,f=sorted(stars[v]);a=next(x for x in E[e] if x!=v);b=next(x for x in E[f] if x!=v)
            if a==b:continue
            assert not any({e,f}<=c for c in C)
            R=G.copy();R.remove_nodes_from([e,f]);assert nx.node_connectivity(R)>=3
            A=stars[a]-{e};B=stars[b]-{f}
            if len(A)==len(B)==3 and not A&B:
                D=set(R)-A-B;assert nx.is_connected(R.subgraph(D))
                core={x for x in A|B if any(y in D for y in R[x])}
                missing=(A|B)-core;assert len(missing) in (0,2)
                if missing:assert len(missing&A)==len(missing&B)==1 and R.has_edge(*missing)
                idx={x:i for i,x in enumerate(sorted(R))};AA={idx[x] for x in A};BB={idx[x] for x in B}
                r,t=gf2_rank(R,2,lambda U:not AA<=U and not BB<=U);assert r==t
                out['disjoint_triple_lifts']+=1
    return out


def main():
    P=[(0,i) for i in range(2,6)]+[(1,i) for i in range(2,6)]
    Q=[(0,2),(0,2),(1,2),(1,2),(0,3),(1,3),(0,4),(1,4)]
    R=[(a,b) for a in range(3) for b in range(3,6)]
    special=[('prism',P,11),('doubled prism',Q,13),('rook',R,38),
             ('prism leaf',P+[(0,6)],42),('doubled prism leaf at outer star',Q+[(0,5)],42),
             ('doubled prism leaf at central star',Q+[(2,5)],42),
             ('doubled prism subdivide',Q[1:]+[(0,5),(5,2)],42)]
    for name,E,want in special:
        rows,rank,target=unit_rank(line(E));assert rank==want
        print(name,rows,rank,target)
    rng=random.Random(434306);tot=Counter();ranks=0
    tests=[(E,max(max(e) for e in E)+1) for _,E,_ in special]
    # Include a bridge-switch case with two parallel terminal incidences on
    # a singleton cubic side, a cubic bridge endpoint, and a dense remainder.
    E=[(0,1),(0,1),(1,2),(0,2),(2,3)]+list(combinations(range(3,7),2))+[(0,4),(0,5),(0,6)]
    tests.append((E,7))
    for N in range(2,10):
        poss=list(combinations(range(N),2))
        for _ in range(300):
            E=[rng.choice(poss) for _ in range(rng.randint(8,19))]
            H=nx.Graph();H.add_nodes_from(range(N));H.add_edges_from(E)
            if nx.is_connected(H):tests.append((E,N))
    exceptions=[line(E) for _,E,w in special if w in (11,13,38)]
    for E,N in tests:
        out=check(E,N)
        if out is None:continue
        tot.update(out)
        if ranks<150 and len(E)<=13:
            G=line(E);r,t=gf2_rank(G);exc=any(nx.is_isomorphic(G,F) for F in exceptions)
            assert (r<t)==exc,(E,r,t);ranks+=1
    print(dict(tot),ranks,'exact GF2 degree-four ranks')

if __name__=='__main__':main()

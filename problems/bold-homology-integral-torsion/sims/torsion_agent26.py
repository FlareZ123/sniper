#!/usr/bin/env python3
"""Independent checks of the 21-vertex and 16-vertex RP2 constructions.
SymPy integer Smith normal form, NetworkX only for spanning tree.
"""
from itertools import combinations
from collections import Counter
from sympy import Matrix, ZZ
from sympy.matrices.normalforms import smith_normal_form
import networkx as nx

triangles = [tuple(map(int,s)) for s in '012 013 024 035 045 125 134 145 234 235'.split()]

def faces(facets):
    return {f for facet in facets for k in range(1,len(facet)+1) for f in combinations(sorted(facet),k)}

def h1_invariants(F):
    verts=sorted(v[0] for v in F if len(v)==1)
    edges=sorted(v for v in F if len(v)==2)
    tris=sorted(v for v in F if len(v)==3)
    G=nx.Graph();G.add_nodes_from(verts);G.add_edges_from(edges)
    assert nx.is_connected(G)
    tree={tuple(sorted(e)) for e in nx.minimum_spanning_edges(G,data=False)}
    chords=[e for e in edges if e not in tree]
    row={e:i for i,e in enumerate(chords)}
    B=Matrix.zeros(len(chords),len(tris))
    for j,t in enumerate(tris):
        for k in range(3):
            e=t[:k]+t[k+1:]
            if e in row:B[row[e],j]=(-1)**k
    S=smith_normal_form(B,domain=ZZ)
    diag=[abs(int(S[i,i])) for i in range(min(S.shape)) if S[i,i]]
    return len(chords)-len(diag),tuple(a for a in diag if a>1)

def graph_from_faces(F):
    G=nx.Graph();G.add_nodes_from(v[0] for v in F if len(v)==1)
    G.add_edges_from(f for f in F if len(f)==2)
    return G

def main():
    K=faces(triangles)
    assert h1_invariants(K)==(0,(2,))
    E=sorted(f for f in K if len(f)==2)
    m={e:6+i for i,e in enumerate(E)}
    T=[]
    for a,b,c in triangles:
        x,y,z=m[a,b],m[a,c],m[b,c]
        T.extend([(a,x,y),(b,x,z),(c,y,z),(x,y,z)])
    F=faces(T);H=graph_from_faces(F)
    assert {tuple(sorted(c)) for c in nx.enumerate_all_cliques(H)}==F
    assert all(H.has_edge(a,b) for u,v in nx.non_edges(H)
        for a,b in combinations(set(H[u])&set(H[v]),2))
    assert h1_invariants(F)==(0,(2,))
    print('21 vertices:',dict(sorted(Counter(map(len,F)).items())), 'H1=',h1_invariants(F))
    H=nx.Graph();H.add_nodes_from(range(16));H.add_edges_from((v,6+i) for i,t in enumerate(triangles) for v in t)
    G=nx.complement(H);assert nx.is_connected(G)
    A=[sum(1<<w for w in G[v]) for v in range(16)]
    F=set();full=(1<<16)-1
    for s in range(1,1<<16):
        b=s&-s;seen=b;q=b;dom=0
        while q:
            v=q&-q;q^=v;nb=A[v.bit_length()-1];dom|=nb|v
            w=nb&s&~seen;seen|=w;q|=w
        if seen!=s or dom!=full:F.add(tuple(v for v in range(16) if s>>v&1))
    assert h1_invariants(F)==(0,(2,))
    print('16 vertices:',dict(sorted(Counter(map(len,F)).items())), 'H1=',h1_invariants(F))

if __name__=='__main__':main()

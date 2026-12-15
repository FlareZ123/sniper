#!/usr/bin/env python3
"""Finite corroboration of exact order constructions in connectivity67.md."""
import networkx as nx


def layer_chain(sizes, joins, final_independent=False):
    g = nx.Graph()
    layers = [[(i,j) for j in range(s)] for i,s in enumerate(sizes)]
    for i, layer in enumerate(layers):
        g.add_nodes_from(layer)
        if not (final_independent and i == len(layers)-1):
            g.add_edges_from((v,w) for j,v in enumerate(layer) for w in layer[j+1:])
    for i, rows in enumerate(joins):
        assert len(rows) == sizes[i]
        for a, cols in enumerate(rows):
            g.add_edges_from((layers[i][a],layers[i+1][b]) for b in cols)
    return g, layers


def full(a,b):
    return [list(range(b)) for _ in range(a)]


def even_roman_2(t):
    if t == 1:
        g = nx.complete_graph(5)
        g.remove_edges_from([(2,3),(2,4),(3,4)])
        return g, {0:2}
    sizes = [1,2,2]+[3,2,2]*(t-1)
    g,L=layer_chain(sizes,[full(a,b) for a,b in zip(sizes,sizes[1:])],True)
    return g,{L[3*j+1][0]:2 for j in range(t)}


def transpose(rows, b):
    return [[i for i,row in enumerate(rows) if j in row] for j in range(b)]


def even_roman(k,t):
    if k==2:
        return even_roman_2(t)
    if t==1:
        n=k+3+k%2
        g=nx.complete_graph(n)
        g.remove_edges_from([(n-3,n-2),(n-3,n-1),(n-2,n-1)])
        return g,{0:2}
    m=k+k%2
    A=full(m,m); A[0]=list(range(2,m))
    if t==2:
        sizes=[1,m,m,m,m,1]
        # The column permutation gives the two even columns labels 0,1.
        perm=list(range(m)); perm[1],perm[-1]=perm[-1],perm[1]
        C=full(m,m); C[2]=[0]
        for j in range(3,m): C[j]=list(range(m-1))
        C=[[perm[x] for x in row] for row in C]
        joins=[full(1,m),A,C,transpose(A,m),full(m,1)]
    else:
        middle=[k,k+1,k] if k%2==0 else [k,k,k]
        sizes=[1,m,m]+middle*(t-2)+[m,m,1]
        if k%2==0:
            C=[list(range(k)) if j<2 else list(range(k-1)) for j in range(m)]
            inner=[full(k,k+1),full(k+1,k),full(k,k)]
        else:
            C=[list(range(k-1)),[]]+[list(range(k))]*(m-2)
            D=full(k,k); D[-1]=list(range(k-1))
            inner=[D,D,D]
        joins=[full(1,m),A,C]+inner*(t-3)+inner[:2]+[transpose(C,k),transpose(A,m),full(m,1)]
    g,L=layer_chain(sizes,joins)
    labels={L[1][1]:2,L[-2][1]:2}
    for j in range(1,t-1): labels[L[3*j+1][0]]=2
    return g,labels

def odd_roman(k,t):
    if k%2==0:
        sizes=[1]+[k,k,k+1]*(t-1)+[k,k,1]
        joins=[full(a,b) for a,b in zip(sizes,sizes[1:])]
        centers=[0]*t
    elif t==1:
        sizes=[1,k+1,k+1,1]
        joins=[full(a,b) for a,b in zip(sizes,sizes[1:])]
        centers=[0]
    else:
        sizes=[1,k+1,k+1,k]+[k,k,k]*(t-2)+[k,k+1,2]
        A=full(k+1,k+1); A[0]=list(range(2,k+1))
        B=full(k+1,k); B[0]=list(range(1,k)); B[1]=list(range(3,k))
        C=[list(range(k)) if j in (1,2) else list(range(k-1)) for j in range(k)]
        D=full(k,k); D[-1]=list(range(k-1))
        E=[list(range(k)) if j<k-1 else list(range(k+1)) for j in range(k)]
        F=full(k+1,2); F[-1]=[]
        joins=[full(1,k+1),A,B,C]+[D]*(3*(t-2))+[E,F]
        centers=[2]+[0]*(t-1)
    g,L=layer_chain(sizes,joins)
    labels={L[0][0]:1}
    for j,c in enumerate(centers):labels[L[3*j+2][c]]=2
    return g,labels


def check(g,labels,k,n,r,d):
    assert len(g)==n,(len(g),n)
    assert nx.is_eulerian(g)
    assert nx.is_chordal(g)
    assert nx.node_connectivity(g)>=k
    assert nx.diameter(g)==d
    assert sum(labels.values())==r
    assert all(v in labels or any(labels.get(w)==2 for w in g[v]) for v in g)
    # Geodesic lower bound proves Roman optimality of the displayed RDF.
    assert d==3*r//2-1

if __name__=='__main__':
    for t in range(1,9):
        g,l=even_roman_2(t); check(g,l,2,7*t-2,2*t,3*t-1)
    for k in range(2,10):
        for t in range(1,6):
            g,l=odd_roman(k,t)
            n=(3*k+1)*t-k+1 if k%2==0 else (2*k+4 if t==1 else 3*k*t-k+6)
            check(g,l,k,n,2*t+1,3*t)
    for k in range(3,10):
        for t in range(1,6):
            g,l=even_roman(k,t)
            n=k+3+k%2 if t==1 else ((3*k+1)*t-2*k if k%2==0 else 3*k*t-2*k+6)
            check(g,l,k,n,2*t,3*t-1)
    print('PASS: even r, k=2..9, t=1..5 (k=2 through 8); odd r, k=2..9, t=1..5')

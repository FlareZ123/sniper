"""Finite diagnostics for the explicit planar degree constructions.

The general proofs are in im-results/two-degree-parity-review-agent73.md;
these tests do not establish the asymptotic or necessity statements.
Python 3 + NetworkX.  Run from any directory.
"""
from collections import Counter
from itertools import combinations
import networkx as nx


def cylinder(N, m, hubs=False):
    g = nx.Graph()
    v = lambda i, j: (i, j % m)
    g.add_nodes_from(v(i,j) for i in range(N) for j in range(m))
    faces = []
    for i in range(N):
        for j in range(m):
            g.add_edge(v(i,j),v(i,j+1))
    for i in range(N-1):
        for j in range(m):
            g.add_edge(v(i,j),v(i+1,j))
            g.add_edge(v(i,j),v(i+1,j+1))
            faces += [(v(i,j),v(i,j+1),v(i+1,j+1)),
                      (v(i,j),v(i+1,j),v(i+1,j+1))]
    if hubs:
        for i,k in ((0,-1),(N-1,-2)):
            h=(k,0)
            for j in range(m):
                g.add_edge(h,v(i,j))
                faces.append((h,v(i,j),v(i,j+1)))
    elif m==3:
        faces.extend(tuple(v(i,j) for j in range(m)) for i in (0,N-1))
    return g,faces


def insert_centers(g,faces,omit=()):
    omit={frozenset(f) for f in omit}
    for i,f in enumerate(faces):
        if frozenset(f) not in omit:
            g.add_edges_from((("center",i),x) for x in f)


def pair(g,u,v,i):
    assert g.has_edge(u,v)
    x,y=("pair",2*i),("pair",2*i+1)
    g.add_edges_from([(u,x),(v,x),(u,y),(v,y),(x,y)])


def sharp(N,d):
    assert N>=2 and N%2==0 and d>=11
    odd=d%2
    m=3 if odd else 6
    g,faces=cylinder(N,m,not odd)
    high=set(g)
    if odd:
        omit=[]
        for i in range(0,N,2):
            omit += [((i,0),(i,1),(i+1,1)),((i,2),(i+1,2),(i+1,0))]
        assert len({v for f in omit for v in f})==len(high)==3*len(omit)
        assert {frozenset(f) for f in omit} <= {frozenset(f) for f in faces}
        insert_centers(g,faces,omit)
        matching=[((i,j),(i+1,j)) for i in range(0,N,2) for j in range(m)]
        extra=[((i,j),(i,(j+1)%m)) for i in (0,N-1) for j in range(m)]
        copies=(d-11)//2
    else:
        insert_centers(g,faces)
        path=[(-1,0)]+[(i,0) for i in range(N)]+[(-2,0)]
        matching=list(zip(path[::2],path[1::2]))
        matching += [((i,j),(i+1,j)) for i in range(0,N,2) for j in range(1,m)]
        extra=[((i,j),(i,j+1)) for i in (0,N-1) for j in range(0,m,2)]
        copies=(d-12)//2
    assert Counter(v for e in matching for v in e)==Counter({v:1 for v in high})
    for k,(u,v) in enumerate(matching*copies+extra):
        pair(g,u,v,k)
    H=len(high); L=len(g)-H
    assert all(g.degree(v)==d for v in high)
    assert all(g.degree(v)==3 for v in set(g)-high)
    assert 6*L==(3*d-24+odd)*H+48
    assert nx.check_planarity(g)[0]
    return H,L


def strip(N,d):
    assert 6<=d<=10 and N>=2
    g,faces=cylinder(N,6,False)
    high=set(g)
    r=d-6
    for k,f in enumerate(faces):
        i,j=f[0]
        c=(i+j)%3+3*(k%2)
        if c<r:
            g.add_edges_from((("center",k),v) for v in f)
    C=len(g)-len(high)
    assert 0<=r*len(high)-3*C<=12*r
    stubid=0
    for v in sorted(high):
        deficit=d-g.degree(v)
        assert 0<=deficit and (v[0] in (0,N-1) or deficit==0)
        for _ in range(deficit):
            a,b,c,e,z=[("stub",stubid,k) for k in range(5)]
            stubid+=1
            g.add_edges_from((x,y) for x,y in combinations((a,b,c,e),2) if (x,y)!=(a,b))
            g.add_edges_from([(a,z),(b,z),(z,v)])
    H=len(high); L=len(g)-H
    assert all(g.degree(v)==d for v in high)
    assert all(g.degree(v)==3 for v in set(g)-high)
    assert nx.check_planarity(g)[0]
    assert 3*L>=(d-6)*H+12
    assert 3*L<=(d-6)*H+180*d
    return H,L


if __name__=="__main__":
    tested=0
    for d in range(11,31):
        for N in range(2,22,2):
            sharp(N,d); tested+=1
    for d in range(6,11):
        for N in range(2,22):
            strip(N,d); tested+=1
    print(f"{tested} explicit graph degree/count/planarity diagnostics passed")

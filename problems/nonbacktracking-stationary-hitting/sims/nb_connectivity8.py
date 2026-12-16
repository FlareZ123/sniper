#!/usr/bin/env python3
"""Exact checks for arbitrary quotient block realization and connectivity refinement."""
from fractions import Fraction as F
from itertools import combinations
import math
import networkx as nx
import sympy as sp


def realize(k, Q, d):
    r=[0]*k
    for a,b in Q:r[a]+=1;r[b]+=1
    sizes=[];offset=[0];internal=[]
    for ri in r:
        assert d%2==1 or ri%2==0
        b=d+1+(ri%2);assert b>=ri+2
        sizes.append(b);offset.append(offset[-1]+b)
    G=nx.Graph();G.add_nodes_from(range(offset[-1]));blocks=[]
    for i,(b,ri) in enumerate(zip(sizes,r)):
        V=list(range(offset[i],offset[i+1]));blocks.append(V)
        if ri%2==0:missing={(j,j+1) for j in range(0,ri,2)}
        else:
            path=[ri]+list(range(ri))+[ri+1]
            missing={tuple(sorted((a,c))) for a,c in zip(path,path[1:])}
            missing.update((j,j+1) for j in range(ri+2,b,2))
        E=[(V[a],V[c]) for a,c in combinations(range(b),2) if (a,c) not in missing]
        G.add_edges_from(E);internal.append(E)
    port=[0]*k;ext=[]
    for a,b in Q:
        e=(offset[a]+port[a],offset[b]+port[b]);ext.append(e);G.add_edge(*e);port[a]+=1;port[b]+=1
    assert all(x==d for x in dict(G.degree()).values())
    assert nx.is_connected(G) and len(ext)==len(Q)
    return G,blocks,ext


def grounded(g):
    V=list(g.nodes);loc={v:i for i,v in enumerate(V)};n=len(V);L=sp.zeros(n,n)
    for a,b in g.edges:
        a=loc[a];b=loc[b];L[a,a]+=1;L[b,b]+=1;L[a,b]-=1;L[b,a]-=1
    Q=L[:-1,:-1];inv=Q.inv(method='DM')
    H=[[F(inv[i,j]) if i<n-1 and j<n-1 else F(0) for j in range(n)] for i in range(n)]
    R=[[H[i][i]+H[j][j]-2*H[i][j] for j in range(n)] for i in range(n)]
    return loc,H,R,int(Q.det(method='domain-ge'))


def tree_count(g):
    if len(g)==1:return 1
    V=list(g.nodes);loc={v:i for i,v in enumerate(V)};n=len(V);L=sp.zeros(n,n)
    for a,b in g.edges:
        a=loc[a];b=loc[b];L[a,a]+=1;L[b,b]+=1;L[a,b]-=1;L[b,a]-=1
    return int(L[:-1,:-1].det(method='domain-ge'))


def electrical(g):
    loc,H,R,t=grounded(g);n=len(g);es=list(g.edges)
    w={tuple(sorted((a,b))):R[loc[a]][loc[b]] for a,b in es}
    W=sum(x*x for x in w.values());A=sum(sum(row) for row in R)/(n*n)
    z=[sum((R[s][loc[a]]-R[s][loc[b]])/n for s in range(n)) for a,b in es]
    S=sum((w[tuple(sorted(e))]**2+zj*zj)/2 for e,zj in zip(es,z))
    F2=(W+3*sum((R[0][loc[a]]-R[0][loc[b]])**2 for a,b in es))/4
    assert 3*S==W+2*F2-3*A and sum(w.values())==n-1
    assert F2*t==int(F2*t)
    return loc,H,R,t,w,W,A,S,F2


def path_test(k,lam,d):
    Q=[(i,i+1) for i in range(k-1) for _ in range(lam)]
    g,B,ext=realize(k,Q,d);n=len(g);assert nx.edge_connectivity(g)==lam
    loc,H,R,t,w,W,A,S,F2=electrical(g);b=F(2,d+1)
    D=sum((x-b)*(1-x) for x in w.values());assert D==F(3*n-d-3,d+1)-W
    # Each bundle cut has probability that T uses exactly one crossing edge.
    # These are all fundamental cuts of size <=lam, since internal cuts >=d-2>lam.
    assert d-2>lam
    ek=F(0);ew=F(0)
    for i in range(k-1):
        left=[x for C in B[:i+1] for x in C];right=[x for C in B[i+1:] for x in C]
        c=F(lam*tree_count(g.subgraph(left))*tree_count(g.subgraph(right)),t)
        assert 0<=c<=1
        ew+=c*sum(w[tuple(sorted(e))] for e in ext[i*lam:(i+1)*lam]);ek+=c
    em=lam*ek;beta=F(1,lam)
    assert ew<=(1-b)*ek+D+b*em
    assert D>=ek/2-beta*ew-b*em
    assert D>=ek/2-beta*F(n,d)-(1+beta)*b*em
    assert (1+beta)*(D+b*em)>=(F(1,2)-beta)*ek
    # Exact expected all-block-connected event and lifted unit-flow upper.
    good=F(lam**(k-1)*math.prod(tree_count(g.subgraph(C)) for C in B),t)
    extW=sum(w[tuple(sorted(e))] for e in ext)
    assert 0<=good<=1 and 1-good<=extW-(k-1)
    for j,e in enumerate(ext):
        x=w[tuple(sorted(e))];i=j//lam
        assert F(1,lam)<=x<=F(1,lam)+F(2,len(B[i])-6)+F(2,len(B[i+1])-6)
    C=F(n,d)*F(n-1,n)**2;gapbound=S-C
    assert gapbound>=0
    print(f'path quotient k={k} lambda={lam} d={d} n={n}: Fscaled={float(F2*d/n):.8f} good={float(good):.8f} expected-cut={float(ek):.8f} centered={float(gapbound*d/n):.8f}')


def prism_test(l):
    g=nx.circular_ladder_graph(l);assert nx.edge_connectivity(g)==3
    loc,H,R,t,w,W,A,S,F2=electrical(g);n=len(g)
    z2=sum((R[0][loc[a]]-R[0][loc[b]])**2 for a,b in g.edges)
    root=(W+z2)/2
    assert 3*root==W+2*F2
    print(f'prism l={l}: W/n={float(W/n):.8f} Z/n={float(z2/n):.8f} root/(n-1)={float(root/(n-1)):.8f}')


def main():
    for lam,d in [(2,8),(3,9),(4,12),(5,13),(6,16),(7,17)]:
        path_test(3,lam,d)
    for d in (11,21,41):path_test(2,3,d)
    for d in (12,24,48):path_test(2,4,d)
    for l in (3,4,8,16,32):prism_test(l)
    for lam in range(3,31):
        c=F(lam-2,2*(lam+1));points=[F(0),F(1),F(2*(lam+1),3*lam)]
        v=max(F(1,3)+(2*a/lam-max(F(0),a/2-F(1,lam),c*a))/3 for a in points if 0<=a<=1)
        expect={3:F(1,2),4:F(5,12),5:F(28,75),6:F(28,81)}.get(lam,F(1,3))
        assert v==expect,(lam,v,expect)
    print('PASS: 12 exact parity-compatible dense graphs, connectivity and expected omission bounds; five exact prism diagnostics; 28 exact connectivity optimizations.')

if __name__=='__main__':main()

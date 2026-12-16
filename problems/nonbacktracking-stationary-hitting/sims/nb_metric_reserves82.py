"""Exact diagnostics for metric tau and the d=8 degree<=6 block closure.
Not a substitute for the all-order proofs; no random search is used as evidence.
"""
from fractions import Fraction as F
from itertools import combinations
import networkx as nx
import sympy as sp

c=F(1156379,17539800)
ms=[F(0),F(-6129403,38002900),F(-6129403,19001450),F(-4172173,8769900)]
h={b:F(1,8)+c-ms[4-b//2] for b in (2,4,6,8)}
Rmax=max(h[b]-ms[b//2] for b in (2,4,6))
a=F(17,14); sigma=F(57,224)
s4=3*h[4]-F(17,14); s6=3*h[6]-F(13,14)
K=3-a-3*Rmax; C=K+F(1,3)+sigma
assert h[2]==F(2,3) and 0<s6<s4
assert all(t*s6+F(3,14)*(2*t-t*(t-1)//2)+K>0 for t in (2,3,4))
assert 5*s4+K>0 and 5*s6+F(3,14)+K>0 and 6*s6+K>0
for s in (2*s6+2*F(3,14)-F(1,3),4*s6-F(1,3),2*s6+sigma-F(1,3)):
    assert s>0 and s+C>0

def resistance(n,edges):
    L=sp.zeros(n)
    for u,v,l in edges:
        if u==v: continue
        w=1/sp.Rational(l.numerator,l.denominator)
        L[u,u]+=w;L[v,v]+=w;L[u,v]-=w;L[v,u]-=w
    W=L[1:,1:].inv()
    M=sp.zeros(n);M[1:,1:]=W
    return [[F(M[i,i]+M[j,j]-2*M[i,j]) for j in range(n)] for i in range(n)]

def metric(n,edges,mu):
    R=resistance(n,edges);length=sum(l for u,v,l in edges)
    x=[1-R[u][v]/l for u,v,l in edges];g=len(edges)-n+1
    assert sum(x)==g
    moments=[]
    for root in range(n):
        moments.append(sum(l*xe*xe/3+(R[root][v]-R[root][u])**2/l
                           for (u,v,l),xe in zip(edges,x)))
    assert len(set(moments))==1
    tau=moments[0]/4
    z=F(0);dnum=F(0)
    for ids in combinations(range(len(edges)),n-1):
        T=nx.Graph();T.add_nodes_from(range(n));T.add_edges_from((edges[i][0],edges[i][1]) for i in ids)
        if not nx.is_tree(T): continue
        w=F(1)
        for i in ids:w/=edges[i][2]
        z+=w
        D=F(0)
        for i in ids:
            u,v,l=edges[i];T.remove_edge(u,v)
            shore=nx.node_connected_component(T,u)
            cut=sum((p in shore)!=(q in shore) for p,q,_ in edges)
            assert cut>=2
            D+=l*(1-F(2,cut))
            T.add_edge(u,v)
        dnum+=w*D
    D=dnum/z
    assert 6*tau==length/2-D
    muR=sum(mu[i]*mu[j]*R[i][j] for i in range(n) for j in range(n))
    grad=sum(l*xe*xe/3+sum(mu[i]*(R[i][v]-R[i][u]) for i in range(n))**2/l
             for (u,v,l),xe in zip(edges,x))
    assert length/4-grad/4==length/6+D/6+muR/2
    Q=(length-2*g)/2+sum(xe*xe/l for xe,(_,_,l) in zip(x,edges))/3+2*tau
    return Q,tau,R

def check_block(G):
    assert nx.is_biconnected(G) and all(b in (2,4,6) for _,b in G.degree())
    if max(dict(G.degree()).values())==2:return False
    G=nx.convert_node_labels_to_integers(G);n=len(G)
    E=[(u,v,F(1)) for u,v in G.edges()];R=resistance(n,E)
    # Opposite point-root currents from the grounded Green formula.
    J=[]
    for r in range(n):
        J.append(sum((R[u][v]**2+(R[r][v]-R[r][u])**2)/2 for u,v,_ in E))
    assert len(set(J))==1
    assert J[0]<sum(h[b] for _,b in G.degree())-Rmax
    return True

def series_join(parts):
    # Remove one edge from each disjoint core and join terminal pairs cyclically.
    G=nx.Graph();ports=[];offset=0
    for H in parts:
        H=nx.convert_node_labels_to_integers(H,first_label=offset);offset+=len(H)
        u,v=next(iter(H.edges()));H.remove_edge(u,v);ports.append((u,v));G=nx.compose(G,H)
    for i,(_,v) in enumerate(ports):G.add_edge(v,ports[(i+1)%len(ports)][0])
    return G

def subdivide(G,edges,k):
    H=G.copy();n=max(G.nodes())+1
    for u,v in edges:
        H.remove_edge(u,v);p=u
        for _ in range(k):H.add_edge(p,n);p=n;n+=1
        H.add_edge(p,v)
    return H

if __name__=='__main__':
    count=0
    for G in nx.graph_atlas_g():
        if len(G)>=3 and nx.is_biconnected(G) and all(b in (2,4,6) for _,b in G.degree()):
            count+=check_block(G)
    # Nested two-cuts, mixed kernel degrees, and subdivisions on both class
    # and core edges. These are diagnostics, not the proof's parameter limits.
    G1=nx.complete_graph(5);G2=nx.complete_graph(7)
    X=series_join([G1,G2]);Y=series_join([G1,X,G2]);Z=series_join([Y,G2])
    for G in (X,Y,Z):
        count+=check_block(G)
        count+=check_block(subdivide(G,list(G.edges())[::4],1))
        count+=check_block(subdivide(G,list(G.edges())[::6],3))
    print('exact degree<=6 noncycle block checks:',count)
    examples=[(3,[(0,1,F(2)),(1,2,F(3)),(2,0,F(5))]),
              (2,[(0,1,F(2)),(0,1,F(3)),(0,1,F(7))]),
              (4,[(u,v,F(u+v+1,2)) for u,v in combinations(range(4),2)]),
              (5,[(0,1,F(2)),(1,2,F(1)),(2,0,F(3)),(0,3,F(4)),(3,4,F(3,2)),(4,0,F(5))]),
              (4,[(0,1,F(1)),(0,1,F(2)),(1,2,F(3)),(2,3,F(1)),(2,3,F(4)),(3,0,F(5))]),
              (2,[(0,0,F(3)),(0,1,F(2)),(0,1,F(7)),(1,1,F(1,2))])]
    checks=0
    for n,E in examples:
        for mu in ([F(1,n)]*n,[F(i+1,n*(n+1)//2) for i in range(n)],[F(int(i==0)) for i in range(n)]):
            metric(n,E,mu);checks+=1
    print('exact metric tau / current moment checks:',checks)
    print('PASS: rational reserves, rooted energies, metric forest moments')

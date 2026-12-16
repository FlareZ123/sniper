#!/usr/bin/env python3
"""Finite voltage-cover diagnostics; not a premise of the analytic proof."""
import math
from fractions import Fraction
import networkx as nx
import numpy as np
import scipy.sparse as sp
from scipy.sparse.linalg import eigs


def strips(a,b,r,s,H):
    ds=[r if i%2==0 else s for i in range(H+1)]
    cs=[(a if i%2==0 else b)-d for i,d in enumerate(ds)]
    sz=[Fraction(1)]
    for i in range(H): sz.append(sz[-1]*cs[i]/ds[i+1])
    # Scale to integral group sizes for both adjacent edge constructions.
    scale=math.lcm(*[(z/Fraction(d)).denominator for i,z in enumerate(sz)
                    for d in ([ds[i+1]] if i<H else [])+([cs[i-1]] if i>0 else [])],
                   *[z.denominator for z in sz])
    V=[[(i,j) for j in range(int(z*scale))] for i,z in enumerate(sz)]
    G=nx.DiGraph(); G.add_nodes_from(v for L in V for v in L)
    for i in range(H):
        lo,hi=V[i],V[i+1]; p,q=ds[i+1],cs[i]
        assert len(lo)%p==len(hi)%q==0 and len(lo)//p==len(hi)//q
        for k in range(len(lo)//p):
            for v in hi[k*q:(k+1)*q]:
                for u in lo[k*p:(k+1)*p]: G.add_edge(v,u)
    return G


def colors(G,triple):
    ans={}
    if not triple:
        for v in G:
            assert G.out_degree(v)<=2
            for u,sgn in zip(G.successors(v),(1,-1)): ans[v,u]=sgn
    else:
        # A=even heights, B=odd. Edges directed A->B have max degree 2
        # at both endpoints, so alternate the signs on paths/even cycles.
        F=nx.Graph(); F.add_edges_from((u,v) for u,v in G.edges if u[0]%2==0)
        assert max(dict(F.degree()).values(),default=0)<=2
        for C in nx.connected_components(F):
            J=F.subgraph(C); start=next((v for v in J if J.degree(v)==1),next(iter(J)))
            u=start; prev=None; sgn=1
            while True:
                ne=[v for v in J[u] if v!=prev and (u,v) not in ans and (v,u) not in ans]
                if not ne: break
                v=ne[0]; e=(u,v) if G.has_edge(u,v) else (v,u); ans[e]=sgn
                prev,u=u,v; sgn=-sgn
        for u,v in G.edges:
            if u[0]%2: ans[u,v]=1
    assert set(ans)==set(G.edges)
    return ans


def lift(G,sgn,L):
    J=nx.DiGraph(); J.add_nodes_from((v,j) for v in G for j in range(-L,L+1))
    for (u,v),d in sgn.items():
        for j in range(-L,L+1):
            if -L<=j+d<=L: J.add_edge((u,j),(v,j+d))
    return J


def radius(G):
    # Strip away trees first; nonzero NB eigenvalues live in the 2-core.
    H=nx.k_core(nx.Graph(G),k=2); arcs=[(u,v) for u,v in H.edges for u,v in [(u,v),(v,u)]]
    if not arcs: return 0.
    ind={e:i for i,e in enumerate(arcs)}; rows=[];cols=[]
    for i,(u,v) in enumerate(arcs):
        for z in H[v]:
            if z!=u: rows.append(i);cols.append(ind[v,z])
    M=sp.csr_matrix((np.ones(len(rows)),(rows,cols)),shape=(len(arcs),len(arcs)))
    return float(eigs(M,k=1,which='LM',v0=np.ones(len(arcs)),return_eigenvectors=False,tol=1e-8,maxiter=15000)[0].__abs__())


def main():
    count=0; spectra=0
    for a,b,r,s,h,m in [(5,5,2,2,3,2),(4,5,2,2,4,2),(3,7,2,2,4,2),(5,3,2,1,4,3),(4,3,2,1,4,3),(6,3,2,1,4,3)]:
        G=strips(a,b,r,s,h); c=colors(G,m==3); lam=radius(G); last=0
        for L in (3,6,12):
            J=lift(G,c,L); U=nx.Graph(J)
            assert nx.is_directed_acyclic_graph(J)
            assert all(abs(u[1]-v[1])==1 for u,v in J.edges)
            for k in range(-L,L+1):
                W=U.subgraph(v for v in U if k<=v[1]<k+m)
                assert nx.is_forest(W) if len(W) else True
                count+=1
            q=radius(J); spectra+=1
            assert q<=lam+1e-6 and q+1e-6>=last,(a,b,L,q,lam,last)
            last=q
            print(a,b,'m',m,'L',L,'n',len(U),'base',lam,'trunc',q,flush=True)
    print('PASS',count,'literal forest windows;',spectra,'finite NB spectral comparisons',flush=True)
if __name__=='__main__': main()

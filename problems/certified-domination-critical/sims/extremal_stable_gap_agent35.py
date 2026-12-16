#!/usr/bin/env python3
"""Exact-value numerical regression for four constructive stable-gap families.
Requires scipy and networkx. MILP is corroboration, not proof dependency.
Each certified optimum is solved independently, with explicit binary variables
for selected and illuminated vertices, and the returned witness checked.
"""
from collections import Counter
import networkx as nx
import numpy as np
from scipy.optimize import milp, Bounds, LinearConstraint
from scipy.sparse import lil_matrix


def optimum(G, certified=True):
    V=list(G)
    ind={v:i for i,v in enumerate(V)}
    n=len(V)
    if n==0: return 0
    cols=n*(2 if certified else 1)
    A=lil_matrix((n*(4 if certified else 1),cols),dtype=float)
    lo=np.full(A.shape[0],-np.inf)
    hi=np.full(A.shape[0],np.inf)
    row=0
    for v in V:
        i=ind[v]; N=[ind[u] for u in G[v]]; d=len(N)
        A[row,i]=1
        for j in N: A[row,j]=1
        lo[row]=1; row+=1
        if not certified: continue
        # illuminated z implies selected x
        A[row,n+i]=1; A[row,i]=-1; hi[row]=0; row+=1
        # if selected and not illuminated, all neighbors selected
        for j in N: A[row,j]=1
        A[row,i]=-d; A[row,n+i]=d; lo[row]=0; row+=1
        # if illuminated, at least two neighbors omitted
        for j in N: A[row,j]=1
        A[row,n+i]=2; hi[row]=d; row+=1
    cost=np.zeros(cols); cost[:n]=1
    r=milp(cost,integrality=np.ones(cols),bounds=Bounds(0,1),constraints=LinearConstraint(A.tocsr(),lo,hi),options={'mip_rel_gap':0})
    assert r.success and r.status==0, r.message
    S={v for v in V if r.x[ind[v]]>0.5}
    assert all(v in S or any(u in S for u in G[v]) for v in V)
    if certified: assert all(sum(u not in S for u in G[v])!=1 for v in S)
    assert abs(r.fun-len(S))<1e-5
    return len(S)


def base(k):
    G=nx.Graph(); G.add_nodes_from(['a','b'])
    for i in range(k):
        s=('s',i); l=('l',i)
        G.add_edges_from([(s,'a'),(s,'b'),(s,l)])
    return G


def edge_planar(k):
    G=base(k)
    for r in ['a','b']:
        for i in range(k):
            p=(r,'p',i); q=(r,'q',i)
            G.add_edges_from([(r,p),(r,q),(p,q)])
    return G,k+2,2*k+1,'edge',True,False


def edge_bip_planar(k):
    G=base(k)
    for r in ['a','b']:
        for i in range(k):
            p=(r,'p',i); G.add_edge(r,p)
            for j in range(2):
                z=(r,'z',i,j)
                G.add_edges_from([(p,z),(z,'x')])
    return G,k+3,2*k+2,'edge',True,True


def vertex_planar(k):
    G=base(k)
    for i in range(k):
        x=('x',i); y=('y',i); p=('p',i); q=('q',i)
        G.add_edges_from([(x,y),('a',p),('b',q)])
        G.add_edges_from((z,v) for z in [x,y] for v in ['a','b',p,q])
    return G,k+2,2*k,'vertex',True,False


def vertex_bip(k):
    G=base(k)
    G.add_edges_from((h,r) for h in ['x','y'] for r in ['a','b'])
    for i in range(k):
        Z=[('z',i,j) for j in range(2)]
        G.add_edges_from((z,h) for z in Z for h in ['x','y'])
        for r in ['a','b']:
            for j in range(2):
                p=(r,'p',i,j)
                G.add_edge(p,r)
                G.add_edges_from((p,z) for z in Z)
    return G,k+3,2*k+1,'vertex',None,True


def bounded_degree_planar_chain(h):
    G=nx.Graph()
    for g in range(h):
        a=(g,'a'); b=(g,'b')
        for j in range(2):
            s=(g,'s',j); l=(g,'l',j)
            G.add_edges_from([(s,a),(s,b),(s,l)])
        for i in range(2):
            for r in [a,b]:
                z=(g,r[1],'z',i)
                for j in range(2):
                    p=(g,r[1],'p',i,j)
                    G.add_edges_from([(r,p),(p,z)])
            for j in range(2):
                t=(g,'t',i,j); l=(g,'tl',i,j)
                G.add_edges_from([(t,(g,'a','z',i)),(t,(g,'b','z',i)),(t,l)])
        if g: G.add_edge((g-1,'t',1,1),(g,'t',0,0))
    return G,8*h,9*h,'edge',True,True


def run():
    cnt=Counter()
    for factory in [edge_planar,edge_bip_planar,vertex_planar,vertex_bip,bounded_degree_planar_chain]:
        pars=range(2,7) if factory!=bounded_degree_planar_chain else range(1,4)
        for k in pars:
            G,g,c,mode,planar,bip=factory(k)
            assert nx.is_connected(G)
            if planar is not None: assert nx.check_planarity(G)[0]==planar
            assert nx.is_bipartite(G)==bip
            assert optimum(G,False)==g, (factory.__name__,k,'ordinary')
            assert optimum(G)==c, (factory.__name__,k,'certified')
            cnt['graphs']+=1
            if mode=='edge':
                for e in G.edges:
                    H=G.copy(); H.remove_edge(*e)
                    val=optimum(H)
                    assert val==c,(factory.__name__,k,e,val,c)
                    cnt['edges']+=1
            else:
                for v in G:
                    H=G.copy(); H.remove_node(v)
                    val=optimum(H)
                    assert val==c,(factory.__name__,k,v,val,c)
                    cnt['vertices']+=1
            print(factory.__name__,k,len(G),g,c,'PASS',flush=True)
    print(dict(sorted(cnt.items())))

if __name__=='__main__': run()

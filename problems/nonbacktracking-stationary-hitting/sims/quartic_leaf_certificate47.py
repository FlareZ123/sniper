#!/usr/bin/env python3
"""Finite leaf-core certificate for quartic series splitting.
All arithmetic in the score and endpoint bounds is exact. NetworkX is used
only for exhaustive graph enumeration and exact color-preserving isomorphism.
"""
from collections import defaultdict
from fractions import Fraction as F
from itertools import combinations
import networkx as nx
import sympy as sp
A=F(37,980); B=F(11,98); DISCOUNT=F(1,25)

def leaf_pieces(t,k):
    n=t+k
    initial=(3,3)+(4,)*(t-2)+(2,)*k
    G=nx.empty_graph(n)
    def color(i,d): return str(initial[i])+':'+str(d)
    for i in G: G.nodes[i]['c']=color(i,initial[i])
    layer=[(G,initial)]
    def equal(a,b): return a['c']==b['c']
    def insert(buckets,G,d):
        h=nx.weisfeiler_lehman_graph_hash(G,node_attr='c',iterations=3)
        if not any(nx.is_isomorphic(G,H,node_match=equal) for H,_ in buckets[h]):
            buckets[h].append((G,d))
    for _ in range(n):
        buckets=defaultdict(list)
        for G,d in layer:
            rem=[i for i in G if d[i]]
            if not rem:
                insert(buckets,G,d); continue
            v=min(rem,key=lambda i:(d[i],-initial[i],i))
            opts=[i for i in rem if i!=v and not G.has_edge(i,v)]
            for N in combinations(opts,d[v]):
                d1=list(d); d1[v]=0
                for u in N: d1[u]-=1
                if not nx.is_graphical([x for x in d1 if x],method='eg'): continue
                H=G.copy(); H.add_edges_from((v,u) for u in N)
                for i in (v,*N): H.nodes[i]['c']=color(i,d1[i])
                insert(buckets,H,tuple(d1))
        layer=[x for bucket in buckets.values() for x in bucket]
        if not layer or all(not any(d) for _,d in layer): break
    return [G for G,d in layer if not any(d) and nx.is_biconnected(G)]

def suppress(G,t):
    # Here k in {0,1}; the sole possible degree-two vertex is last.
    edges=[(u,v,1) for u,v in G.edges if u<t and v<t]
    if len(G)>t:
        u,v=G[t]; edges.append((u,v,2))
    return edges

def four_connected(t,edges):
    # Fix vertex 0 outside the cut to test every unordered nontrivial cut.
    E=edges+[(0,1,1)]
    return all(sum(((mask>>u)&1)!=((mask>>v)&1) for u,v,L in E)>=4
               for mask in range(2,1<<t,2))

def resistance_data(t,edges):
    L=sp.zeros(t)
    for u,v,l in edges:
        c=sp.Rational(1,l); L[u,u]+=c; L[v,v]+=c; L[u,v]-=c; L[v,u]-=c
    Q=sp.zeros(t);Q[1:,1:]=L[1:,1:].inv(method='DM')
    Q=[[F(x) for x in row] for row in Q.tolist()]
    r=lambda u,v: Q[u][u]+Q[v][v]-2*Q[u][v]
    phi=[Q[u][1] for u in range(t)] # unit 1-to-0 current, root 0
    return r,phi

def endpoint_D(t,edges,y,R,r,phi):
    # The metric Q identity after subtracting the virtual edge's terms.
    m=sum(l for u,v,l in edges)
    result=F(m,2)+F(t,10)+F(1,2)+R/2+(F(11,10)*R-F(5,2)*R*R)*y+2*R**3*y*y
    rr=lambda u,v: r(u,v)-y*(phi[u]-phi[v])**2
    for u,v,l in edges:
        x=1-rr(u,v)/l
        z=rr(0,u)-rr(0,v)
        result-=(F(1,l)+F(l,2))*x*x+F(3,2*l)*z*z
    return result

def direct_D(t,edges,v):
    # Independent formula at finite v, used to check endpoint algebra.
    E=edges+[(0,1,v)]
    r,_=resistance_data(t,E)
    m=sum(l for u,w,l in E)
    x_v=1-r(0,1)/v
    J3=F(3,2)*(m-2*t-2)
    for u,w,l in E:
        x=1-r(u,w)/l; z=r(0,u)-r(0,w)
        J3+=(1/l+l/2)*x*x+F(3,2)/l*z*z
    f=x_v*x_v/v-v*(1-x_v)/2
    return F(11,10)*t+2*(m-2*t)-F(19,10)+F(1,2)+f-F(11,10)*x_v-J3

def check(t,k,G):
    edges=suppress(G,t)
    if not four_connected(t,edges): return None
    r,phi=resistance_data(t,edges); R=r(0,1)
    y=1/(F(5,2)+R)
    d0=endpoint_D(t,edges,F(0),R,r,phi)
    d1=endpoint_D(t,edges,y,R,r,phi)
    assert d1==direct_D(t,[(u,v,F(l)) for u,v,l in edges],F(5,2)),(t,k,d1)
    D=min(d0,d1)
    discount=DISCOUNT if not G.has_edge(0,1) else F(0)
    S=A*t+B*k+D+discount-F(1,4)
    return S,D,(d0,d1),edges

def main():
    allmin=None; total=0; observed=[]
    for k,ts in ((0,range(5,11)),(1,range(4,8))):
        for t in ts:
            gs=leaf_pieces(t,k)
            n=0; best=None
            for G in gs:
                val=check(t,k,G)
                if val is None:continue
                n+=1
                if best is None or val[0]<best[0]: best=val
            total+=n
            print('CASE',t,k,'pieces',len(gs),'4ec',n,'min',None if best is None else best[:3],flush=True)
            if best is not None:
                assert best[0] >= (F(17,50) if k==0 else F(21,50)), (t,k,best)
                observed.append((t,k,n,best[0]))
                allmin=best[0] if allmin is None else min(allmin,best[0])
    assert total==952 and allmin==F(30551,88445) and len(observed)==10
    print('TOTAL',total,'MIN',allmin,'PASS',flush=True)
if __name__=='__main__':main()

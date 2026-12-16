#!/usr/bin/env python3
"""Exact rooted certificate for the quartic block bound, orders <= 10."""
from collections import defaultdict
from fractions import Fraction as F
from itertools import combinations
import networkx as nx
import sympy as sp

A, B, EPS = F(223,588), F(191,588), F(1,100)

def rooted_blocks(n,k):
    # Vertex 0 is the distinguished degree-two port. Other initial degrees
    # are part of the node color, together with the remaining degree.
    initial=(2,)*k+(4,)*(n-k)
    G=nx.empty_graph(n)
    def color(i,d): return ('r' if i==0 else str(initial[i]))+':'+str(d)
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
            v=0 if d[0] else min(rem,key=lambda i:(d[i],-initial[i],i))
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

def solve(M,b):
    a=[list(row)+[x] for row,x in zip(M,b)]; n=len(a)
    for i in range(n):
        j=next(j for j in range(i,n) if a[j][i]); a[i],a[j]=a[j],a[i]
        p=a[i][i]; a[i]=[x/p for x in a[i]]
        for j in range(n):
            if j!=i and a[j][i]:
                p=a[j][i]; a[j]=[x-p*y for x,y in zip(a[j],a[i])]
    return [row[-1] for row in a]

def rooted_cross(G,root=0):
    others=[u for u in G if u!=root]; idx={u:i for i,u in enumerate(others)}
    L=sp.Matrix([[G.degree(u) if u==v else -int(G.has_edge(u,v)) for v in others] for u in others])
    Q=L.inv(method='DM'); Q=[[F(x) for x in row] for row in Q.tolist()]
    def q(u,v): return F(0) if root in (u,v) else Q[idx[u]][idx[v]]
    J=F(0)
    for v in others:
        N=list(G[v]); p=[q(v,v)-q(u,v) for u in N]
        K=[[q(u,w)-q(u,v)-q(v,w)+q(v,v) for w in N] for u in N]
        assert sum(p)==1 and min(p)>=0
        assert all(sum(row)==1 for row in K)
        pp=solve([[F(3,2)*(i==j)-K[i][j]/2 for j in range(len(N))] for i in range(len(N))],p)
        assert sum(pp)==1 and min(pp)>=0
        J+=sum(x*y for x,y in zip(p,pp))
    return J

def main():
    total=0; minmargin=None
    for n in range(5,11):
        for k in range(1,n):
            gs=rooted_blocks(n,k); total+=len(gs)
            if not gs: continue
            top=max(rooted_cross(G) for G in gs)
            bound=A*(n-1)+B*(k-2)
            if (n,k)==(6,1):
                assert len(gs)==1 and top==bound==F(11,7)
            else:
                margin=(bound-top)/(n-1)
                assert margin>=EPS,(n,k,top,bound,margin)
                minmargin=margin if minmargin is None else min(minmargin,margin)
            print(n,k,len(gs),str(top),flush=True)
    print('ROOTED',total,'MIN BAD MARGIN PER s-1',minmargin,'PASS',flush=True)
    for s in range(3,1001):
        j=F((s-1)*(4*s+1),6*(s+1))
        assert A*(s-1)+B*(s-2)-j==F((s-3)*(22*s+169),588*(s+1))
        assert A*(s-1)+B*(s-2)-j>=F(11,294)*(s-3)
    print('CYCLE 998 rational checks PASS')
if __name__=='__main__': main()

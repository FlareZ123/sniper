#!/usr/bin/env python3
"""Exact pointwise check of the matching diameter bound; NetworkX required."""
from fractions import Fraction as F
from itertools import combinations
import networkx as nx

def simplicials(g):
    return [v for v in g if all(g.has_edge(a,b) for a,b in combinations(g[v],2))]

def separator(g,x):
    a,b=next((a,b) for a,b in combinations(g[x],2) if not g.has_edge(a,b))
    cut=set(nx.minimum_node_cut(g,a,b))
    assert x in cut and all(g.has_edge(i,j) for i,j in combinations(cut,2))
    return cut

def alpha_for(g,d,x,s,t,cut,h):
    p,q=d[x][s],d[x][t]
    m=2**h; M=m//4
    if q>=3:return F(1,2)
    ds=min(d[s][v] for v in cut); dt=min(d[t][v] for v in cut)
    if p<=2:
        assert h==4 and p==q==2 and max(ds,dt)==2
        return F(1,2) if ds==dt else F(1,3) if ds==2 else F(2,3)
    if p==h:return F(3*m,(m-1)*(m+4))
    if p==h-1:return F(M,(M+2)*(M-1))
    assert p==h-2 and q==2 and (ds==p or dt==q)
    return F(M,(M+2)*(M-1)) if ds==p else F(1,2)

def check(g,d,x,s,t,cut,h):
    if d[x][s]<d[x][t]:s,t=t,s
    M=2**(h-2); B=F(M+1,M+2)
    alpha=alpha_for(g,d,x,s,t,cut,h)
    lo,hi=F(0),F(1)
    for w in g:
        a,b,c=2**d[s][w],2**d[t][w],B*2**d[x][w]
        assert alpha*a+(1-alpha)*b>=c,(h,x,s,t,w,alpha)
        if a>b:lo=max(lo,(c-b)/(a-b))
        elif a<b:hi=min(hi,(c-b)/(a-b))
        else:assert a>=c
    assert lo<=alpha<=hi
    return len(g)

def atlas():
    qualifying=general=points=general_points=0
    for g in nx.graph_atlas_g():
        if len(g)<2 or not nx.is_connected(g) or not nx.is_chordal(g):continue
        d=dict(nx.all_pairs_shortest_path_length(g)); h=nx.diameter(g)
        if h<4:continue
        ss=simplicials(g); pair=[(s,t) for s,t in combinations(ss,2) if d[s][t]==h]
        assert pair
        if len(ss)==2:qualifying+=1
        for x in set(g)-set(ss):
            cut=separator(g,x)
            comps={v:i for i,k in enumerate(nx.connected_components(g.subgraph(set(g)-cut))) for v in k}
            assert all(s in comps for s in ss)
            for s,t in pair:
                if comps[s]==comps[t]:continue
                count=check(g,d,x,s,t,cut,h)
                general+=1;general_points+=count
                if len(ss)==2:points+=count
    print(f'atlas: {qualifying} exactly-two-simplicial graphs, {points} exact pointwise tests; general separator: {general} pairs, {general_points} tests PASS')

def sharpness():
    intervals={0:(0,4),1:(1,6),2:(2,5),3:(3,8),5:(5,10),6:(6,7),7:(7,9),8:(8,12),10:(10,15),12:(12,16),13:(13,14)}
    g=nx.Graph();g.add_nodes_from(intervals)
    g.add_edges_from((u,v) for u,v in combinations(intervals,2) if max(intervals[u][0],intervals[v][0])<=min(intervals[u][1],intervals[v][1]))
    s,a,x,b,t=0,2,6,12,13
    count=0
    for h in range(4,31):
        d=dict(nx.all_pairs_shortest_path_length(g))
        assert nx.is_chordal(g) and nx.diameter(g)==h and set(simplicials(g))=={s,t}
        assert [d[u][v] for u,v in [(s,t),(s,b),(a,t),(a,b),(x,t),(x,b),(x,a),(s,a),(t,b)]]==[h,h-1,h-1,h-1,h-1,h-1,2,1,1]
        for v in set(g)-{s,t}:count+=check(g,d,v,s,t,separator(g,v),h)
        cs,ct,cx=(2**d[v][a]+2**d[v][b] for v in (s,t,x))
        assert F(cx,max(cs,ct))==F(2**h+8,2**h+4)
        bn,tn=max(g)+1,max(g)+2
        g.add_edges_from([(b,bn),(t,bn),(t,tn),(bn,tn)])
        b,t=bn,tn
    print(f'sharpness: h=4..30, {count} pointwise tests and exact limiting ratios PASS')
if __name__=='__main__':
    atlas();sharpness()

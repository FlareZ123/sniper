#!/usr/bin/env python3
"""Exact d=9 small-block template certificate; accompanying proof excludes other blocks."""
import itertools as it
import networkx as nx
from functools import lru_cache


def count(g):
    n=len(g); a=[sum(1<<j for j in g[i]) for i in range(n)]
    h=[0]*n; N=0
    for s in range(1,1<<n):
        reach=s&-s
        while True:
            q=reach;nr=reach
            while q:
                b=q&-q;q-=b;nr|=a[b.bit_length()-1]&s
            if nr==reach:break
            reach=nr
        if reach==s:
            N+=1
            for i in range(n):h[i]+=(s>>i)&1
    return N,h


def root_count(g,root):
    vertices=sorted(g);return count(nx.convert_node_labels_to_integers(g,ordering='sorted'))[1][vertices.index(root)]


def edge_slopes(g):
    out=[]
    for u,v in nx.bridges(g):
        q=g.copy();q.remove_edge(u,v)
        A=nx.node_connected_component(q,u);B=set(q)-A
        a=root_count(q.subgraph(A),u)+root_count(q.subgraph(B),v)-len(g)
        out.append(((u,v),a))
    return out


K=nx.complete_graph(4); T=nx.complete_graph(3); S=nx.cycle_graph(4)
X=K.copy();X.remove_edge(0,1);X.add_edges_from(((0,4),(1,4)))
blocks={'K':K,'T':T,'S':S,'X':X}

@lru_cache(None)
def mark_reps(name,k):
    g=blocks[name];auts=list(nx.algorithms.isomorphism.GraphMatcher(g,g).isomorphisms_iter())
    return [t for t in it.permutations(g,k) if t==min(tuple(p[v] for v in t) for p in auts)]


def template(names,marks,bridges,leaf):
    gs=[blocks[x] for x in names];offset=[0,len(gs[0]),len(gs[0])+len(gs[1])]
    g=nx.disjoint_union_all(gs); parent=list(range(len(g)))
    def rep(v):
        while parent[v]!=v:v=parent[v]
        return v
    attaches=[(offset[0]+marks[0][0],offset[1]+marks[1][0]),(offset[1]+marks[1][1],offset[2]+marks[2][0])]
    for (u,v),b in zip(attaches,bridges):
        if b:g.add_edge(u,v)
        else:parent[rep(v)]=rep(u)
    mp={v:rep(v) for v in g};h=nx.Graph();h.add_nodes_from(mp.values());h.add_edges_from((mp[u],mp[v]) for u,v in g.edges)
    assert nx.number_of_selfloops(h)==0
    if leaf is not None:
        i,v=leaf;h.add_edge(mp[offset[i]+v],len(g))
    return nx.convert_node_labels_to_integers(h,ordering='sorted')


def enumerate_templates(family):
    for names in sorted(set(it.permutations(family))):
        for marks in it.product(mark_reps(names[0],1),mark_reps(names[1],2),mark_reps(names[2],1)):
            possible=[None]+[(i,v) for i in range(3) for v in blocks[names[i]] if v not in marks[i]]
            for bridges in it.product((0,1),repeat=2):
                for leaf in possible:
                    yield names,marks,bridges,leaf,template(names,marks,bridges,leaf)


def main():
    total=0;rows=[];wins=[];counts={}
    for family in ['KTT','KST','XTT']:
        k=0; minimum_gap=10**10;minimum_slope=10**10
        for names,marks,bridges,leaf,g in enumerate_templates(family):
            k+=1; total+=1;n=len(g); N,_=count(g);p=N-n*(n+1)//2;gap=p-(9*n-9)
            slopes=edge_slopes(g);min_s=min([a for _,a in slopes],default=10**10)
            minimum_gap=min(minimum_gap,gap);minimum_slope=min(minimum_slope,min_s)
            assert gap>=0,(family,n,p,names,marks,bridges,leaf)
            assert min_s>=9,(family,n,min_s)
            if gap==0:
                wins.append((n,names,marks,bridges,leaf,g,tuple(e for e,a in slopes if a==9)))
        print('family',family,'templates',k,'min base gap',minimum_gap,'min bridge slope',minimum_slope,flush=True)
    unique=[];marked=[]
    for n,names,marks,bridges,leaf,g,es in wins:
        if not any(n==m and nx.is_isomorphic(g,h) for m,h in unique):unique.append((n,g))
        for e in es:
            h=g.copy();nx.set_edge_attributes(h,False,'mark');h.edges[e]['mark']=True
            if not any(nx.is_isomorphic(h,z,edge_match=lambda a,b:a['mark']==b['mark']) for z,_ in marked):marked.append((h,e))
    for n,g in sorted(unique,key=lambda x:x[0]):
        print('BASE',n,nx.to_graph6_bytes(g,header=False).decode().strip())
    for g,e in marked:print('EXTEND',len(g),nx.to_graph6_bytes(g,header=False).decode().strip(),e)
    print('PASS',total,'templates',len(wins),'raw equality rows',len(unique),'base types',len(marked),'marked types')

if __name__=='__main__':main()
